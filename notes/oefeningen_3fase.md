# 3-Fase Examenoefeningen — Wisselstroomnetten (KU Leuven Groep T, Bac 2)

> **Bereik:** Alle unieke 3-fase rekenoefeningen uit het huidig curriculum (**2022–2026**), visueel geverifieerd op de originele bronfoto's en PDF's. Oudere/ongedateerde pre-2021 3-fase- en 2-wattmeteroefeningen staan apart in **Sectie 3** (Trillingen & Golven uitgesloten).  
> **Beleid:** **Geen spoilers/uitwerkingen**, geen verzonnen waarden. Alle afwijkingen tussen studentrecalls, ontbrekende gegevens (bv. inductief/capacitief, frequentie, fasevolgorde) of onduidelijke handschriften zijn expliciet gemarkeerd als **`ONZEKER`**.

---

## 0. Examenhints van de prof (uit `notes/professor_hints.md`)

- **Niks gegeven = rechtsdraaiend systeem** (`1 → 2 → 3 → 1` of `A → B → C`). *(p. 9, p. 16)*
- **Standaardnotatie `3 × 400 V`** (of `3 × 208 V`, `3 × 200 V`, `3 × 173 V`) betekent **lijnspanning** $V_L$. *(p. 14)*
- **Formulering "vermogens":** leid de gevraagde verbanden af uit de **vermogensdriehoek** ($P, Q, S, \cos\varphi$). *(p. 15)*
- **Magische driehoek** (`I_L = √3 I_f` / fasorconstructie in $\Delta$) vlot kunnen gebruiken. *(p. 12, p. 15)*
- **Conventie lijnspanning:** $\underline{V}_{AB} = \underline{V}_A - \underline{V}_B$ (`+` bij `A`, `-` bij `B`; vector van `B` naar `A`). *(p. 10)*
- **2-wattmetermethode:** let op dat de hoek $\varphi$ in de wattmeterformule **niet** gelijk is aan $\varphi_Z$ ($\varphi \neq \varphi_Z$). *(p. 15)*
- **Oefeningen examen $\ll$ oefeningen oefenzittingen** (zeker voor 3-fase). *(p. 15)*
- **Evenwichtige $\Delta$-bronschakeling:** $\underline{V}_1 + \underline{V}_2 + \underline{V}_3 = 0 \implies$ geen interne circulatiestroom. *(p. 12)*

---

## 1. Overzicht unieke 3-fase oefeningen (2022–2026)

| ID | Datum / examens | Configuratie | Type | Bijgesneden afbeelding(en) |
|---|---|---|---|---|
| **3F-1** | **2026-01-15 (EN)** + `AC Exam 15 Jan 2025.pdf` p.1 + **2022-01-20 (NL)** | Gebalanceerde $\Delta$ (`3×173 V`), knopen $A, B$ | Lijn-/fasestromen, fasordiagram, $P/Q/S$, $\underline{V}_{AB}$ | `assets/crops_oef/3f_2026_01_15_q3.png`, `3f_2025_01_15_pdf_p1.png`, `3f_2022_01_20_delta.png` |
| **3F-2** | **2022-01-20 (NL)** — *Stan Coene p.9 (afwijkende/ongebalanceerde variant)* | Ongebalanceerde $\Delta$ (`3×173 V`), knopen $A, B, C$ | Lijn-/fasestromen, $S/P/Q$, knoopspanningen $V_A, V_B$ | `assets/crops_oef/3f_2022_01_20_stan_p9.png` |
| **3F-3** | **2025-01-30 (EN)** | Gebalanceerde Y–Y met lijnimpedantie $\underline{Z}_1$ | Lijnstromen, lijnspanningen, $V_{Z_2}$, fasordiagram | `assets/crops_oef/3f_2025_01_30_yy.png` |
| **3F-4** | **2025-01-13 (EN)** | Gebalanceerde Y (`S=150 kVA`) + 1-fase $\underline{Z}=-3j$ (`a–b`) | $\underline{I}_a, \underline{I}_b, \underline{I}_c$, $P, Q, S, \text{PF}$ (geleverd/verbruikt) | `assets/crops_oef/3f_2025_01_13_q3.png` |
| **3F-5** | **2024-08-22 (NL)** | Ongebalanceerde $\Delta$ (`3×400 V`) + 2 wattmeters (`a`, `c`) | Wattmeters, $P_{\text{tot}}$, $Q_{\text{tot}}$ (niet via WM!), $\text{PF}_{\text{tot}}$ | `assets/crops_oef/3f_2024_08_22_delta_2wm.png` |
| **3F-6** | **2024-01-20 (NL)** | Gebalanceerde $\Delta$ (`S₂=80 kVA`) + 1-fase $\underline{Z}_1$ (`b–c`), `240 V` | $\underline{I}_a, \underline{I}_b, \underline{I}_c$, fasordiagrammen | `assets/crops_oef/3f_2024_01_20_delta_1f.png` |
| **3F-7** | **2023-01-18 (NL & EN)** *(Campus Leuven + De Nayer)* | Ongebalanceerde resistieve $\Delta$ (`3×208 V`, `{30, 60, 90} Ω`) + 2 wattmeters (`a`, `c`) | Lijnstromen, $P_{\text{tot}}$, 2-WM schema, WM-lezingen, controle $P_{\text{tot}}$ | `assets/crops_oef/3f_2023_01_18_nl_denayer.png`, `3f_2023_01_18_en.png`, `3f_2023_01_18_nl_photo.png` |

**Totaal uniek (2022–2026):** **7 unieke 3-fase oefeningen** (6 hoofdexamens + 1 duidelijk afwijkende ongebalanceerde variant in Stan Coene p.9).

---

## 2. Volledige opgaven (verbatim, zonder uitwerkingen)

### 3F-1 — Gebalanceerde $\Delta$-belasting met knopen $A$ en $B$ (`3×173 V`)
- **Bronnen (gededupliceerd):**
  - Wiki `2026-01-15 (EN)`: `assets/wiki/q3.jpeg` *(wiki-sectie `2026-01-15 (EN)`)*
  - Cloud `AC Exam 15 Jan 2025.pdf`, **p. 1** (Nextcloud `/f/942434`) — *Let op: bestandsnaam zegt `15 Jan 2025`, maar alle vragen matchen het `2026-01-15 (EN)` wiki-examen!*
  - Wiki `2022-01-20 (NL)`: `assets/wiki/271354548_3081308668798269_9047667606863425989_n.jpg` *(label op foto: "Ongeveer examen 20/1/22")*
- **Bijgesneden figuren:**
  - `assets/crops_oef/3f_2026_01_15_q3.png`
  - `assets/crops_oef/3f_2025_01_15_pdf_p1.png`
  - `assets/crops_oef/3f_2022_01_20_delta.png`
- **Schema & gegevens:**
  - 3-fase lijnspanning: **`3 × 173 V`**, lijnen `1`, `2`, `3`.
  - Gebalanceerde $\Delta$-belasting met in elke tak een weerstand $R$ en spoel $L$ in serie:
    - Tak `1–2`: $R$ (bij knoop `1`) → knoop **`A`** → $L$ (bij knoop `2`)
    - Tak `2–3`: $R$ (bij knoop `2`) → knoop **`B`** → $L$ (bij knoop `3`)
    - Tak `1–3`: $L$ (bij knoop `1`) → $R$ (bij knoop `3`)
  - **`AC Exam 15 Jan 2025.pdf` p. 1:** `V_12 → reference`, `R = 30`, `L = 31.5 mH`. **`ONZEKER`:** frequentie $f$ staat **niet** vermeld op p. 1 van deze PDF (op `q3.jpeg` staat wel `50 Hz`).
  - **`q3.jpeg` (2026-01-15 EN):** `50 Hz`, `R = 30 Ω`, `L = 31,8 mH` ($\omega L \approx 10\ \Omega$). *Geen deelvragen op de foto zelf.*
  - **`2022-01-20 (NL)`:** `173 V`, `30 Ω` en `10j Ω` (komt overeen met $L = 31{,}83\ \text{mH}$ bij $50\ \text{Hz}$).
- **Deelvragen (verbatim):**
  - *`AC Exam 15 Jan 2025.pdf` p. 1:*
    - `1) find the line currents`
    - `2) draw the phasor diagram (to scale)`
      - `draw : source voltages`
      - `: I_1`
      - `: phase 1 : partial voltages (node A must be visible) and current`
    - `3) find the systems active, reactive and apparent power.`
    - `4) find V_ab`
  - *`2022-01-20 (NL)` foto:*
    - `geef alle lijn en fasestromen`
    - `geef fasordiagram`
    - `bepaal alle vermogens van de load`
    - `geef V_AB.`

> [!WARNING]
> **Kleine waardeverschillen tussen bronnen (`ONZEKER`):** `q3.jpeg` geeft $L = 31{,}8\ \text{mH}$ bij `50 Hz` ($\implies j10\ \Omega$, identiek aan Jan 2022), terwijl `AC Exam 15 Jan 2025.pdf` p. 1 $L = 31{,}5\ \text{mH}$ schrijft zonder $f$. Fasevolgorde niet expliciet vermeld $\implies$ rechtsdraaiend (`1 → 2 → 3`).

---

### 3F-2 — Ongebalanceerde $\Delta$-belasting met knopen $A, B, C$ (`3×173 V`, Stan Coene-variant)
- **Bron:** Cloud `WN Samenvatting + Examenoplossingen Stan Coene.pdf`, **p. 9** (Nextcloud `/f/876305`, vraag 2)
- **Bijgesneden figuur:** `assets/crops_oef/3f_2022_01_20_stan_p9.png` *(enkel schema, zonder oplossing)*
- **Schema & gegevens:**
  - Lijnspanning: **`173 V`** (`3 × 173 V`), lijnen `L1, L2, L3`, driehoekshoekpunten `D, E, F`.
  - Tak `D–E`: `30 Ω` (bij `D`) → knoop **`A`** → `10j Ω` (bij `E`)
  - Tak `E–F`: `20 Ω` (bij `E`) → knoop **`B`** → `15j Ω` (bij `F`)
  - Tak `F–D`: `20j Ω` (bij `D`) → knoop **`C`** → `40 Ω` (bij `F`)
- **Deelvragen:** **`ONZEKER`** — geen letterlijke vraagstelling bij het schema op p. 9; uit de uitgewerkte berekening blijken (zonder uitwerking te tonen): fasestromen, lijnstromen, fasordiagram, complexe vermogens $S$ ($P, Q$) en knoopspanningen $V_A, V_B$ t.o.v. de gekozen referentie. *(Let op: deze bron gebruikt een **andere** fasevolgorde dan rechtsdraaiend: `0°, 120°, 240°`.)*

---

### 3F-3 — Gebalanceerde Y–Y schakeling met lijnimpedantie
- **Bron:** Wiki `2025-01-30 (EN)`: `assets/wiki/img_6199.jpeg` *(wiki-sectie `2025-01-30 (EN)`, Part 3)*
- **Bijgesneden figuur:** `assets/crops_oef/3f_2025_01_30_yy.png`
- **Schema & gegevens:**
  - Stergeschakelde 3-fasebron zonder nulgeleider: `V_an = 120∠0° V` (klemmen `a, b, c`, sterpunt `n`). Fasevolgorde niet expliciet vermeld $\implies$ rechtsdraaiend (`a → b → c`).
  - Lijnimpedantie op elke lijn: `Z_1 = (3 + 2j) Ω`.
  - Gebalanceerde sterbelasting (zonder nulgeleider): `Z_2 = (4 - 3j) Ω` per fase.
- **Deelvragen (verbatim):**
  - `a) Find the line currents`
  - `b) Determine the line voltages, and voltage across Z_2.`
  - `c) Draw a phasor diagram where you mention the phase voltages and the voltage between Z_2.`

---

### 3F-4 — Gebalanceerde Y-belasting + 1-fase capacitieve last (`3×200 V`)
- **Bronnen (gededupliceerd):**
  - Wiki `2025-01-13 (EN)`: `assets/wiki/img_3797.jpeg` *(scherpste foto; **90° gedraaid in ruw bestand**, rechtgezet in crop)*
  - Wiki `2025-01-13 (EN)`: `assets/wiki/whatsapp_image_2025-01-13_at_12.12.41.jpeg` *(lagere leesbaarheid)*
  - Cloud `Solutions to Exam questions AC Grids_.pdf`, **p. 10–11** (Nextcloud `/f/920991`, gelabeld `13.01.25`)
- **Bijgesneden figuur:** `assets/crops_oef/3f_2025_01_13_q3.png`
- **Schema & gegevens:**
  - 3-fase bron: **`3 × 200 V`**, lijnen `a, b, c`.
  - Gebalanceerde Y-belasting (`Z_p`, "Balanced load"): **`S = 150 kVA`**, **`PF = 0,906`**.
  - 1-fase belasting tussen lijnen `a` en `b`: **`-3j`** ($\Omega$).
  - **`ONZEKER` (verschil wiki vs. Cloud):** Op de wiki-foto `img_3797.jpeg` staat **niet** vermeld of `PF = 0,906` inductief of capacitief is en ook geen fasevolgorde. `Solutions to Exam questions AC Grids_.pdf` p. 10 vermeldt expliciet **`inductive`** en **`sequence is a-b-c`**.
- **Deelvragen (verbatim uit `img_3797.jpeg`):**
  - `Find I_a, I_b, I_c ; P & Q, S, pf? generated? consumed?`

---

### 3F-5 — Ongebalanceerde $\Delta$-belasting (`3×400 V`) met 2-wattmetermethode
- **Bronnen (gededupliceerd):**
  - Wiki `2024-08-22 (NL)`: `assets/wiki/examen_30aug.jpg` *(onderste sectie; let op: bestandsnaam zegt `30aug`, wiki-kop zegt `22/08`)*
  - Cloud `Solutions to Exam questions AC Grids_.pdf`, **p. 14** (Nextcloud `/f/920991`)
- **Bijgesneden figuur:** `assets/crops_oef/3f_2024_08_22_delta_2wm.png`
- **Schema & gegevens:**
  - 3-fase lijnspanning: **`3 × 400 V`**, lijnen `a, b, c`. Fasevolgorde niet vermeld $\implies$ rechtsdraaiend (`a → b → c`).
  - Ongebalanceerde $\Delta$-belasting:
    - Tak `a–b`: **`2 + 3j Ω`**
    - Tak `a–c`: **`3 - j Ω`**
    - Tak `b–c`: **`4 Ω`**
- **Deelvragen (verbatim):**
  - `sluit WM1 aan a en WM2 aan c`
  - `bereken vermogens van deze en totale vermogen`
  - `bereken Q van belasting (→ niet met wattmeters, want onevenwichtig)`
  - `bereken PF totaal van belasting`

---

### 3F-6 — Gebalanceerde $\Delta$-belasting + 1-fase last `Z₁` tussen `b` en `c` (`240 V`)
- **Bronnen (gededupliceerd):**
  - Wiki `2024-01-20 (NL)`: `assets/wiki/449816228_957863642758345_1494290424072223757_n.jpg` *(sectie ②)*
  - Cloud `Solutions to Exam questions AC Grids_.pdf`, **p. 16–17** (Nextcloud `/f/920991`)
- **Bijgesneden figuur:** `assets/crops_oef/3f_2024_01_20_delta_1f.png`
- **Schema & gegevens:**
  - Lijnspanning: **`240 V`**, lijnen `a, b, c`.
  - Gebalanceerde $\Delta$-belasting (gelabeld `Z`) + 1-fase belasting `Z_1` tussen lijnen **`b` en `c`**.
  - Gegeven op wiki-foto:
    - `S_1 = 200 kVA`, `PF_1 = 0,8`
    - `S_2 = 80 kVA`, `PF_2 = 0,9`
  - **`ONZEKER` (cruciale verduidelijking via Cloud):** Op de wiki-foto staat **niet** bij of `S₁`/`S₂` inductief of capacitief zijn en ook **niet** dat `S₁` het *totale* bronvermogen is (zoals op de wiki-foto lijken `Z₁` en `S₁` verward te kunnen worden). `Solutions to Exam questions AC Grids_.pdf` p. 16 verduidelijkt: de **gebalanceerde $\Delta$-last** is `80 kVA, PF = 0,9 (inductief)`, en het **totale bronvermogen** is `200 kVA, PF = 0,8 (inductief)`.
- **Deelvragen (verbatim uit wiki-foto):**
  - `Gevr: I_a, I_b & I_c ?`
  - `fase diagrammen ?`

---

### 3F-7 — Ongebalanceerde resistieve $\Delta$-belasting (`3×208 V`) met 2-wattmetermethode
- **Bronnen (gededupliceerd — 5 bronbestanden!):**
  - Wiki `2023-01-18 (NL)`: `assets/wiki/examen-wisselstroomnetten-jan-18_campus_de_nayer_ook_van_joris_.pdf`, **p. 2**
  - Wiki `2023-01-18 (NL)`: `assets/wiki/kbqv-ntdrnsvo__ilrx_ww.jpg` *(Deel 3)*
  - Wiki `2023-01-18 (EN)`: `assets/wiki/exam_18_01.pdf`, **p. 1**
  - Cloud `WN Samenvatting + Examenoplossingen Stan Coene.pdf`, **p. 7** (Nextcloud `/f/876305`)
  - Cloud `Solutions to Exam questions AC Grids_.pdf`, **p. 5–6** (Nextcloud `/f/920991`)
- **Bijgesneden figuren:**
  - `assets/crops_oef/3f_2023_01_18_nl_denayer.png`
  - `assets/crops_oef/3f_2023_01_18_en.png`
  - `assets/crops_oef/3f_2023_01_18_nl_photo.png`
- **Gegevens & belangrijke bronafwijking (`ONZEKER`):**
  - 3-fase lijnspanning: **`3 × 208 V`**, referentie `V_ab` (`kbqv...jpg`).
  - Alle 4 studentrecalls bevatten **exact dezelfde drie weerstanden `{30 Ω, 60 Ω, 90 Ω}`** in $\Delta$ met 2 wattmeters op lijnen `a` en `c`, maar ze wisselen de posities over de drie takken:

  | Bron | Tak `a–b` (`A–B`) | Tak `b–c` (`B–C`) | Tak `a–c` (`A–C`) |
  |---|---|---|---|
  | `examen-wisselstroomnetten-jan-18...pdf` p. 2 (NL) | **30 Ω** | **60 Ω** | **90 Ω** |
  | `WN Samenvatting + Examenoplossingen Stan Coene.pdf` p. 7 (NL) | **30 Ω** | **60 Ω** | **90 Ω** *(let op: rekenfoutje `30` i.p.v. `90` in Stan's formule op p. 7)* |
  | `exam_18_01.pdf` p. 1 (EN) | **30 Ω** | **90 Ω** | **60 Ω** |
  | `kbqv-ntdrnsvo__ilrx_ww.jpg` (NL) | **60 Ω** | **30 Ω** | **90 Ω** |

- **Deelvragen (verbatim — NL foto `kbqv-ntdrnsvo__ilrx_ww.jpg`):**
  - `a) geef lijnstromen`
  - `b) geef totale actief vermogen`
  - `c) teken 2-Wattmeter methode op de figuur (verplicht met I_a & I_c werken)`
  - `d) geef vermogen dat elke meter leest`
  - `e) geef totaal actief vermogen met de 2 vanuit d)`

---

## 3. Apart gemarkeerd: Pre-2021 / ongedateerde 3-fase & 2-wattmeter oefeningen

*(Buiten huidig 2022–2026 examenbereik, maar nuttig als extra oefening op 2-wattmetermethode & PF-correctie. Trillingen & Golven uitgesloten.)*

| ID | Bron / datum | Korte beschrijving (zonder uitwerking) | Crop / referentie |
|---|---|---|---|
| **PRE-1** | `2019-09-04` herexamen NL (`assets/wiki/elektromagnetisme_examen04-09-2019-3fase.jpg`) + Cloud `Solutions to Exam questions AC Grids_.pdf` **p. 19–20 (boven)** (`/f/920991`) | Ongebalanceerde **Y**-belasting (`Z_a = 6+8j`, `Z_b = 3-4j`, `Z_c = 12+16j`, `3×200 V`, `abc`), 2 wattmeters op `a` & `c`. Deel b): `Z_b` wordt kortgesloten. *(Let op kwaliteitsfout in Tural's uitwerking op p. 19: hij gebruikt $\underline{V}_L = \sqrt{3}\,\underline{V}_p\angle 30^\circ$ terwijl dat bij een ongebalanceerde Y zonder nulgeleider **niet** geldt!)* | `assets/crops_oef/3f_pre2021_2019_09_04_y_2wm.png` |
| **PRE-2** | Cloud `Solutions to Exam questions AC Grids_.pdf` **p. 20 (onder)** (`/f/920991`, ongedateerd) | Gebalanceerde $\Delta$-belasting (`3×230 V`, `abc`), `|I_AB| = 2,5 A`, `PF = 0,72` (inductief). Deel b): voeg `Q_C = 1,5 kVAR` toe, bepaal nieuwe `S` en `PF`. | — *(enkel in Cloud PDF p. 20)* |
| **PRE-3** | Cloud `VoorbeeldExamen2020.pdf` **p. 1–2** *(koptekst: `Electromagnetism 01/02/2018`)* | MCQ: ongebalanceerde $\Delta$-belasting (`Z₁=10+10j`, `Z₂=10+20j`, `Z₃=10+30j Ω`), **niet-gebalanceerde** $\Delta$-bron (`180∠30° V`, `I₁ = 5∠30° A`), 2 wattmeters (`W₁, W₂`). | — |
| **PRE-4** | Cloud `Examen Januari 2018.pdf` **p. 2** | Twee 3-fase belastingen parallel op `380 V, 50 Hz`: Last 1 (Y, `26 kW`, `cos φ = 0,81` naijlend) en Last 2 ($\Delta$, `13+18j Ω`/fase). PF-correctie met condensatorbank naar `0,85`. | — |
| **PRE-5** | Cloud `VoorbeeldExamen2016.pdf` **p. 2–3** *(koptekst: `Electromagnetism 26/01/2013`)* | MCQ: negatieve-volgorde $\Delta$-bron (`180∠30° V`), gebalanceerde Y-belasting (`10+10j Ω`), 2 wattmeters (`W₁, W₂`). | — |
