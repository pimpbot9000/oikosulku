#!/usr/bin/env python3
"""Build a static GitHub Pages site and all available PDF variants."""
from __future__ import annotations

import argparse
import html
import json
from pathlib import Path
import shutil
import tempfile

import pdf_cache

ROOT = Path(__file__).resolve().parents[1]
MATERIALS = ROOT / "web/materials.json"
DIST = ROOT / "dist"
CACHE = ROOT / ".pdf-cache"


def variants(topic):
    slug = topic["slug"]
    title = topic["title"]
    yield slug + ".pdf", title, topic["theory"], True, "theory", title
    if topic.get("exercises"):
        tasks = topic["exercises"]
        yield slug + "-tehtavat.pdf", title + " – " + topic.get("exercise_label", "Tehtävät"), tasks, False, "exercises", topic.get("exercise_label", "Tehtävät")
        yield slug + "-teoria-ja-tehtavat.pdf", title + " – " + topic.get("combined_label", "Teoria ja tehtävät"), topic["theory"] + tasks, True, "combined", topic.get("combined_label", "Teoria ja tehtävät")
    for extra in topic.get("extras", []):
        yield slug + "-" + extra["slug"] + ".pdf", extra["label"], extra["files"], extra.get("outline", False), "extra", extra["label"]
    if topic.get("glossary"):
        yield slug + "-sanasto.pdf", title + " – " + topic.get("glossary_label", "Sanasto"), topic["glossary"], False, "glossary", topic.get("glossary_label", "Sanasto")
    for variant in topic.get("glossary_variants", []):
        yield slug + "-sanasto-" + variant["slug"] + ".pdf", title + " – Sanasto – " + variant["label"], variant["files"], False, "glossary-language", variant["label"]
    if topic.get("storytime"):
        yield slug + "-storytime.pdf", title + " – Storytime", topic["storytime"], False, "storytime-archive" if topic.get("storytime_variants") else "storytime", "Storytime"
    for variant in topic.get("storytime_variants", []):
        yield slug + "-storytime-" + variant["slug"] + ".pdf", title + " – " + variant["label"], variant["files"], False, "storytime", variant["label"]


def typst_str(s):
    return json.dumps(s, ensure_ascii=False)


def wrapper(title, paths, outline, kind, topic_title, lang):
    lines = [
        f"#set document(title: {typst_str(title)})",
        '#set page(header: none, footer: none)',
        '#set text(font: "IBM Plex Sans", weight: "regular", size: 10pt, lang: ' + typst_str(lang) + ')',
    ]
    if outline:
        lines += [
            '#set par(leading: 0.4em)',
            f'#outline(title: [{title}])',
            '#pagebreak(weak: true)',
        ]
    lines += [
        '#counter(page).update(1)',
        '#set page(numbering: "1")',
        '#import "/template.typ": *',
        '#show: oikosulku.with(save_taxpayer_money: true, show_answers: false)',
        '#set pagebreak(weak: true)',
    ]
    if lang == "en":
        lines.append('#set text(lang: "en")')
    if kind in ("glossary", "glossary-language"):
        lines.append('#set text(size: 10pt)')
        lines.append(f'#text(size: 17pt, weight: "bold")[{topic_title}]')
    elif kind == "exercises" and not any("exercises.typ" in p for p in paths):
        lines.append(f'#text(size: 17pt, weight: "bold")[{title}]')
    for i, path in enumerate(paths):
        source = ROOT / path
        if not source.is_file():
            raise FileNotFoundError(source)
        if i:
            lines.append('#pagebreak(weak: true)')
        lines.append(f'#include {typst_str("/" + path)}')
    return "\n".join(lines) + "\n"


def index_html(topics):
    cards = []
    for topic in topics:
        if not topic.get("listed", True):
            continue
        data = list(variants(topic))
        theory = data[0]
        esc = html.escape
        display_title = f'{topic["number"]}. {topic["title"]}' if "number" in topic else topic["title"]
        rows = []
        language_rows = [f'<a class="material" href="pdf/{esc(filename)}"><span>{esc(label)}</span><span class="format">PDF <span aria-hidden="true">↓</span></span></a>' for filename, _, _, _, kind, label in data if kind == "glossary-language"]
        for filename, _, _, _, kind, label in data[1:]:
            if kind in ("storytime-archive", "glossary-language"):
                continue
            if kind == "storytime":
                label = label.replace("Storytime", "Conceptual Story Time!", 1)
            rows.append(
                f'<a class="material" href="pdf/{esc(filename)}"><span>{esc(label)}</span><span class="format">PDF <span aria-hidden="true">↓</span></span></a>'
            )
            if kind == "glossary" and language_rows:
                rows.append('<details class="language-list"><summary>Sanastot eri kielillä</summary>' + "".join(language_rows) + "</details>")
        note = f'<p class="note">{esc(topic["note"])}</p>' if topic.get("note") else ""
        cards.append(f'''<section class="topic" aria-labelledby="{esc(topic["slug"])}">
          <h2 id="{esc(topic["slug"])}"><a class="theory" href="pdf/{esc(theory[0])}"><span>{esc(display_title)}</span><span class="rule"></span><span class="format">Teoria · PDF <span aria-hidden="true">↓</span></span></a></h2>
          {note}
          {''.join(rows)}
        </section>''')
    return '''<!doctype html>
<html lang="fi">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Oikosulku – fysiikan oppimateriaalit yläkouluun: teoria, tehtävät ja sanastot.">
  <title>Oikosulku – fysiikka 7.–9. luokka</title>
  <style>
    :root { color-scheme: dark; --ink:#f2f4f4; --text:#d5dcde; --muted:#98a3a6; --accent:#92999f; --line:#292d2e; --paper:#050505; --sidebar-width:min(34vw,59svh); --art-width:min(60.8vw,89.6svh); }
    * { box-sizing:border-box; }
    body { margin:0; background:var(--paper); color:var(--text); font-family:"IBM Plex Sans",system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif; line-height:1.55; }
    .book { position:fixed; inset:0 auto 0 0; width:var(--sidebar-width); padding:clamp(32px,9vh,110px) 0 0; pointer-events:none; }
    .book-title { position:relative; z-index:1; margin:0 clamp(24px,4vw,80px); color:var(--ink); }
    .book-name { margin:0; font-size:clamp(1.8rem,min(4.5vw,7.9svh),5.35rem); line-height:1.15; font-weight:300; letter-spacing:.19em; }
    .book-title::after { content:""; display:block; width:64px; height:1px; background:var(--muted); margin:28px 0 0; }
    .book-grade { margin:22px 0 0; font-size:clamp(.65rem,1.15vw,1.05rem); color:var(--muted); letter-spacing:.22em; }
    .book-art { margin:0; }
    .book-art img, .book-art canvas { position:fixed; left:0; bottom:0; width:var(--art-width); height:auto; display:block; pointer-events:none; mask-image:linear-gradient(to right,#000 0,#000 calc(var(--sidebar-width) * .46),rgba(0,0,0,.58) calc(var(--sidebar-width) * .75),rgba(0,0,0,.12) var(--sidebar-width),rgba(0,0,0,.04) calc(var(--sidebar-width) + 14vw),transparent 100%),linear-gradient(to top,#000 0%,#000 38%,rgba(0,0,0,.7) 68%,transparent 100%); mask-composite:intersect; }
    .book-art figcaption { position:fixed; left:0; bottom:0; z-index:2; width:var(--sidebar-width); padding:26px clamp(16px,2vw,32px) 12px; background:linear-gradient(transparent,rgba(0,0,0,.88)); font-size:.8rem; color:#fff; line-height:1.5; text-shadow:0 1px 3px #000; pointer-events:auto; }
    .book-art figcaption a:hover { color:var(--accent); }
    .motion-toggle { border:0; background:none; color:inherit; font:inherit; text-decoration:underline; padding:2px 0; cursor:pointer; }
    .motion-toggle:focus-visible { outline:2px solid var(--accent); outline-offset:3px; }
    .book-art canvas[hidden], .motion-toggle[hidden] { display:none; }
    @media (prefers-reduced-motion:reduce) { .book-art canvas { display:none; } }
    a { color:inherit; }
    a:focus-visible { outline:2px solid var(--accent); outline-offset:4px; }
    .page { position:relative; z-index:1; margin-left:var(--sidebar-width); padding:0 clamp(28px,4vw,86px) 32px; }
    .header { display:flex; align-items:center; justify-content:space-between; gap:14px 28px; flex-wrap:wrap; min-height:82px; padding:16px 0; margin-bottom:44px; border-bottom:1px solid var(--line); }
    .brand { display:flex; align-items:baseline; gap:16px; flex-wrap:wrap; }
    h1 { margin:0; font-size:clamp(1.7rem,3vw,2.2rem); font-weight:750; letter-spacing:-.05em; line-height:1.05; color:var(--ink); }
    .subtitle { margin:0; font-size:0.86rem; color:var(--muted); }
    .tools { display:flex; align-items:center; gap:24px; flex-wrap:wrap; }
    .tools a { display:flex; align-items:center; gap:5px; font-size:0.9rem; font-weight:550; color:var(--text); text-decoration:none; white-space:nowrap; }
    .tools a:hover { color:var(--accent); }
    .tools a span { color:var(--accent); font-size:.8rem; }
    .layout { display:block; }
    .topic { padding:0 0 22px; margin:0 0 24px; border-bottom:1px solid var(--line); }
    .topic:last-child { margin-bottom:0; border-bottom:0; }
    .topic h2 { margin:0 0 6px; font-size:clamp(1.1rem,2.3vw,1.35rem); line-height:1.4; font-weight:700; color:var(--ink); }
    .theory { display:flex; align-items:center; gap:12px; text-decoration:none; }
    .theory > span:first-child { min-width:0; }
    .theory .rule { min-width:10px; flex:1; height:2px; background:var(--accent); opacity:.7; }
    .theory:hover { color:var(--accent); }
    .format { color:var(--accent); font-size:0.74rem; font-weight:600; white-space:nowrap; letter-spacing:.025em; }
    .format span { font-size:1.05rem; margin-left:3px; }
    .material { display:flex; justify-content:space-between; align-items:center; gap:12px; padding:8px 0 8px 16px; text-decoration:none; color:var(--text); border-radius:4px; }
    .material::before { content:""; width:4px; height:4px; background:var(--accent); opacity:.75; border-radius:50%; flex:none; }
    .material > span:first-child { flex:1; }
    .material:hover { background:#151a1b; color:var(--ink); }
    .language-list { margin:2px 0 3px 16px; }
    .language-list summary { cursor:pointer; padding:8px 0; color:var(--text); }
    .language-list summary:hover { color:var(--accent); }
    .language-list .material { padding-left:16px; }
    .note { margin:0 0 3px; color:var(--muted); font-size:.84rem; }
    footer { border-top:1px solid var(--line); margin-top:42px; padding:22px 0 0; color:var(--muted); font-size:.8rem; display:flex; justify-content:space-between; gap:16px; flex-wrap:wrap; }
    footer a { text-decoration:none; }
    footer a:hover { color:var(--accent); }
    @media (max-width:1250px) {
      .brand { flex-direction:column; gap:4px; align-items:start; }
      .header { margin-bottom:30px; }
      .tools { gap:16px; }
    }
    @media (max-width:800px) {
      .page { margin-left:0; padding:0 20px 24px; }
      .header { flex-direction:column; align-items:start; justify-content:center; gap:16px; padding:20px 0; margin-bottom:18px; }
      .brand { flex-direction:row; flex-wrap:wrap; gap:8px; align-items:baseline; }
      .tools { gap:18px; }
      .tools a { font-size:.86rem; }
      .book { position:relative; width:100%; padding:28px 20px 16px; pointer-events:auto; }
      .book-title { margin:0; }
      .book-name { font-size:clamp(2rem,10.5vw,4rem); }
      .book-grade { margin-top:12px; font-size:.8rem; }
      .book-title::after { margin-top:18px; }
      .book-art img, .book-art canvas { width:80%; height:auto; opacity:.14; mask-image:linear-gradient(to top,#000 0%,transparent 100%); }
      .book-art figcaption { position:relative; width:auto; padding:14px 0 0; background:none; font-size:.78rem; color:var(--muted); }
      .topic { margin-bottom:21px; padding-bottom:17px; }
      .material { padding-left:10px; }
      .theory { gap:8px; }
      .theory .rule { min-width:4px; }
    }
    @media (max-width:360px) {
      .page { padding:0 14px 20px; }
      .topic h2 { font-size:1rem; }
      .tools { gap:12px; }
      .tools a { font-size:.8rem; }
    }
  </style>
  <script defer src="web/chladni-motion.js"></script>
</head>
<body>
  <aside class="book" aria-label="Fysiikka 7.–9. luokka">
    <div class="book-title">
      <p class="book-name">FYSIIKKA</p>
      <p class="book-grade">7.–9. LUOKKA</p>
    </div>
    <figure class="book-art">
      <figcaption>Kuva: <strong>Chris Smith</strong>, <a href="https://www.flickr.com/photos/cjsmithphotography/8800645088">Day 19: Chladni Plates</a> (2013) · <a href="https://creativecommons.org/licenses/by-nc-sa/2.0/">CC BY-NC-SA 2.0</a> · kuvan häivytys ja animaatio <button type="button" class="motion-toggle" hidden>Pysäytä animaatio</button></figcaption>
      <img src="web/chladni.jpg" width="1024" height="683" alt="Kuusi erilaista Chladni-kuviota värähtelevällä metallilevyllä.">
      <canvas class="sand-motion" width="1024" height="683" aria-hidden="true" hidden></canvas>
    </figure>
  </aside>
  <div class="page">
    <header class="header">
      <div class="brand"><h1>Oikosulku</h1><p class="subtitle">No Fuss. Just Physics.</p></div>
      <nav class="tools" aria-label="Fysiikan työkalut">
        <a href="https://fuzzplot.app/">FuzzPlot <span aria-hidden="true">↗</span></a>
        <a href="https://fuzzmotion.app/">FuzzMotion <span aria-hidden="true">↗</span></a>
        <a href="https://fuzzcircuit.app/">FuzzCircuit <span aria-hidden="true">↗</span></a>
      </nav>
    </header>
    <div class="layout">
      <main aria-label="Oppimateriaalit">
        ''' + "\n        ".join(cards) + '''
      </main>
    </div>
    <footer><span>Tuomas Välimäki · Oikosulku</span><a href="https://github.com/pimpbot9000/oikosulku">Lähdetiedostot GitHubissa ↗</a></footer>
  </div>
</body>
</html>
'''


def pdf_plan(topics):
    plan = {}
    wrappers = {}
    for topic in topics:
        for filename, title, paths, outline, kind, _ in variants(topic):
            if filename in plan:
                raise ValueError(f"Duplicate PDF name: {filename}")
            source = wrapper(title, paths, outline, kind, topic["title"], topic.get("lang", "fi"))
            wrappers[filename] = source
            plan[filename] = pdf_cache.fingerprint(ROOT, source, paths)
    return plan, wrappers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--index-only", action="store_true", help="Update the root index without compiling PDFs.")
    modes.add_argument("--cache-key", action="store_true", help="Print the fingerprint of all expected PDFs.")
    modes.add_argument("--cache-misses", action="store_true", help="Print the number of PDFs that must be compiled.")
    args = parser.parse_args()
    topics = json.loads(MATERIALS.read_text(encoding="utf-8"))
    if args.index_only:
        (ROOT / "index.html").write_text(index_html(topics), encoding="utf-8")
        return

    plan, wrappers = pdf_plan(topics)
    if args.cache_key:
        print(pdf_cache.manifest_key(plan))
        return
    manifest = pdf_cache.load_manifest(CACHE)
    misses = [name for name, key in plan.items() if not pdf_cache.is_hit(CACHE, manifest, name, key)]
    if args.cache_misses:
        print(len(misses))
        return

    index = index_html(topics)
    (ROOT / "index.html").write_text(index, encoding="utf-8")
    (DIST / "pdf").mkdir(parents=True, exist_ok=True)
    (DIST / "web").mkdir(parents=True, exist_ok=True)
    (DIST / "index.html").write_text(index, encoding="utf-8")
    shutil.copyfile(ROOT / "web/chladni.jpg", DIST / "web/chladni.jpg")
    shutil.copyfile(ROOT / "web/chladni-motion.js", DIST / "web/chladni-motion.js")
    (DIST / ".nojekyll").touch()
    for directory in (DIST / "pdf", CACHE):
        for old_pdf in directory.glob("*.pdf"):
            if old_pdf.name not in plan:
                old_pdf.unlink()

    CACHE.mkdir(parents=True, exist_ok=True)
    print(f"PDFs: {len(plan) - len(misses)} cached, {len(misses)} to compile", flush=True)
    if misses:
        import typst
        with tempfile.TemporaryDirectory(prefix=".web-build-", dir=ROOT) as temp:
            for filename in misses:
                source = Path(temp) / (filename.removesuffix(".pdf") + ".typ")
                source.write_text(wrappers[filename], encoding="utf-8")
                destination = Path(temp) / filename
                print(f"Compiling {filename}", flush=True)
                typst.compile(str(source), output=str(destination), root=str(ROOT))
                if not pdf_cache.valid_pdf(destination):
                    raise RuntimeError(f"Invalid PDF: {filename}")
                cached_temp = CACHE / (filename + '.tmp')
                shutil.copyfile(destination, cached_temp)
                cached_temp.replace(CACHE / filename)
                manifest[filename] = plan[filename]
                # Preserve successful PDFs for a later local run even if a
                # subsequent compilation fails.
                pdf_cache.save_manifest(CACHE, manifest)

    for filename in plan:
        shutil.copyfile(CACHE / filename, DIST / "pdf" / filename)
    pdf_cache.save_manifest(CACHE, plan)


if __name__ == "__main__":
    main()
