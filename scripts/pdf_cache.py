"""Content-addressed PDF cache for the web build.

The web design is not a PDF input. A PDF key includes its generated Typst
wrapper, the common template and referenced project files. Dynamic resource
paths are treated conservatively rather than risking stale publications.
"""
from __future__ import annotations

import hashlib
import json
import re
from functools import lru_cache
from pathlib import Path

SCHEMA = "oikosulku-pdf-cache-v1"
STRING = re.compile(r'"(?:\\.|[^"\\\n])*"')
LOAD = re.compile(r"(?<![\w.-])(?:image|read|json|yaml|csv|xml|toml|cbor|bibliography|font\.load)\s*\(\s*")
IMPORT = re.compile(r"(?:#|(?m:^\s*))(?:import|include)\s+")
EXCLUDED = {".git", ".github", ".pdf-cache", "dist", "web", "scripts", "__pycache__"}
WEB_FILES = {"index.html", "WEB.md", ".gitignore"}


def digest(data):
    return hashlib.sha256(data).hexdigest()


@lru_cache(maxsize=None)
def file_digest(path):
    return digest(path.read_bytes())


def project_inputs(root):
    """Fallback for dynamic resource paths not understood by the scanner."""
    return {
        p for p in root.rglob("*")
        if p.is_file()
        and not any(part in EXCLUDED or part.startswith(".web-build-")
                    for part in p.relative_to(root).parts)
        and p.name not in WEB_FILES
    }


def resolve_reference(root, parent, value):
    if not value or value.startswith(("@", "https:", "http:")):
        return set()
    candidates = [root / value.lstrip("/")] if value.startswith("/") else [
        parent / value, root / value
    ]
    paths = set()
    for candidate in candidates:
        try:
            path = candidate.resolve()
            if path.is_relative_to(root) and path.is_file():
                paths.add(path)
        except (OSError, ValueError):
            pass
    return paths


# This helper dispatches the JSON path from a simple entry file. Only use
# the precise shortcut for the reviewed helper implementation; an edited
# helper automatically returns to conservative dependency tracking.
GLOSSARY_HELPER_HASH = "a84973645a7f7aea71bf278d4410d1e9dfe84497061bb5ca47130f6c40978a5c"
GLOSSARY_ENTRY = re.compile(
    r'#import "sanasto\.typ": (make-(?:bilingual-|electric-)?glossary)\s+'
    r'#\1\(([^()\n]*)\)\s*'
)


def glossary_inputs(root, paths):
    helper = root / "glossaries/sanasto.typ"
    if not helper.is_file() or digest(helper.read_text(encoding="utf-8").strip().encode()) != GLOSSARY_HELPER_HASH:
        return None
    data = set()
    for name in paths:
        path = root / name
        if path.parent != helper.parent or not path.is_file():
            return None
        match = GLOSSARY_ENTRY.fullmatch(path.read_text(encoding="utf-8").strip())
        if not match:
            return None
        function, args = match.groups()
        explicit = re.search(r'data-file:\s*"([^"\n]+\.json)"', args)
        if "data-file" in args and not explicit:
            return None
        if function == "make-electric-glossary":
            filename = "sahkooppi.json"
        elif explicit:
            filename = explicit.group(1)
        else:
            filename = "vuorovaikutus-ja-voima.json"
        dataset = helper.parent / filename
        if not dataset.is_file():
            return None
        data.add(dataset.resolve())
    return data


def dependencies(root, paths):
    pending = [root / "template.typ", *(root / p for p in paths)]
    precise_glossary = glossary_inputs(root, paths)
    seen = set()
    fallback = False
    while pending:
        path = pending.pop().resolve()
        if path in seen:
            continue
        if not path.is_relative_to(root) or not path.is_file():
            raise FileNotFoundError(path)
        seen.add(path)
        if path.suffix != ".typ":
            continue
        source = path.read_text(encoding="utf-8")
        if path == root / "glossaries/sanasto.typ" and precise_glossary is not None:
            pending.extend(precise_glossary)
            continue
        for match in STRING.finditer(source):
            try:
                value = json.loads(match.group())
            except ValueError:
                continue
            pending.extend(resolve_reference(root, path.parent, value) - seen)
        for match in (*LOAD.finditer(source), *IMPORT.finditer(source)):
            rest = source[match.end():]
            if rest.startswith('"'):
                continue
            # The shared glossary helper takes its JSON path as an argument;
            # conservatively track the complete glossary dataset, not the book.
            if path == root / "glossaries/sanasto.typ" and rest.startswith("data-file)"):
                pending.extend((root / "glossaries").glob("*.json"))
            else:
                fallback = True
    if fallback:
        seen.update(project_inputs(root))
    return seen


def fingerprint(root, wrapper, paths):
    inputs = dependencies(root, paths)
    # Changing the cache algorithm or compiler/font setup invalidates old PDFs.
    inputs.update([root / "scripts/pdf_cache.py", root / ".github/workflows/publish.yml"])
    payload = [
        SCHEMA, wrapper,
        [(p.relative_to(root).as_posix(), file_digest(p)) for p in sorted(inputs)],
    ]
    return digest(json.dumps(payload, ensure_ascii=False).encode("utf-8"))


def manifest_key(plan):
    return digest(json.dumps(plan, sort_keys=True).encode("utf-8"))


def load_manifest(cache):
    try:
        data = json.loads((cache / "manifest.json").read_text(encoding="utf-8"))
        return data if isinstance(data, dict) else {}
    except (OSError, ValueError):
        return {}


def valid_pdf(path):
    try:
        with path.open("rb") as f:
            if f.read(5) != b"%PDF-":
                return False
            f.seek(max(0, path.stat().st_size - 1024))
            return b"%%EOF" in f.read()
    except OSError:
        return False


def is_hit(cache, manifest, filename, key):
    return manifest.get(filename) == key and valid_pdf(cache / filename)


def save_manifest(cache, plan):
    cache.mkdir(parents=True, exist_ok=True)
    temp = cache / "manifest.tmp"
    temp.write_text(json.dumps(plan, sort_keys=True, indent=2) + "\n", encoding="utf-8")
    temp.replace(cache / "manifest.json")
