// =============================================================================
// Wisselstroomnetten — 1-fase & 3-fase examenoefeningen (Deel 2 & 3)
// Zuiver studiemateriaal — luchtige witte opmaak, géén spoilers, klikbare bronnen
// KU Leuven Groep T, Bachelor 2 · Typst 0.14.2 compatibel
// =============================================================================

#let kul-blue       = rgb("#004070")
#let kul-blue-light = rgb("#EDF4F9")
#let accent-teal    = rgb("#0F766E")
#let accent-teal-bg = rgb("#F0FDFA")
#let accent-amber   = rgb("#B45309")
#let accent-amber-bg = rgb("#FFFBEB")
#let accent-amber-bd = rgb("#FCD34D")
#let ink            = rgb("#0F172A")
#let muted          = rgb("#475569")
#let line-gray      = rgb("#CBD5E1")
#let soft-rule      = rgb("#E2E8F0")

#let wiki-base = "https://wiki.studforum.net/pub/bac2/elektromagnetisme"

#set document(
  title: "Wisselstroomnetten — 1-fase & 3-fase examenoefeningen (Deel 2 & 3)",
  author: "Tom Van Doorselaere",
)

#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.6cm, left: 1.7cm, right: 1.7cm),
)

#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 9.2pt, fill: ink, lang: "nl")
#set par(leading: 0.54em, spacing: 0.52em)
#set heading(numbering: none)

#show heading.where(level: 1): it => {
  v(0.95em, weak: true)
  block(
    width: 100%,
    inset: (bottom: 4pt),
    stroke: (bottom: 1.6pt + kul-blue),
    breakable: false,
    above: 0.7em,
    below: 0.5em,
  )[#text(fill: kul-blue, size: 12.2pt, weight: "bold")[#it.body]]
}

#show heading.where(level: 2): it => {
  v(0.65em, weak: true)
  block(breakable: false, above: 0.5em, below: 0.35em)[
    #text(fill: accent-teal, size: 10pt, weight: "bold")[#it.body]
  ]
}

// Klikbare bron-badges
#let lbadge(label, url, bg: kul-blue-light, fg: kul-blue, bd: none) = {
  let pill = box(
    fill: bg,
    stroke: if bd == none { 0.4pt + fg.lighten(60%) } else { 0.4pt + bd },
    radius: 2.5pt,
    inset: (x: 4.5pt, y: 1.6pt),
    baseline: 18%,
  )[#text(size: 6.8pt, weight: "semibold", fill: fg)[#label]]
  if url == none { pill } else { link(url)[#pill] }
}

#let wiki-nl(label, anchor) = lbadge(label, wiki-base + anchor, bg: kul-blue-light, fg: kul-blue)
#let wiki-en(label, anchor) = lbadge(label, wiki-base + anchor, bg: accent-teal-bg, fg: accent-teal)
#let pdf-link(label, url)   = lbadge(label, url, bg: accent-teal-bg, fg: accent-teal)
#let cloud-link(label, url) = lbadge(label, url, bg: rgb("#F1F5F9"), fg: rgb("#334155"), bd: line-gray)
#let unsure-tag(label) = lbadge(label, none, bg: accent-amber-bg, fg: accent-amber, bd: accent-amber-bd)
#let vtag(label) = box(baseline: 18%, inset: (right: 1pt, y: 1.6pt))[#text(size: 6.8pt, weight: "semibold", fill: rgb("#64748B"))[#label]]

// Luchtige oefening-opmaak: witte achtergrond, dunne gekleurde linkerlijn, geen zware doos!
#let oef(
  id,
  title,
  badges: (),
  body,
  figure: none,
  fig-width: 66%,
  fig-caption: none,
) = {
  block(
    width: 100%,
    inset: (left: 10pt, top: 3pt, bottom: 5pt),
    stroke: (left: 2.4pt + kul-blue),
    breakable: false,
    above: 0.7em,
    below: 0.4em,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: (left + top, left + top),
      box(fill: kul-blue, radius: 2pt, inset: (x: 5pt, y: 1.6pt))[
        #text(fill: white, size: 7.5pt, weight: "bold")[#id]
      ],
      [
        #text(weight: "bold", size: 9.7pt, fill: ink)[#title]
        #if badges.len() > 0 [
          #v(0.18em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #v(0.32em)
    #body
    #if figure != none [
      #v(0.4em)
      #align(center)[
        #image(figure, width: fig-width)
        #if fig-caption != none [
          #v(0.15em)
          #text(size: 7.4pt, style: "italic", fill: muted)[#fig-caption]
        ]
      ]
    ]
  ]
  v(0.15em)
  line(length: 100%, stroke: 0.4pt + soft-rule)
}

// =============================================================================
// Voorblad
// =============================================================================
#page(margin: 2.2cm, header: none, footer: none)[
  #v(1.2cm)
  #image("../assets/generated/kuleuven_logo.png", width: 5.5cm)
  #v(3.2cm)
  #line(length: 100%, stroke: 2pt + kul-blue)
  #v(0.8cm)
  #text(fill: accent-teal, size: 9.5pt, weight: "semibold", tracking: 1.1pt)[
    KU LEUVEN · FACULTEIT INDUSTRIËLE INGENIEURSWETENSCHAPPEN · GROEP T
  ]
  #v(0.45cm)
  #text(fill: kul-blue, size: 28pt, weight: "bold")[
    Wisselstroomnetten
  ]
  #v(0.2cm)
  #text(fill: ink, size: 17pt, weight: "medium")[
    1-fase & 3-fase examenoefeningen (Deel 2 & 3)
  ]
  #v(0.8cm)
  #line(length: 100%, stroke: 0.75pt + accent-teal)
  #v(1fr)
  #grid(
    columns: (1fr, 1fr),
    [
      #text(size: 8.5pt, fill: muted)[*Auteur*]\
      #text(size: 10.5pt, weight: "semibold", fill: ink)[Tom Van Doorselaere]
    ],
    align(right)[
      #text(size: 8.5pt, fill: muted)[*Opleiding & academiejaar*]\
      #text(size: 10.5pt, weight: "semibold", fill: ink)[Bachelor 2 · 2026–2027]
    ],
  )
]

// =============================================================================
// Intro
// =============================================================================
#page(margin: 2.2cm)[
  #show link: it => underline(text(fill: rgb("#1D4ED8"), it))
  #v(2.5cm)
  #text(fill: kul-blue, size: 18pt, weight: "bold")[Info]
  #v(0.4cm)
  #line(length: 100%, stroke: 1.2pt + accent-teal)
  #v(0.7cm)
  #set text(size: 10.5pt, fill: ink)
  #set par(leading: 0.7em, spacing: 1.1em)

  *Fout gevonden?*\
  #link("https://github.com/IntelCoreI6/wisselstroom_examenvragen/issues/new?template=fout.yml&title=%5BDeel%202%2F3%20Opgave%5D%20")[Meld een issue op GitHub]

  *Oplossingen:*\
  #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel2/deel2_1fase_oplossing.pdf")[deel2_1fase_oplossing.pdf] · #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel3/deel3_3fase_oplossing.pdf")[deel3_3fase_oplossing.pdf]

  *Opmerking:*\
  Work in progress — er kunnen nog fouten in staan. Download de PDF niet, want deze wordt regelmatig bijgewerkt.

  *Hoe gemaakt?*\
  Met behulp van AI zijn alle bestanden op Studforum (Nederlandse en Engelse Cloud) en de volledige wiki doorgenomen om alle examenvragen zo goed mogelijk te reconstrueren.
]

// =============================================================================
// Compacte titelpagina / header (luchtig & direct bruikbaar)
// =============================================================================
#v(0.4em)
#text(fill: accent-teal, size: 8.2pt, weight: "semibold", tracking: 0.9pt)[
  KU LEUVEN · FACULTEIT INDUSTRIËLE INGENIEURSWETENSCHAPPEN · GROEP T · BACHELOR 2
]
#v(0.25em)
#text(fill: kul-blue, size: 20pt, weight: "bold")[
  Wisselstroomnetten — 1-fase & 3-fase examenoefeningen
]
#v(0.12em)
#text(fill: muted, size: 11.5pt)[
  Deel 2 & Deel 3 van het examen (2022–2026) · Zuivere opgaven zonder spoilers
]
#v(0.45em)
#line(length: 100%, stroke: 1.8pt + kul-blue)
#v(0.45em)

#text(size: 8.7pt, fill: ink)[
  Dit document bundelt alle unieke *rekenoefeningen* van *Deel 2* (1-fasige schakeling) en *Deel 3* (3-fasige schakeling) uit 2022–2026 — samen met de korte open vragen (*Deel 1*) in `studielijst_examenvragen_wisselstroomnetten.pdf` dekt dit het volledige examen.
  Elke bron-badge is rechtstreeks klikbaar naar de exacte wiki-sectie of het Nextcloud-bestand (paginanummer staat in de badge).
]

#v(0.35em)
#text(size: 7.8pt, fill: muted)[
  *Bronlegende:*
  #wiki-nl("Wiki NL", "#section2101") #h(3pt)
  #wiki-en("Wiki EN / PDF", "#section1501") #h(3pt)
  #cloud-link("Studforum Cloud", "https://cloud.studforum.net/f/920991") #h(3pt)
  #unsure-tag("ONZEKER") *(afwijking tussen bronnen of ontbrekend gegeven — geen waarden verzonnen)*
]

#v(0.55em)
#outline(title: [Overzicht], indent: 1em, depth: 1)

#v(0.4em)
#text(size: 8.2pt, fill: muted)[
  *Tip:* voor alle volledig uitgewerkte (Python-geverifieerde) oplossingen, KCL/KVL-controles, assumpties en examenhints van de professor, zie `oplossingen_oefeningen_wisselstroomnetten.pdf`.
]

#pagebreak()

// =============================================================================
// DEEL 1 — 1-FASE EXAMENOEFENINGEN (DEEL 2 VAN HET EXAMEN)
// =============================================================================
= Deel 2 van het examen · 1-fase rekenoefeningen (2022–2026)

#oef(
  "1F-1",
  "Zelfde topologie als 1F-1a, condensatoren gewisseld (100 µF serie, 200 µF parallel)",
  badges: (
    vtag("2022-variant:"), wiki-nl("2022-01-20 NL", "#section20012022"),
    cloud-link("Stan Coene p.8", "https://cloud.studforum.net/f/876305"),
    vtag("2026-variant:"), wiki-nl("2026-01-21 NL", "#section2101"),
    
  ),
  [
    Deze vraag is ook al eens teruggekomen in 2026, maar met $C_1$ en $C_2$ omgewisselt.

    Bron $underline(V)_S$ in serie met $C_1 = 100 mu"F"$ (A–D), gevolgd door parallelle middentak $R = 10 Omega$ + $L = 50 "mH"$ (D–E–B) en rechtertak $C_2 = 200 mu"F"$ (D–B). De voltmeter over $L$ geeft *$200 "V"$ bij $50 "Hz"$*.
    - Geef alle stromen en spanningen.
    - Teken de fasordiagrammen.
    - Geef alle vermogens voor de $R L$-tak (levert of gebruikt?).
    - Geef het actief vermogen van $V_S$.
    
  ],
  figure: "../assets/generated/1f_1b_circuit.png",
  fig-width: 68%,
  fig-caption: "Hergemaakt Typst-schema (gebaseerd op 2022-01-20 NL / Stan Coene p.8: C₁ = 100 µF in serie, C₂ = 200 µF parallel).",
)

#oef(
  "1F-2",
  "Arbeidsfactor & parallelle compensatiecondensator (100 V, 20 Hz)",
  badges: (
    wiki-en("2026-01-15 EN", "#section1501"),
    cloud-link("AC Exam 15 Jan 2025 p.3", "https://cloud.studforum.net/f/942434"),vtag("(verschillende impedantie waarde tussen bronnen!)")
  ),
  [
    Een bron $V_s = 100 "V"$ ($f = 20 "Hz"$) voedt een serie-impedantie $(2 + 3 j) Omega$ in serie met twee parallelle takken: middentak *$(5 + 2 j) Omega$* en rechtertak $(3 - j) Omega$.
    - *a)* Bepaal de arbeidsfactor van bovenstaande schakeling.
    - *b)* Als we een condensator parallel met de bron schakelen zodat de nieuwe arbeidsfactor $0","95$ is, bepaal dan de capaciteit $C$.
    - *c)* Teken de vermogensdriehoek vóór en na compensatie.
  ],
  figure: "../assets/crops_oef/1f_2026_01_15_en_q2.png",
  fig-width: 50%,
  fig-caption: "Wiki-schema q2.jpeg (2026-01-15 EN).",
)

#oef(
  "1F-3",
  "Onbekende bronspanning met voltmeter over R₁ = 20 V (referentie)",
  badges: (
    wiki-en("2025-01-30 EN", "#section3001"),
    cloud-link("Solutions AC Grids_ p.21", "https://cloud.studforum.net/f/920991"),
    unsure-tag("extra 2 Ω?"),
  ),
  [
    Een bron $underline(V)_S$ stuurt stroom $underline(I)$ door $R_1$ (voltmeter *$20 "V"$, neem als referentie*) en $L_1$ naar een parallelschakeling van $R_2 + L_2$ (stroom $underline(I)_1$) en een capacitieve tak $C$ (stroom $underline(I)_2$).
    *(Wiki geeft geen getallen; Cloud-PDF p.21 geeft $R_1 = 4 Omega$, $X_(L 1) = 4 j Omega$, $R_2 = 5 Omega$, $X_(L 2) = 2 j Omega$, $X_C = -3 j Omega$ met een extra weerstand van $2 Omega$ in serie met $C$ — `ONZEKER`.)*
    - *a)* Bepaal het actief en reactief vermogen van de bron.
    - *b)* Bepaal de arbeidsfactor van de totale schakeling.
    - *c)* Teken het fasordiagram van spanningen en stromen *op schaal*.
  ],
  figure: "../assets/crops_oef/1f_2025_01_30_en_sol_circuit.png",
  fig-width: 50%,
  fig-caption: "Schema met numerieke waarden uit Cloud Solutions AC Grids_ p.21 (Exam 30/01/2025).",
)

#oef(
  "1F-4",
  "Onbekende R & L uit 3 gegeven stromen (100 Hz, I ijlt na op I_C)",
  badges: (
    wiki-en("2025-01-13 EN", "#section1301"),
    unsure-tag("25,3/17,9 vs. 23,5/17,35 A"),
  ),
  [
    Bronspanning onbekend ($f = 100 "Hz"$). Serie-weerstand $5 Omega$ (B–D, stroom $underline(I)$), parallelle middentak condensator $-3 j Omega$ (D–A, stroom $underline(I)_C$) en rechtertak onbekende $R$ in serie met onbekende $L$ (D–E–A, stroom $underline(I)_L$). Gegeven (`img_3797.jpeg`): $I = 25","3 "A"$, $I_C = 40 "A"$, $I_L = 17","9 "A"$ en *„$I$ is lagging $I_C$”*. *(WhatsApp-foto noteert $I = 23","5 "A"$ en $I_L = 17","35 "A"$.)*

    *Gevraagd:* bepaal $R$ en $L$, $underline(V)_(A B)$, en $P, Q, S$ (geleverd/verbruikt?). Teken een fasordiagram.
  ],
  figure: "../assets/crops_oef/1f_2025_01_13_en.png",
  fig-width: 58%,
  fig-caption: "Rechtgezette wiki-foto img_3797.jpeg (2025-01-13 EN).",
)

#oef(
  "1F-5",
  "Gegeven bron 230 V / 50 Hz met serie-R en parallelle RL‖C",
  badges: (
    wiki-nl("2024-08-22 NL", "#section2208"),
    cloud-link("Solutions AC Grids_ p.15", "https://cloud.studforum.net/f/920991"),
  ),
  [
    Bron $230 "V"$, $50 "Hz"$ (A–B) in serie met $15 Omega$ (A–D), gevolgd door een parallelschakeling van $10 Omega$ in serie met $110 "mH"$ (D–E–B) en $100 mu"F"$ (D–B).

    *Bereken:* de totale stroom, $underline(V)_(D B)$, het vermogen over $D B$, het vermogen over de bron, en teken het fasordiagram van spanningen en stromen.
  ],
  figure: "../assets/crops_oef/1f_2024_08_22_nl.png",
  fig-width: 56%,
  fig-caption: "Crop uit examen_30aug.jpg (2024-08-22 NL).",
)

#oef(
  "1F-6",
  "Onbekende impedantie Z en bronspanning V_S uit 2 ampèremeters en 1 voltmeter",
  badges: (
    wiki-nl("2024-01-20 NL", "#section2001"),
    cloud-link("Examenvraag 1 p.1–2", "https://cloud.studforum.net/f/890817"),
  ),
  [
    Bron $V_S$ ($50 "Hz"$, grootte onbekend) in serie met ampèremeter *$12 "A"$* en impedantie $(2 + 3 j) Omega$. Daarna twee parallelle takken: middentak met onbekende impedantie $Z$ en ampèremeter *$5 "A"$*; rechtertak met weerstand $3 Omega$ (voltmeter *$30 "V"$* erover) in serie met $100 mu"F"$.

    *Gevraagd:* $Z$, $V_S$, $S, Q, P$ en het fasordiagram.
  ],
  figure: "../assets/crops_oef/1f_2024_01_20_nl.png",
  fig-width: 58%,
  fig-caption: "Crop uit examenfoto 2024-01-20 NL (Vraag 1).",
)

#oef(
  "1F-7",
  "Netwerk met spanningsbron (8∠30° V) én stroombron (1∠90° A)",
  badges: (
    wiki-nl("2023-01-18 NL", "#section18012023"),
    pdf-link("2023-01-18 EN p.1", "https://wiki.studforum.net/_media/pub/bac2/exam_18_01.pdf#page=1"),
    cloud-link("De Nayer PDF p.2", "https://cloud.studforum.net/f/814862"),
    unsure-tag("−j vs. −2j op foto"),
  ),
  [
    Spanningsbron $8 angle 30 degree "V"$ (D–N, $+$ boven), stroombron $1 angle 90 degree "A"$ (N–B, pijl omhoog). Bovenste tak D–B: $-2 j Omega$ in serie met $4 j Omega$ ($underline(I)_5$ naar rechts). Middentak links D–A: $2 Omega$ ($underline(I)_3$ naar rechts). Middentak rechts A–B: $2 j Omega$ ($underline(I)_4$ naar rechts). Verticale tak A–N: *$-j Omega$* ($underline(I)$ omlaag; NL-foto noteerde $-2 j Omega$ — `ONZEKER`).
    - *1)* Bepaal $underline(I)$.
    - *2)* Teken het fasorschema van alle stromen en spanningen (*tail-to-tail* voor spanningen).
  ],
  figure: "../assets/crops_oef/1f_2023_01_18_nl.png",
  fig-width: 54%,
  fig-caption: "Crop uit Campus De Nayer PDF p.2 (2023-01-18 NL).",
)

#pagebreak()

// =============================================================================
// DEEL 2 — 3-FASE EXAMENOEFENINGEN (DEEL 3 VAN HET EXAMEN)
// =============================================================================
= Deel 3 van het examen · 3-fase rekenoefeningen (2022–2026)

#oef(
  "3F-1",
  "Gebalanceerde Δ-belasting (3×173 V) met tussenknopen A en B",
  badges: (
    wiki-en("2026-01-15 EN", "#section1501"),
    cloud-link("AC Exam 15 Jan 2025 p.1", "https://cloud.studforum.net/f/942434"),
    wiki-nl("2022-01-20 NL", "#section20012022"),
    unsure-tag("L = 31,5 vs. 31,8 mH"),
  ),
  [
    Gebalanceerde driehoeksbelasting op *$3 times 173 "V"$* (`50 Hz`, referentie $underline(V)_12$). Elke tak bevat $R = 30 Omega$ in serie met $L = 31","8 "mH"$ ($approx 10 j Omega$; Cloud-PDF p.1 schrijft $31","5 "mH"$ zonder $f$ — `ONZEKER`). Knoop $A$ zit tussen $R$ (bij lijn 1) en $L$ (bij lijn 2); knoop $B$ zit tussen $R$ (bij lijn 2) en $L$ (bij lijn 3); tak 1–3 heeft $L$ bij lijn 1 en $R$ bij lijn 3.
    - *1)* Bepaal alle lijn- en fasestromen.
    - *2)* Teken het fasordiagram *op schaal* (bronspanningen, $underline(I)_1$, en fase 1: deelspanningen met knoop $A$ zichtbaar + fasestroom).
    - *3)* Bepaal het actief, reactief en schijnbaar vermogen ($P, Q, S$) van de belasting.
    - *4)* Bepaal $underline(V)_(A B)$.
  ],
  figure: "../assets/crops_oef/3f_2026_01_15_q3.png",
  fig-width: 52%,
  fig-caption: "Wiki-schema q3.jpeg (2026-01-15 EN; zelfde opgave als 2022-01-20 NL).",
)

#oef(
  "3F-2",
  "Ongebalanceerde Δ-belasting met knopen A, B en C (Stan Coene-variant)",
  badges: (
    cloud-link("Stan Coene p.9", "https://cloud.studforum.net/f/876305"),
    unsure-tag("geen letterlijke vraagtekst"),
  ),
  [
    Ongebalanceerde driehoeksbelasting op *$3 times 173 "V"$* (hoekpunten `D, E, F`): tak `D–E` = $30 Omega$ (knoop $A$) $+ 10 j Omega$; tak `E–F` = $20 Omega$ (knoop $B$) $+ 15 j Omega$; tak `F–D` = $20 j Omega$ (knoop $C$) $+ 40 Omega$.

    *Gevraagd (`ONZEKER` — gereconstrueerd uit uitwerking):* fasestromen, lijnstromen, fasordiagram, complexe vermogens ($P, Q, S$) en knoopspanningen $V_A, V_B$.
  ],
  figure: "../assets/crops_oef/3f_2022_01_20_stan_p9_clean.jpg",
  fig-width: 66%,
  fig-caption: "Opgeschoond schema uit Stan Coene p.9 (ongebalanceerde Δ-belasting op 3×173 V).",
)

#oef(
  "3F-3",
  "Gebalanceerde Y–Y schakeling met lijnimpedantie",
  badges: (wiki-en("2025-01-30 EN", "#section3001"),),
  [
    Gebalanceerde sterbron (zonder nulgeleider) met $underline(V)_"an" = 120 angle 0 degree "V"$, lijnimpedantie $underline(Z)_1 = (3 + 2 j) Omega$ op elke lijn en sterbelasting $underline(Z)_2 = (4 - 3 j) Omega$ per fase.
    - *a)* Bepaal de lijnstromen.
    - *b)* Bepaal de lijnspanningen en de spanning over $underline(Z)_2$.
    - *c)* Teken het fasordiagram met de fasespanningen en de spanning over $underline(Z)_2$.
  ],
  figure: "../assets/crops_oef/3f_2025_01_30_yy.png",
  fig-width: 56%,
  fig-caption: "Wiki-foto img_6199.jpeg (2025-01-30 EN, Part 3).",
)

#oef(
  "3F-4",
  "Gebalanceerde Y-belasting (150 kVA) + 1-fase last −3j Ω tussen a–b (3×200 V)",
  badges: (
    wiki-en("2025-01-13 EN", "#section1301"),
    cloud-link("Solutions AC Grids_ p.10–11", "https://cloud.studforum.net/f/920991"),
    unsure-tag("inductief/abc in Cloud"),
  ),
  [
    Op een driefasige bron *$3 times 200 "V"$* (lijnen `a, b, c`) zijn twee lasten parallel aangesloten: een gebalanceerde Y-belasting met $S = 150 "kVA"$, $"PF" = 0","906$ *(Cloud p.10 specificeert: inductief, volgorde `a–b–c` — `ONZEKER` op wiki-foto)* en een enkelfasige belasting $-3 j Omega$ tussen lijnen `a` en `b`.

    *Gevraagd:* bepaal $underline(I)_a, underline(I)_b, underline(I)_c$ en $P, Q, S, "PF"$ (geleverd of verbruikt?).
  ],
  figure: "../assets/crops_oef/3f_2025_01_13_q3.png",
  fig-width: 56%,
  fig-caption: "Rechtgezette wiki-foto img_3797.jpeg (2025-01-13 EN, Q3).",
)

#oef(
  "3F-5",
  "Ongebalanceerde Δ-belasting (3×400 V) met 2-wattmetermethode",
  badges: (
    wiki-nl("2024-08-22 NL", "#section2208"),
    cloud-link("Solutions AC Grids_ p.14", "https://cloud.studforum.net/f/920991"),
  ),
  [
    Ongebalanceerde driehoeksbelasting op *$3 times 400 "V"$*: tak `a–b` = $(2 + 3 j) Omega$, tak `a–c` = $(3 - j) Omega$, tak `b–c` = $4 Omega$.
    - Sluit $W_1$ aan op lijn `a` en $W_2$ aan op lijn `c`.
    - Bereken de uitlezingen van beide wattmeters en het totale actieve vermogen.
    - Bereken $Q$ van de belasting *(niet via de wattmeters, want onevenwichtig!)*.
    - Bereken de totale arbeidsfactor $"PF"$ van de belasting.
  ],
  figure: "../assets/crops_oef/3f_2024_08_22_delta_2wm.png",
  fig-width: 56%,
  fig-caption: "Crop uit examen_30aug.jpg (2024-08-22 NL).",
)

#oef(
  "3F-6",
  "Gebalanceerde Δ-belasting + 1-fase last tussen b–c (240 V)",
  badges: (
    wiki-nl("2024-01-20 NL", "#section2001"),
    cloud-link("Solutions AC Grids_ p.16–17", "https://cloud.studforum.net/f/920991"),
    unsure-tag("S₁/S₂ rol in Cloud"),
  ),
  [
    Op een driefasige bron van *$240 "V"$* zijn een gebalanceerde $Delta$-belasting en een 1-fase belasting $underline(Z)_1$ tussen lijnen `b` en `c` aangesloten. Wiki geeft $S_1 = 200 "kVA"$ ($"PF"_1 = 0","8$) en $S_2 = 80 "kVA"$ ($"PF"_2 = 0","9$). *(Cloud p.16 verduidelijkt: gebalanceerde $Delta$-last = $80 "kVA"$, $"PF"=0","9$ inductief; totaal bronvermogen = $200 "kVA"$, $"PF"=0","8$ inductief — `ONZEKER` op kale wiki-foto.)*

    *Gevraagd:* bepaal $underline(I)_a, underline(I)_b, underline(I)_c$ en teken de fasordiagrammen.
  ],
  figure: "../assets/crops_oef/3f_2024_01_20_delta_1f.png",
  fig-width: 56%,
  fig-caption: "Crop uit examenfoto 2024-01-20 NL (Vraag 2).",
)

#oef(
  "3F-7",
  "Ongebalanceerde resistieve Δ-belasting (3×208 V) met 2-wattmetermethode",
  badges: (
    wiki-nl("2023-01-18 NL", "#section18012023"),
    pdf-link("2023-01-18 EN p.1", "https://wiki.studforum.net/_media/pub/bac2/exam_18_01.pdf#page=1"),
    cloud-link("De Nayer PDF p.2", "https://cloud.studforum.net/f/814862"),
    cloud-link("Stan Coene p.7", "https://cloud.studforum.net/f/876305"),
    unsure-tag("volgorde 30/60/90 Ω verschilt"),
  ),
  [
    Ongebalanceerde resistieve driehoeksbelasting op *$3 times 208 "V"$* (referentie $underline(V)_(a b)$). Alle 4 bronnen gebruiken $\{30, 60, 90\} Omega$, maar wisselen de takken — *De Nayer PDF p.2*: `a–b` = $30 Omega$, `b–c` = $60 Omega$, `a–c` = $90 Omega$ *(EN-PDF: 30/90/60; NL-foto: 60/30/90 — `ONZEKER`)*.
    - *a)* Geef de lijnstromen.
    - *b)* Geef het totale actieve vermogen.
    - *c)* Teken de 2-wattmetermethode op de figuur (verplicht met $I_a$ en $I_c$).
    - *d)* Geef het vermogen dat elke meter leest.
    - *e)* Controleer het totale actieve vermogen uit *d)*.
  ],
  figure: "../assets/crops_oef/3f_2023_01_18_nl_denayer.png",
  fig-width: 56%,
  fig-caption: "Crop uit Campus De Nayer PDF p.2 (2023-01-18 NL: 30 / 60 / 90 Ω).",
)

// =============================================================================
// COMPACTE OPTIONELE SECTIE — PRE-2021 AC-OEFENINGEN
// =============================================================================
= Optionele extra oefeningen (pre-2021, excl. Trillingen & Golven)

#text(size: 8.4pt, fill: muted)[
  Oudere examenoefeningen uit *Elektromagnetisme* (buiten 2022–2026) — nuttig als extra oefening op de 2-wattmetermethode, arbeidsfactorcompensatie en AC-netwerken:
]
#v(0.3em)

#table(
  columns: (auto, 1.3fr, 2.5fr),
  inset: (x: 7pt, y: 4.5pt),
  stroke: (x: none, y: 0.4pt + soft-rule),
  fill: (_, y) => if y == 0 { kul-blue-light } else { white },
  [*ID*], [*Bron*], [*Korte beschrijving (zonder uitwerking)*],
  [*PRE-1*], [2019-09-04 herexamen NL · #cloud-link("Solutions p.19–20", "https://cloud.studforum.net/f/920991")], [Ongebalanceerde Y-belasting ($6+8 j, 3-4 j, 12+16 j Omega$, $3 times 200 "V"$), 2 wattmeters op `a` & `c`. Deel b): $Z_b$ kortgesloten.],
  [*PRE-2*], [#cloud-link("Solutions p.20 onder", "https://cloud.studforum.net/f/920991")], [Gebalanceerde $Delta$ ($3 times 230 "V"$), $|I_(A B)| = 2","5 "A"$, $"PF" = 0","72$ ind. Voeg $Q_C = 1","5 "kvar"$ toe: nieuwe $S$ en $"PF"$.],
  [*PRE-3*], [Cloud `VoorbeeldExamen2020.pdf` p.1–2 (01/02/2018)], [MCQ: ongebalanceerde $Delta$-belasting op niet-gebalanceerde $Delta$-bron met 2 wattmeters + op-amp AC-oefening.],
  [*PRE-4*], [Cloud `Examen Januari 2018.pdf` p.1–2], [Brugcircuit + op-amp AC (p.1) en twee parallelle 3-fase lasten met PF-correctie op $380 "V"$ (p.2).],
  [*PRE-5*], [Cloud `VoorbeeldExamen2016.pdf` p.2–3 (26/01/2013)], [MCQ: negatieve-volgorde $Delta$-bron ($180 angle 30 degree "V"$), gebalanceerde Y-last ($10+10 j Omega$), 2 wattmeters.],
)
