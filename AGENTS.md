# AGENTS.md

## Versienummer (verplicht)
- Het versienummer staat op één centrale plek in [`VERSION`](VERSION) en wordt automatisch op het voorblad van alle PDF's getoond via `#read("../VERSION").trim()`.
- **Na elke inhoudelijke of lay-outaanpassing** aan een `.typ`-document of een figuur in `assets/generated/`: verhoog `VERSION` (bv. `1.0` → `1.1`, of bij grote herwerkingen `1.x` → `2.0`).
- Commit `VERSION` altijd mee in dezelfde commit als je aanpassing.

## Overige afspraken
- Typst-documenten compilen met `--root .` (vanuit de repo-root).
- GitHub Pages deployt automatisch via `.github/workflows/build-pdfs.yml` (geen PDF's terugcommitten naar `main`).
