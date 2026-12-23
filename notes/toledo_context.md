# Toledo & Local Context — Wisselstroomnetten (2026–2027)

- **Course ID:** `_180550_1` (`ULTRA-C21551739-B-2627`, *Wisselstroomnetten - Alternating Current Grids*)
- **Related schedule shells (empty outlines locally):**
  - `_174087_1` — `Wisselstroomnetten: college [T2hWI1]`
  - `_174112_1` — `Wisselstroomnetten: oefensessie [T2oWI1]`
  - `_174140_1` — `Wisselstroomnetten: labosessie [T2pWI1]`
- **Toledo cache timestamp:** `synced_at: 2026-12-11T02:06:38+0100` (`session_meta.json`: `2026-12-11T01:59:15+0100`)
- **Toledo cache status:** Only `_course_outline.md` is cached for `_180550_1` (no PDFs/slides downloaded in `toledo-connector\data\courses\`). However, several **official slides, exercise PDFs, and lab texts** exist locally in OneDrive and Downloads (listed below).

> **Note on false-positive local file:**
> `C:\Users\T-07-DV\Downloads\Voorbeeldexamenvragen BAC 2 (versie 2025-2026).pdf` is for **Ingenieur en Economie**, *not* Wisselstroomnetten.

---

## 1. Exam-Relevant Files Referenced in Toledo Outline (NOT Yet Cached Locally)

Under **Over het vak AC-netten → Exam feedback** in `_course_outline.md`:
- `Feedback AC netten jan 2026.pdf` (`resource/x-bb-file`)
- `Feedback AC grids Jan 2026.pdf` (`resource/x-bb-file`)
- `Feedback AC netten jan 2025.pdf` (`resource/x-bb-file`)
- `Feedback AC grids Jan 2025.pdf` (`resource/x-bb-file`)

> **Action tip for coordinator/user:** Refreshing the Toledo session and downloading those 4 feedback PDFs would give official grader commentary on the Jan 2025 & Jan 2026 exams.

---

## 2. Exam Structure & Important Warnings from Toledo Outline

- **Gradebook entries (past structure):** `January Q1`, `January Q2`, `January Q3` (each max 20.0 in gradebook template from 2025-01-10).
- **Reference material warning (H0/H1):**
  > *"Pas op, de onderstaande filmpjes zijn opnames van enkele jaren geleden. Deze komen niet meer 100% overeen met de gevraagde leerstof op het examen. **De slides vormen het referentiemateriaal voor het examen.**"*
- **3-phase / 2-wattmeter video note:**
  - `Two-wattmeter method` video carries the explicit note: *"Ignore all remarks about the exam."*
  - `Ch4` English slides were updated **29 November 2024**.
- **Lab pretest / theory emphasis (from `_course_outline.md`):**
  - **Lab 1:** fasor, effectieve waarde (RMS), frequentie, faseverschuiving, voor- of na-ijlen, impedantie
  - **Lab 2:** rms-waarden, impedantie (`|Z|`, volt-ampere method + phase angle), `P`, `Q`, `S`, `cos φ`, `S̄` (betekenis, formules, eenheden)
  - **Lab 3:** `P`, `Q`, `S`, `cos φ`, `S̄`, **arbeidsfactorcompensatie** (power factor correction) en **behoud van vermogen** (voor welke vermogens geldt behoud: `P`, `Q`, `S`, `S̄`, en geldt het voor `cos φ`?)
  - **Lab 4:** H4 driefasige systemen — eenfasig vermogen, Y (ster) en Δ (driehoek), lijn- en fasegrootheden (berekening & betekenis)

---

## 3. Current Curriculum (2026–2027) — Exact Chapters & Subtopics

Use this mapping to categorize every short exam question and filter out outdated pre-2021–2022 *Trillingen & Golven* material.

### H0. Inleiding | Ch0. Introduction
- Practical info, course scope, bridging-student prerequisites (circuit methods from *Elektriciteit* OLA 1: sessies 1–4, brontransformatie sessie 7, sessies 8–9; fasoren en complexe getallen).

### H1. Algemene begrippen | Ch1. General concepts
*(Local PDF: 27 slides)*
- Sinusoïdale wisselgrootheden (`p02–04`)
- Fysische betekenis van effectieve waarde / RMS (`p05–08`)
- Niet-sinusoïdaal signaal: **vormfactor** (*form factor*) (`p09`)
- **Draaispoelmeters** (moving-coil meters / DC average vs RMS) (`p10–15`)
- Sinor en fasor, sinus vs cosinus (`p16–18`)
- Fasordiagramma van tweepolen (`p19–24`)
- Complexe notatie (`p25–27`)

### H2. Wisselstroomketens | Ch2. AC circuits
*(Local PDF: 47 slides)*
- Voedingsspanning & zuiver ohmse keten (R), ogenblikkelijk vermogen (`p02–05`)
- **RL-keten:** amplitude stroom, faseverschuiving, spanningen, ogenblikkelijk & gemiddeld (actief) vermogen (`p06–18`)
- RL-keten: complexe rekenwijze, zuiver inductief, **admittantie**, complex vermogen (`p19–27`)
- **RC-keten:** amplitude, faseverschuiving, complexe rekenwijze, ideale capaciteit, vermogen (`p28–34`)
- **RLC-keten:** fasordiagramma, fasehoek, **frequentie-afhankelijk gedrag**, **serieresonantie** (`p35–47`)

### H3. Elektrische netwerken | Ch3. Electric grids
*(Local PDF: 47 slides)*
- Serie- en parallelschakeling van impedanties (`p02–07`)
- Brontransformatie (`p08–12`)
- **Parallelresonantie** (`p13–14`)
- Superpositie (let op: verplicht bij verschillende frequenties!) (`p15–24`)
- Oplossen van een net (knooppuntsanalyse, Thevenin/Norton, enz.) (`p25–31`)
- **Vermogen meten (1-fasig)** (`p32–33`)
- **Maximale actief-vermogenoverdracht** (`p34–39`)
- Vermogenverbruik over netwerk / equivalente weerstand (`p40–43`)
- **Arbeidsfactor `cos φ` & `cos φ`-verbetering** (compensatie) (`p44–47`)

### H4. 3-fasige systemen | Ch4. 3-phase systems
*(From Toledo outline & Thema 5 PDF — H4 slides NOT stored locally)*
- Inleiding 3-fasige systemen, ster (Y) en driehoek (Δ)
- Lijn- en fasegrootheden (`U_L`, `U_F`, `I_L`, `I_F`), Y–Y, Y–Δ, Δ–Δ, Δ–Y
- Evenwichtige (en evt. onevenwichtige) belastingen, parallelle lasten
- **Driefasig vermogen** (`P`, `Q`, `S`, `cos φ`)
- **2-wattmetermethode** (last in ster/driehoek) — **STILL in curriculum** (listed in H4 old videos & English lecture videos)

### H5. Elektrische veiligheid | Ch5. Electrical safety
*(Local PDF: `Electrical safety_k.pdf`, 38 slides — guest lecture Fri 27 Nov 2026)*
- Gevaren van elektriciteit: thermisch, elektrodynamisch, schokken (stroomniveau × duur, frequentie), indirecte gevaren (`p02–12`)
- Veilig werken & **'Veilige Vijf' / Golden rules of electric switching** (`p13–17`)
- Wetgeving, definities, conventionele aanraakspanningsgrens, uitwendige invloeden (`p18–21`)
- **Directe en indirecte aanraking** (`p22–23`)
- Overstroom & overbelasting/kortsluiting: geleiderbescherming, **smeltzekeringen (fuses)**, **automaat / MCB-karakteristiek** (`p24–30`)
- Beschermingsmethoden: isolatie/behuizing/obstakels, **aarding (earthing)**, **equipotentiaalverbinding (equipotential bonding)**, **aardlekschakelaar / RCD** (`p31–38`)

### Oefenzittingen (Thema 1–6)
1. **Thema 1:** Fasoren (*Phasors*)
2. **Thema 2:** Impedanties (*Impedances*, incl. admittantie)
3. **Thema 3:** Gecombineerde circuits (*Combined circuits*: nodal, superposition, source transform, Thevenin/Norton, resonance)
4. **Thema 4:** Eenfasig vermogen (*Single-phase power*, power triangle, power factor correction, max power transfer)
5. **Thema 5:** Driefasige systemen (*Three-phase systems*: Y/Δ, parallel loads)
6. **Thema 6:** Driefasig vermogen (*Three-phase power* — outline only, no local PDF)

---

## 4. What Is **Outdated** (NOT in 2026–2027 Curriculum)

Pre-2021–2022 exams combined AC circuits with **Trillingen & Golven / Elektromagnetisme**. Any short questions on the following topics are **outside** the current *Wisselstroomnetten* curriculum and should be separated or excluded from the main study list:
- Young's double-slit / interferentie / diffractie / regenboog
- Maxwellvergelijkingen / elektromagnetische golven / radar
- Staande golven / geluid / trillingen / snaar / dopplereffect
- Elektronica-onderdelen buiten AC-netten (bv. capaciteitsvermenigvuldiger, oscillator als zuiver elektronica-thema) — markeer deze duidelijk als *"oud curriculum / mogelijk buiten scope"*

By contrast, these **older-exam AC topics ARE still in scope**:
- **Vormfactor & draaispoelmeters** (H1)
- **Serie- en parallelresonantie** (H2–H3)
- **Maximale actief-vermogenoverdracht** (H3)
- **Arbeidsfactor `cos φ` & compensatie** (H3)
- **2-wattmetermethode** (H4)
- **Elektrische veiligheid: Veilige Vijf, RCD, MCB, aarding, direct/indirect contact** (H5)

---

## 5. Relevant Local File Paths

### Toledo Cache
- `C:\Users\T-07-DV\.gemini\antigravity\scratch\toledo-connector\data\courses\ULTRA-C21551739-B-2627_Wisselstroomnetten - Alternating Current Grids\_course_outline.md`

### Lecture Slides (OneDrive & Downloads)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\AC H01S_Algemene begrippen 1page.pdf` (H1, 27 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\AC H02S_Wisselstroomketens 1page.pdf` (H2, 47 p.)
- `C:\Users\T-07-DV\Downloads\AC H03S_Elektr netwerken 1page.pdf` (H3, 47 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\Electrical safety_k.pdf` (H5, 38 p.)
- *(H4 slides not present locally)*

### Exercise Session PDFs (OneDrive)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\oefenzittingen\Powerpoint Thema 1.pdf` (19 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\oefenzittingen\Thema 2.pdf` (15 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\oefenzittingen\Thema 3.pdf` (18 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\oefenzittingen\Thema 4.pdf` (20 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\oefenzittingen\Thema 5.pdf` (23 p.)

### Lab Texts & Notes (OneDrive)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\labos\labo 1\Leesmij_Lab1.txt`
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\labos\labo 1\labo1_notities.md`
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\labos\labo 2\AC_grids-2.pdf` (3 p.)
- `C:\Users\T-07-DV\OneDrive - KU Leuven\bach 2\wisselstroomnetten\Labtext_lab3(1).pdf` (2 p.)

### Note on Other Local Exam Images (Downloads)
- `C:\Users\T-07-DV\Downloads\files\elektromagnetisme_examen04-09-19.png`
- `C:\Users\T-07-DV\Downloads\files\elektromagnetisme_examen04-09-2019-3fase.jpg`
*(Older 2019 exam images found in `Downloads\files\`; likely duplicates of wiki assets, left untouched for `@wiki-media`.)*
