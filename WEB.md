# Oikosulun verkkosivu

**Sivuston etusivu:** index.html. Materiaalit määritellään tiedostossa
web/materials.json. Varsinaisia Typst-lähdetiedostoja tai main.typ-tiedoston
include-valintoja ei tarvitse muuttaa verkkosivuston päivittämiseksi.

## Julkaisu GitHub Pagesissa

1. Avaa repositorion Settings → Pages.
2. Valitse Build and deployment → Source → GitHub Actions.
3. Käynnistä Actions-välilehdeltä Publish Oikosulku -työnkulku (Run workflow).
4. Seuraavat pushit main-haaraan kääntävät PDF:t ja julkaisevat sivuston uudelleen.

Työnkulku kääntää oppimateriaalit valmiiksi PDF-tiedostoiksi ja julkaisee
dist-hakemiston. PDF-tiedostoja ei tarvitse commitoida GitHubiin.

## Paikallinen testaus

Asenna Python 3.12, Typst-Python-paketti (python -m pip install typst==0.15.2)
sekä IBM Plex Sans ja tarvittaessa Noto CJK -kirjasimet. Käännä:

    python scripts/build_web.py

Avaa dist/index.html. Pelkän etusivun voi generoida komennolla:

    python scripts/build_web.py --index-only
