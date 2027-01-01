#!/usr/bin/env python3
"""Build a static GitHub Pages site and all available PDF variants."""
from __future__ import annotations

import argparse
import html
import json
from pathlib import Path
import shutil
import tempfile

ROOT = Path(__file__).resolve().parents[1]
MATERIALS = ROOT / "web/materials.json"
DIST = ROOT / "dist"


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
        yield slug + "-sanasto.pdf", title + " – Sanasto", topic["glossary"], False, "glossary", "Sanasto"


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
    if kind == "glossary":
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
        data = list(variants(topic))
        theory = data[0]
        esc = html.escape
        rows = []
        for filename, _, _, _, kind, label in data[1:]:
            rows.append(
                f'<a class="material" href="pdf/{esc(filename)}"><span>{esc(label)}</span><span class="format">PDF <span aria-hidden="true">↓</span></span></a>'
            )
        note = f'<p class="note">{esc(topic["note"])}</p>' if topic.get("note") else ""
        cards.append(f'''<section class="topic" aria-labelledby="{esc(topic["slug"])}">
          <h2 id="{esc(topic["slug"])}"><a class="theory" href="pdf/{esc(theory[0])}"><span>{esc(topic["title"])}</span><span class="rule"></span><span class="format">PDF <span aria-hidden="true">↓</span></span></a></h2>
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
    :root { color-scheme: light; --ink:#102f3a; --text:#28383e; --muted:#60737b; --accent:#afe0ec; --line:#dce7ea; --paper:#f8fafb; }
    * { box-sizing:border-box; }
    body { margin:0; background:var(--paper); color:var(--text); font-family:"IBM Plex Sans",system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif; line-height:1.55; }
    a { color:inherit; }
    a:focus-visible { outline:3px solid #328c9f; outline-offset:4px; }
    .page { width:min(1100px,100%); margin:auto; padding:48px 28px 32px; }
    .header { display:flex; align-items:center; justify-content:space-between; gap:20px; margin-bottom:33px; border-bottom:3px solid var(--accent); padding-bottom:18px; }
    .brand { display:flex; align-items:baseline; gap:12px; }
    h1 { margin:0; font-size:clamp(2rem,4vw,2.85rem); font-weight:750; letter-spacing:-.055em; line-height:1.05; color:var(--ink); }
    .subtitle { margin:0; font-size:0.93rem; color:var(--muted); }
    .layout { display:grid; grid-template-columns: minmax(210px, 300px) minmax(0, 1fr); gap:48px; align-items:start; }
    aside { position:sticky; top:28px; }
    .cover { display:block; width:100%; aspect-ratio:1055/1491; object-fit:cover; background:#000; box-shadow:0 10px 24px #102f3a26; border:1px solid #161616; }
    .cover-wrap { max-width:300px; margin:0 auto 28px; }
    .tools h2 { font-size:0.82rem; text-transform:uppercase; letter-spacing:.09em; color:var(--muted); margin:0 0 8px; }
    .tools a { display:flex; align-items:center; justify-content:space-between; padding:11px 1px; border-bottom:1px solid var(--line); font-weight:600; color:var(--ink); text-decoration:none; }
    .tools a:hover { color:#328c9f; }
    .tools small { font-size:0.75rem; font-weight:400; color:var(--muted); }
    .topic { padding:0 0 22px; margin:0 0 25px; border-bottom:1px solid var(--line); }
    .topic:last-child { margin-bottom:0; border-bottom:0; }
    .topic h2 { margin:0 0 8px; font-size:clamp(1.05rem,2.2vw,1.35rem); line-height:1.4; font-weight:700; color:var(--ink); }
    .theory { display:flex; align-items:center; gap:11px; text-decoration:none; }
    .theory .rule { min-width:12px; flex:1; height:3px; background:var(--accent); }
    .theory:hover { color:#267e91; }
    .format { color:#3e7784; font-size:0.75rem; font-weight:600; white-space:nowrap; letter-spacing:.025em; }
    .format span { font-size:1.08rem; margin-left:3px; }
    .material { display:flex; justify-content:space-between; align-items:center; gap:12px; padding:9px 0 9px 19px; text-decoration:none; color:var(--text); border-radius:4px; }
    .material::before { content:""; width:4px; height:4px; background:#6baebd; border-radius:50%; flex:none; margin-right:0; }
    .material > span:first-child { flex:1; }
    .material:hover { background:#e9f4f6; color:var(--ink); }
    .note { margin:0 0 3px; color:var(--muted); font-size:.84rem; }
    footer { border-top:1px solid var(--line); margin-top:42px; padding:22px 0 0; color:var(--muted); font-size:.8rem; display:flex; justify-content:space-between; gap:16px; flex-wrap:wrap; }
    footer a { text-decoration:none; }
    footer a:hover { text-decoration:underline; }
    @media (max-width:760px) {
      .page { padding:25px 20px; }
      .layout { grid-template-columns:1fr; gap:30px; }
      aside { position:static; display:grid; grid-template-columns:minmax(104px,156px) minmax(0,1fr); gap:20px; align-items:start; }
      .cover-wrap { margin:0; width:100%; }
      .header { margin-bottom:22px; align-items:start; }
      .brand { flex-direction:column; gap:6px; align-items:start; }
      .topic { margin-bottom:21px; padding-bottom:17px; }
      .material { padding-left:10px; }
      .tools small { display:none; }
      .theory { gap:8px; }
      .theory .rule { min-width:4px; }
    }
    @media (max-width:360px) {
      aside { grid-template-columns:100px 1fr; gap:12px; }
      .page { padding:20px 14px; }
      .topic h2 { font-size:1rem; }
    }
  </style>
</head>
<body>
  <div class="page">
    <header class="header">
      <div class="brand"><h1>Oikosulku</h1><p class="subtitle">Fysiikan oppimateriaalit · 7.–9. luokka</p></div>
    </header>
    <div class="layout">
      <aside>
        <div class="cover-wrap"><img class="cover" src="web/kansi.webp" alt="Fysiikka 7.–9. luokka – kirjan kansi, jossa seisovien värähtelyjen Chladni-kuvioita" width="1055" height="1491"></div>
        <nav class="tools" aria-label="Fysiikan työkalut">
          <h2>Työkalut</h2>
          <a href="https://fuzzplot.app/"><span>FuzzPlot <small> · Kuvaajat</small></span><span aria-hidden="true">↗</span></a>
          <a href="https://fuzzmotion.app/"><span>FuzzMotion <small> · Liikeanalyysi</small></span><span aria-hidden="true">↗</span></a>
          <a href="https://fuzzcircuit.app/"><span>FuzzCircuit <small> · Sähköpiirit</small></span><span aria-hidden="true">↗</span></a>
        </nav>
      </aside>
      <main aria-label="Oppimateriaalit">
        ''' + "\n        ".join(cards) + '''
      </main>
    </div>
    <footer><span>Tuomas Välimäki · Oikosulku</span><a href="https://github.com/pimpbot9000/oikosulku">Lähdetiedostot GitHubissa ↗</a></footer>
  </div>
</body>
</html>
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index-only", action="store_true", help="Update the root index without compiling PDFs.")
    args = parser.parse_args()
    topics = json.loads(MATERIALS.read_text(encoding="utf-8"))
    index = index_html(topics)
    (ROOT / "index.html").write_text(index, encoding="utf-8")
    if args.index_only:
        return
    import typst
    (DIST / "pdf").mkdir(parents=True, exist_ok=True)
    (DIST / "web").mkdir(parents=True, exist_ok=True)
    (DIST / "index.html").write_text(index, encoding="utf-8")
    shutil.copyfile(ROOT / "web/kansi.webp", DIST / "web/kansi.webp")
    (DIST / ".nojekyll").touch()
    with tempfile.TemporaryDirectory(prefix=".web-build-", dir=ROOT) as temp:
        for topic in topics:
            for filename, title, paths, outline, kind, _ in variants(topic):
                source = Path(temp) / (filename.removesuffix(".pdf") + ".typ")
                source.write_text(wrapper(title, paths, outline, kind, topic["title"], topic.get("lang", "fi")), encoding="utf-8")
                destination = DIST / "pdf" / filename
                print(f"Compiling {filename}", flush=True)
                typst.compile(str(source), output=str(destination), root=str(ROOT))
                if destination.stat().st_size == 0:
                    raise RuntimeError(f"Empty PDF: {filename}")


if __name__ == "__main__":
    main()
