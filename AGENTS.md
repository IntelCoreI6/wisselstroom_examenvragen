# AGENTS.md

## Versienummer per document (verplicht)
- Elk `.typ`-document heeft zijn **eigen** `#let doc-version = "..."` bovenaan het bestand, getoond op het voorblad als `v#doc-version`.
- **Na elke inhoudelijke of lay-outaanpassing** aan een document: verhoog **alleen** de `doc-version` van dat gewijzigde document (bv. `"1.0"` → `"1.1"`). Raak de versies van ongewijzigde documenten niet aan.

## Overige afspraken
- Typst-documenten compilen met `--root .` (vanuit de repo-root).
- GitHub Pages deployt automatisch via `.github/workflows/build-pdfs.yml` (geen PDF's terugcommitten naar `main`).
