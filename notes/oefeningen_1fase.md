# 1-Fase Rekenoefeningen (2022–2026) — Wisselstroomnetten

*Visueel geverifieerd en gededupliceerd door `@exercise-extract-1f` op basis van alle originele afbeeldingen en PDF's in `assets/wiki/` en `assets/cloud/` (géén spoilers, géén verzonnen waarden; elke ontbrekende of afwijkende waarde is expliciet gemarkeerd).*

---

## 0. Professortips voor vraag 2 (1-fase schakeling)

Uit `notes/professor_hints.md`:
- **Laatste les (p.15 — `vraag 2: 1-faseschakeling`):**
  - *eerst fasordiagram schetsen*
  - *geen knooppuntsanalyse*
  - *maar 1 keer referentie kiezen!*
- **s.42 (p.4):** *"alle problemen oplosbaar: met methode DC — 1. alles behalve knooppuntsanalyse, 2. knooppuntsanalyse (`* = moeilijk voor AC`)"*.
  - *Veelgemaakte fout:* **`V₁`** (grootte) vs. **`V̲₁`** (fasor, incl. hoek `φ`).
  - *Superknoop-tip:* `superknoop rond bovenste bron (vgl 1)`, `bronvgl V̲₂ - V̲₁ = ... (vgl 2)`.
- **Complex vermogen (p.3 — *meest gemaakte fout*):** $\underline{S} = \underline{V} \cdot \underline{I}^*$ (NIET $\underline{V}\cdot \underline{I}$!).
- **Laatste les vervolg (p.16):** *"fasordiagrammen op schaal"*, *"vraag 2 / 3 → rekenkundig"*.
- **Slide *"Solving a grid"* (`assets/wiki/screenshot_2026-01-21_181733.png`):** Wanneer een klemspanning $\underline{V}_b$ gegeven is (i.p.v. de bronspanning $\underline{V}$), kies slechts één referentie en werk terug naar de bron (of schaal met een scalaire factor $K$).

---

## 1. Overzichtstabel unieke 1-fase examenoefeningen (2022–2026)

In totaal zijn er **7 unieke 1-fase schema's / oefeningen** (waarvan 1 schema in jan 2026 met **omgewisselde condensatoren** t.o.v. jan 2022 herhaald werd, dus **8 examensessies** in totaal):

| ID | Datum(s) & Taal | Type / Kernopdracht | Bronnen (Wiki / Cloud + pagina) | Cropped afbeelding(en) |
|---|---|---|---|---|
| **1F-1a** | `2026-01-21 (NL)` | Onbekende bronspanning met voltmeter over spoel ($200\ \text{V}$, $50\ \text{Hz}$); **$200\ \mu\text{F}$ serie, $100\ \mu\text{F}$ parallel** | Wiki `circuit_1_.png` + `screenshot_2026-01-21_181733.png` | `assets/crops_oef/1f_2026_01_21_nl.png` |
| **1F-1b** | `2022-01-20 (NL)` | Zelfde topologie als 1F-1a, maar **condensatoren gewisseld!** ($C_1 = 100\ \mu\text{F}$ serie, $C_2 = 200\ \mu\text{F}$ parallel) | Wiki `271354548_...jpg` · Cloud `/f/876305` (`WN Samenvatting + Examenoplossingen Stan Coene.pdf` p.8) | `assets/crops_oef/1f_2022_01_20_nl.png` |
| **1F-2** | `2026-01-15 (EN)` *(PDF-naam zegt foutief "15 Jan 2025", geüpload 2026-01-15)* | Arbeidsfactor + parallelle compensatiecondensator naar $\text{PF} = 0{,}95$ + vermogensdriehoek | Wiki `q2.jpeg` · Cloud `/f/942434` (`AC Exam 15 Jan 2025.pdf` p.3) | `assets/crops_oef/1f_2026_01_15_en_q2.png` · `assets/crops_oef/1f_2026_01_15_en_pdf_p3.png` |
| **1F-3** | `2025-01-30 (EN)` | Onbekende bronspanning, voltmeter $20\ \text{V}$ over $R_1$ als referentie; $P/Q$ bron, PF, fasordiagram op schaal | Wiki `img_6198.jpeg` · Cloud `/f/920991` (`Solutions to Exam questions AC Grids_.pdf` p.21) | `assets/crops_oef/1f_2025_01_30_en.png` · `assets/crops_oef/1f_2025_01_30_en_sol_circuit.png` |
| **1F-4** | `2025-01-13 (EN)` | Onbekende $R$ & $L$, 3 stromen gegeven + *"I is lagging I_C"*, zoek $\underline{V}_{AB}, P, Q, S$ + fasordiagram | Wiki `img_3797.jpeg`, `whatsapp_image_2025-01-13_at_12.12.41.jpeg`, opl. `img_3798.jpeg` | `assets/crops_oef/1f_2025_01_13_en.png` |
| **1F-5** | `2024-08-22 (NL)` *(bestandsnaam `30aug`)* | Gegeven bron $230\ \text{V}/50\ \text{Hz}$; totale stroom, $\underline{V}_{DB}$, vermogen over $DB$ en bron, fasordiagram | Wiki `examen_30aug.jpg` · Cloud `/f/920991` (`Solutions to Exam questions AC Grids_.pdf` p.15) | `assets/crops_oef/1f_2024_08_22_nl.png` |
| **1F-6** | `2024-01-20 (NL)` | Onbekende impedantie $Z$ en bronspanning $V_S$ ($50\ \text{Hz}$), 2 ampèremeters + 1 voltmeter | Wiki `449816228_...jpg` · Cloud `/f/890817` (`Examenvraag 1 20_01_2024.pdf` p.1–2) | `assets/crops_oef/1f_2024_01_20_nl.png` |
| **1F-7** | `2023-01-18 (NL & EN)` | Netwerk met spanningsbron $8\angle 30^\circ\ \text{V}$ én stroombron $1\angle 90^\circ\ \text{A}$; zoek $\underline{I}$ + fasordiagram | Wiki `examen-wisselstroomnetten-jan-18_...pdf` p.2, `exam_18_01.pdf` p.1, `20230118_164256.png` | `assets/crops_oef/1f_2023_01_18_nl.png` · `assets/crops_oef/1f_2023_01_18_en.png` |

---

## 2. Volledige opgaven (verbatim, zonder oplossingen)

### 1F-1a — `2026-01-21 (NL)` *(variant van 1F-1b met omgewisselde condensatoren!)*
- **Bronnen:** Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2026-01-21`), `assets/wiki/circuit_1_.png` + hint-slide `assets/wiki/screenshot_2026-01-21_181733.png`.
- **Cropped figuur:** `assets/crops_oef/1f_2026_01_21_nl.png`
- **Schakeling & gegevens:**
  - AC-bron links (waarde onbekend).
  - Seriecondensator (bovenste tak): **$200\ \mu\text{F}$**.
  - Parallelle middentak: **$10\ \Omega$** in serie met spoel **$50\ \text{mH}$**, met een **voltmeter `V`** parallel over de spoel.
  - Parallelle rechtertak: condensator **$100\ \mu\text{F}$**.
  - Volgens wiki-tekst: voltmeter leest **$200\ \text{V}$** bij **$50\ \text{Hz}$**.
- **Gevraagd:** `ONZEKER` — exacte formulering van de deelvragen ontbreekt op de wiki voor 21/01/2026 (vergelijk met de vrijwel identieke opgave 1F-1b van 2022-01-20 en de bijgevoegde hint-slide *"Solving a grid"*: $\underline{V}_b$ known, determine $\underline{V}$).
- **Let op verschil met 1F-1b (`2022-01-20`):** De condensatoren zijn **gewisseld** ($200\ \mu\text{F}$ in serie & $100\ \mu\text{F}$ parallel in 2026 vs. $100\ \mu\text{F}$ in serie & $200\ \mu\text{F}$ parallel in 2022).

---

### 1F-1b — `2022-01-20 (NL)` *("Ongeveer examen 20/1/22")*
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2022-01-20`), `assets/wiki/271354548_3081308668798269_9047667606863425989_n.jpg`
  - Cloud `/f/876305` (`WN Samenvatting + Examenoplossingen Stan Coene.pdf`, p.8 — *bevat uitgewerkte oplossing*)
- **Cropped figuur:** `assets/crops_oef/1f_2022_01_20_nl.png`
- **Schakeling & gegevens:**
  - AC-bron $\underline{V}_S$ (+ boven `A`, − onder `B`).
  - Seriecondensator (A–D): $C_1 = 100\ \mu\text{F}$.
  - Parallelle middentak (D–B): $R = 10\ \Omega$ in serie (via knoop `E`) met $L = 50\ \text{mH}$; voltmeter `V` (+ boven, − onder) over $L$.
  - Parallelle rechtertak (D–B): $C_2 = 200\ \mu\text{F}$.
  - Tekst: *"Voltmeter geeft: 200 V 50 Hz"*
- **Deelvragen (verbatim transcriptie):**
  - *"geef alle stromen en spanningen"*
  - *"teken fasordiagrammen"*
  - *"geef alle vermogens voor RL levert of gebruikt"*
  - *"geef `ONZEKER [handschrift: 'effectief' of 'actief'?]` vermogen Vs"*

---

### 1F-2 — `2026-01-15 (EN)`
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2026-01-15`), `assets/wiki/q2.jpeg`
  - Cloud `/f/942434` (`AC Exam 15 Jan 2025.pdf`, p.3 — `last_modified` = `Thu, 15 Jan 2026 13:27:04 GMT`, dus **2026**, bestandsnaam bevat typfout "2025")
- **Cropped figuren:** `assets/crops_oef/1f_2026_01_15_en_q2.png` (wiki, scherp digitaal) · `assets/crops_oef/1f_2026_01_15_en_pdf_p3.png` (PDF p.3, 90° rechtop gedraaid)
- **Schakeling & gegevens:**
  - Bron: $V_s = 100\ \text{V}$, $f = 20\ \text{Hz}$ (+ boven, − onder).
  - Bovenste serie-impedantie: **$(2 + 3j)\ \Omega$** (tot knoop `D`).
  - Middelste paralleltak: **`5 + 2j Ω`** in wiki `q2.jpeg`, **vs. `(1 + 2j)`** in Cloud PDF p.3! (`ONZEKER` welke exacte waarde op het originele examen stond — beide zijn heel scherp leesbaar in de respectieve bronnen.)
  - Rechter paralleltak: **$(3 - j)\ \Omega$**.
- **Deelvragen (verbatim uit Cloud PDF p.3):**
  - `a) Find the power factor of the circuit above.`
  - `b) If we add a capacitor in parallel to the source and the new power factor is 0.95, what is the capacitance.`
  - `c) Draw the power triangle before and after compensation.`

---

### 1F-3 — `2025-01-30 (EN)` *(Part 2)*
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2025-01-30`), `assets/wiki/img_6198.jpeg`
  - Cloud `/f/920991` (`Solutions to Exam questions AC Grids_.pdf`, p.21 — gelabeld **`Exam 30/01/2025`**, *bevat uitgewerkte oplossing*)
- **Cropped figuren:** `assets/crops_oef/1f_2025_01_30_en.png` (wiki-schets) · `assets/crops_oef/1f_2025_01_30_en_sol_circuit.png` (schema met numerieke waarden uit Cloud PDF p.21)
- **Schakeling & gegevens:**
  - Bron $\underline{V}_S$ (+ boven `A`, − onder `B`), stroom $\underline{I}$ omhoog uit bron.
  - Tak A–C: $R_1$ met voltmeter `V` erover (`20 V`, *take as reference*).
  - Tak C–D: $L_1$.
  - Middentak D–B ($\underline{I}_1$ omlaag): $R_2$ in serie met $L_2$.
  - Rechtertak D–B ($\underline{I}_2$ omlaag): $C$ *(in Cloud PDF p.21 staat hier ook een extra $2\ \Omega$ weerstand in serie!)*.
  - **Numerieke waarden:**
    - Wiki `img_6198.jpeg`: geeft enkel *"Values of $R_1, R_2, L_1, L_2, C$ are known"* (zonder getallen).
    - Cloud PDF p.21 (`Exam 30/01/2025`): $R_1 = 4\ \Omega$, $X_{L1} = 4j\ \Omega$, $R_2 = 5\ \Omega$, $X_{L2} = 2j\ \Omega$, $X_C = -3j\ \Omega$ **+ extra $2\ \Omega$ in serie met $C$**; voltmeter $\underline{V}_{AC} = 20\angle 0^\circ\ \text{V}$.
    - *(Markeer de rechtertak-afwijking: wel of geen $2\ \Omega$ weerstand? `ONZEKER` zonder originele examenblad.)*
- **Deelvragen (verbatim uit `img_6198.jpeg`):**
  - *"Given the reading on the Voltmeter: 20 V (take as reference)"*
  - *"Values of $R_1, R_2, L_1, L_2, C$ are known"*
  - `a) Find active / reactive power of the source.` *(source onderstreept)*
  - `b) Find the power factor of the total circuit` *(total onderstreept)*
  - `c) Draw the phasor diagram of both voltages and currents. Do it on scale!`

---

### 1F-4 — `2025-01-13 (EN)` *(Q1 / Part 2)*
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2025-01-13`), `assets/wiki/img_3797.jpeg` (helderste foto, was 90° gedraaid), `assets/wiki/whatsapp_image_2025-01-13_at_12.12.41.jpeg`, en oplossing `assets/wiki/img_3798.jpeg`.
- **Cropped figuur:** `assets/crops_oef/1f_2025_01_13_en.png` *(correct rechtop gedraaid!)*
- **Schakeling & gegevens:**
  - Bron (+ boven `B`, − onder `A`), frequentie **$100\ \text{Hz}$** *(bronspanning onbekend!)*.
  - Serie-weerstand (B–D): **$5\ \Omega$**, stroom $\underline{I}$ naar rechts.
  - Parallelle middentak (D–A): condensator **$-3j\ \Omega$**, stroom $\underline{I}_C$ omlaag.
  - Parallelle rechtertak (D–A): onbekende $R$ in serie (via knoop `E`) met onbekende $L$, stroom $\underline{I}_L$ omlaag.
  - Gegeven (`img_3797.jpeg`):
    - $I = 25{,}3\ \text{A}$
    - $I_C = 40\ \text{A}$
    - $I_L = 17{,}9\ \text{A}$
    - *"I is lagging Ic"*
  - **Kleine getalafwijking tussen 2 studentenfoto's:** `whatsapp_image_...` vermeldt $I = 23{,}5\ \text{A}$ en $I_L = 17{,}35\ \text{A}$ i.p.v. $25{,}3\ \text{A}$ / $17{,}9\ \text{A}$.
- **Gevraagd (verbatim uit `img_3797.jpeg`):**
  - *"Find $R$ & $L$; $\underline{V}_{ab}$; $P, Q$ & $S$ (generated? consumed?), Draw a phasor diagr[am]"*

---

### 1F-5 — `2024-08-22 (NL)` *(bestandsnaam `examen_30aug.jpg`)*
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2024-08-22`), `assets/wiki/examen_30aug.jpg` (midden)
  - Cloud `/f/920991` (`Solutions to Exam questions AC Grids_.pdf`, p.15 — *"Single-phase problem"*, *bevat uitgewerkte oplossing!*)
- **Cropped figuur:** `assets/crops_oef/1f_2024_08_22_nl.png`
- **Schakeling & gegevens:**
  - Bron: **$230\ \text{V}$, $50\ \text{Hz}$** (+ boven `A`, − onder `B`).
  - Serie-weerstand (A–D): **$15\ \Omega$**.
  - Parallelle middentak (D–B): **$10\ \Omega$** in serie (via knoop `E`) met **$110\ \text{mH}$**.
  - Parallelle rechtertak (D–B): **$100\ \mu\text{F}$**.
- **Deelvragen (verbatim uit `examen_30aug.jpg`):**
  - *"bereken:"*
  - *"- totale stroom"*
  - *"- $\underline{V}_{DB}$"*
  - *"- Vermogen over DB"*
  - *"- Vermogen over bron"*
  - *"- fasordiagram spanningen & stromen"*

---

### 1F-6 — `2024-01-20 (NL)` *(Vraag 1)*
- **Bronnen:**
  - Studforum Wiki (`pub/bac2/elektromagnetisme`, sectie `2024-01-20`), `assets/wiki/449816228_957863642758345_1494290424072223757_n.jpg` (bovenkant)
  - Cloud `/f/890817` (`Examenvraag 1 20_01_2024.pdf`, p.1–2 — *uitgewerkte oplossing door Seppe Huybrechts*)
- **Cropped figuur:** `assets/crops_oef/1f_2024_01_20_nl.png`
- **Schakeling & gegevens:**
  - Bron: $V_S$ (+ boven, − onder), **$50\ \text{Hz}$** *(grootte onbekend)*.
  - Bovenste tak: ampèremeter `A` (**$12\ \text{A}$**) in serie met impedantie **$2 + 3j\ \Omega$**.
  - Parallelle middentak: onbekende impedantie **`Z`** in serie met ampèremeter `A` (**$5\ \text{A}$**).
  - Parallelle rechtertak: weerstand **$3\ \Omega$** (met voltmeter `V` = **$30\ \text{V}$** erover) in serie met condensator **$100\ \mu\text{F}$**.
- **Gevraagd (verbatim uit foto):**
  - *"Gevr: $Z$? $V_S$? $S, Q$ & $P$? fasordiagram?"*

---

### 1F-7 — `2023-01-18 (NL & EN)` *(Campus Leuven & De Nayer)*
- **Bronnen:**
  - NL PDF: Studforum Wiki `examen-wisselstroomnetten-jan-18_campus_de_nayer_ook_van_joris_.pdf` p.2 (vraag 2)
  - EN PDF: Studforum Wiki `exam_18_01.pdf` p.1 (*Question I*)
  - NL foto: Studforum Wiki `20230118_164256.png` (*Deel 2*)
- **Cropped figuren:** `assets/crops_oef/1f_2023_01_18_nl.png` (witte achtergrond, scherp) · `assets/crops_oef/1f_2023_01_18_en.png` (donkere achtergrond)
- **Schakeling & gegevens (identiek in NL PDF p.2 & EN PDF p.1):**
  - Linker spanningsbron (D–N, + boven): **$8\angle 30^\circ\ \text{V}$**.
  - Rechter stroombron (N–B, pijl omhoog): **$1\angle 90^\circ\ \text{A}$**.
  - Bovenste tak (D–B, stroom $\underline{I}_5$ naar rechts): **$-2j\ \Omega$** in serie met **$4j\ \Omega$**.
  - Middentak links (D–A, stroom $\underline{I}_3$ naar rechts): **$2\ \Omega$**.
  - Middentak rechts (A–B, stroom $\underline{I}_4$ naar rechts): **$2j\ \Omega$**.
  - Verticale middentak (A–N, stroom $\underline{I}$ omlaag): **$-j\ \Omega$**.
  - **Afwijking in NL foto `20230118_164256.png`:** student schreef **`-2j`** op de verticale condensator (i.p.v. **`-j`** in beide PDF's) en wisselde de pijllabels `I3`/`I4`.
- **Deelvragen:**
  - **NL PDF (verbatim):** `1) Bep I̲` · `2) teken fasorschema van alle spanningen en stromen.`
  - **EN PDF (verbatim):** `- Find I̲` · `- Draw phasors of all currents and voltages. for voltages use tail to tail principle`

---

## 3. Opmerkelijke pre-2021 AC-oefeningen (referentie, excl. Trillingen & Golven)

*Buiten het huidige curriculum vanaf 2021–2022, enkel ter volledigheid gemarkeerd:*
- **`Examen Januari 2018.pdf` p.1** (Cloud `Courses Before 2021/Elektromagnetisme/Voorbeeld Examens/`):
  - Op-amp AC-oefening: $V_i(t) = 15\cos(150000t + 30^\circ)\ \text{V}$, $Z_1 = 500\ \Omega + 5\ \text{mH}$, $Z_2 = 2\ \text{mH}$, $Z_3 = 10\ \text{nF}$, $Z_4 = 5\ \text{mH}$ — zoek $V_o, I_o$, complex vermogen van $Z_2$, frequentie waarvoor stroom door $Z_4 = 0$. *(Let op: eerste vraag van dit examen is Maxwell/Faraday-golfvergelijking → buiten scope.)*
  - Brugcircuit met stroombron: $I_{\text{in}} = 10\angle 0^\circ\ \text{A}$, $\omega = 1000\ \text{rad/s}$, $R_1 = R_2 = 20\ \Omega$, $R_3 = 30\ \Omega$, $R_4 = 10\ \Omega$, $L = 5\ \text{mH}$ — zoek stroom door $R_1$, spanning op $a$, totaal complex vermogen, frequentie waarvoor $|V_a| = |V_b|$.
- **`VoorbeeldExamen2020.pdf` p.2** *(eigenlijke examendatum: `01/02/2018`)*:
  - Ideale op-amp AC-oefening (MCQ vragen 6–7): $\underline{V}_i = 25\angle 60^\circ\ \text{V}$, $\omega = 6000\ \text{rad/s}$, $R_1 = 500\ \Omega$, $R_2 = 250\ \Omega$, $L = 15\ \text{mH}$ — zoek spanning en stroom aan de ingang van de op-amp.
