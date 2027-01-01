// =============================================================================
// Wisselstroomnetten — Oplossingen 1-fase & 3-fase examenoefeningen (Deel 2 & 3)
// Rustige, goed leesbare opmaak mét alle schema's · Python-geverifieerd
// KU Leuven Groep T, Bachelor 2 · Typst 0.14.2 compatibel
// =============================================================================

#let doc-version     = "1.0"
#let kul-blue        = rgb("#004070")
#let kul-blue-light  = rgb("#EDF4F9")
#let accent-teal     = rgb("#0F766E")
#let accent-teal-bg  = rgb("#F0FDFA")
#let accent-amber    = rgb("#B45309")
#let accent-amber-bg = rgb("#FFFBEB")
#let accent-amber-bd = rgb("#FCD34D")
#let accent-red      = rgb("#991B1B")
#let accent-red-bg   = rgb("#FEF2F2")
#let accent-red-bd   = rgb("#FCA5A5")
#let ink             = rgb("#0F172A")
#let muted           = rgb("#475569")
#let line-gray       = rgb("#CBD5E1")
#let soft-rule       = rgb("#E2E8F0")

#let wiki-base = "https://wiki.studforum.net/pub/bac2/elektromagnetisme"

#set document(
  title: "Wisselstroomnetten — Oplossingen 1-fase & 3-fase examenoefeningen (Deel 2 & 3)",
  author: "Tom Van Doorselaere",
)

#set page(
  paper: "a4",
  margin: (top: 1.6cm, bottom: 1.55cm, left: 1.7cm, right: 1.7cm),
)

#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 9.1pt, fill: ink, lang: "nl")
#set par(leading: 0.56em, spacing: 0.52em)
#set list(spacing: 0.42em, indent: 0.4em)
#set heading(numbering: none)

#show heading.where(level: 1): it => {
  v(0.9em, weak: true)
  block(
    width: 100%,
    inset: (bottom: 4pt),
    stroke: (bottom: 1.6pt + kul-blue),
    breakable: false,
    above: 0.7em,
    below: 0.55em,
  )[#text(fill: kul-blue, size: 12.2pt, weight: "bold")[#it.body]]
}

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
#let unsure-tag(label: "ONZEKER") = lbadge(label, none, bg: accent-red-bg, fg: accent-red, bd: accent-red-bd)
#let vtag(label) = box(baseline: 18%, inset: (right: 1pt, y: 1.6pt))[#text(size: 6.8pt, weight: "semibold", fill: rgb("#64748B"))[#label]]

#let sol(
  id,
  title,
  badges: (),
  unsure: false,
  assumptions: none,
  figure: none,
  fig-width: 52%,
  fig-caption: none,
  body,
) = {
  block(
    width: 100%,
    inset: (left: 10.5pt, top: 4pt, bottom: 7pt),
    stroke: (left: 2.5pt + if unsure { accent-red } else { accent-teal }),
    breakable: false,
    above: 0.75em,
    below: 0.45em,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6.5pt,
      align: (left + top, left + top),
      box(fill: if unsure { accent-red } else { kul-blue }, radius: 2pt, inset: (x: 5pt, y: 1.8pt))[
        #text(fill: white, size: 7.5pt, weight: "bold")[#id]
      ],
      [
        #text(weight: "bold", size: 9.7pt, fill: ink)[#title]
        #if unsure [#h(4pt)#unsure-tag()]
        #if badges.len() > 0 [
          #v(0.2em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #if assumptions != none [
      #v(0.32em)
      #block(
        width: 100%,
        fill: kul-blue-light,
        inset: (x: 7pt, y: 4pt),
        radius: 2pt,
      )[#text(size: 8.2pt, fill: rgb("#1E3A8A"))[*Assumpties:* #assumptions]]
    ]
    #if figure != none [
      #v(0.38em)
      #align(center)[
        #image(figure, width: fig-width)
        #if fig-caption != none [
          #v(0.14em)
          #text(size: 7.3pt, style: "italic", fill: muted)[#fig-caption]
        ]
      ]
    ]
    #v(0.34em)
    #body
  ]
  v(0.12em)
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
    Oplossingen — 1-fase & 3-fase (Deel 2 & 3)
  ]
  #v(0.8cm)
  #line(length: 100%, stroke: 0.75pt + accent-teal)
  #v(1fr)
  #grid(
    columns: (1fr, auto, 1fr),
    [
      #text(size: 8.5pt, fill: muted)[*Auteur*]\
      #text(size: 10.5pt, weight: "semibold", fill: ink)[Tom Van Doorselaere]
    ],
    align(center)[
      #text(size: 8.5pt, fill: muted)[*Versie*]\
      #text(size: 10.5pt, weight: "semibold", fill: kul-blue)[v#doc-version]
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
  #link("https://github.com/IntelCoreI6/wisselstroom_examenvragen/issues/new?template=fout.yml&title=%5BDeel%202%2F3%20Oplossing%5D%20")[Meld een issue op GitHub]

  *Opgaven:*\
  #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel2/deel2_1fase_opgave.pdf")[deel2_1fase_opgave.pdf] · #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel3/deel3_3fase_opgave.pdf")[deel3_3fase_opgave.pdf]

  *Opmerking:*\
  Work in progress — er kunnen nog fouten in staan. Download de PDF niet, want deze wordt regelmatig bijgewerkt.

  *Hoe gemaakt?*\
  Met behulp van AI zijn alle bestanden op Studforum (Nederlandse en Engelse Cloud) en de volledige wiki doorgenomen om alle examenvragen zo goed mogelijk te reconstrueren.
]

// =============================================================================
// Titelkop
// =============================================================================
#text(fill: accent-teal, size: 8.2pt, weight: "semibold", tracking: 0.9pt)[
  KU LEUVEN · GROEP T · BACHELOR 2 · WISSELSTROOMNETTEN
]
#v(0.2em)
#text(fill: kul-blue, size: 19pt, weight: "bold")[
  Oplossingen — 1-fase & 3-fase examenoefeningen
]
#v(0.12em)
#text(fill: muted, size: 10.5pt)[
  Deel 2 & Deel 3 (2022–2026) · Rustig leesbare uitwerkingen mét alle schema's
]
#v(0.4em)
#line(length: 100%, stroke: 1.7pt + kul-blue)
#v(0.4em)

#block(
  width: 100%,
  fill: accent-amber-bg,
  stroke: (left: 2.5pt + accent-amber),
  inset: (x: 9pt, y: 5.5pt),
  below: 0.5em,
)[
  #text(size: 8.3pt)[
    *Prof-methode-tips (`examenvragen wisselstroomnetten.pdf`):*
    - *1-fase:* eerst fasordiagram op schaal tekenen, *géén* knooppuntsanalyse als het niet hoeft, *maar 1× referentie kiezen*, pas op voor $V_1$ *`impv`* $underline(V)_1$ (grootte i.p.v. fasor), en gebruik $underline(S) = underline(V) dot underline(I)^*$ (complex toegevoegde!).
    - *3-fase:* niets gegeven = *rechtsdraaiend* ($A -> B -> C$), `3×400 V` = lijnspanning $V_L$, gebruik de vermogensdriehoek & magische driehoek, en bij de *2-wattmetermethode* geldt $phi != phi_Z$.
  ]
]

#text(size: 8.1pt, fill: muted)[
  Alle numerieke waarden zijn geverifieerd met `verify_oef_math.py`. Klikbare badges openen rechtstreeks de exacte wiki-sectie of het Nextcloud-bestand (paginanummer staat in de badge).
]

// =============================================================================
// DEEL 2 — 1-FASE OPLOSSINGEN
// =============================================================================
= Uitwerkingen Deel 2 · 1-fase rekenoefeningen

#let c-red(x) = text(fill: rgb("#B91C1C"))[#x]
#let c-grn(x) = text(fill: rgb("#0F766E"))[#x]

#sol(
  "1F-1",
  "Onbekende bronspanning (2022-variant & 2026-variant met gewisselde condensatoren)",
  badges: (
    vtag("20/1/2022-variant:"), wiki-nl("2022-01-20 NL", "#section20012022"),
    cloud-link("Stan Coene p.8", "https://cloud.studforum.net/f/876305"),
    vtag("2026-variant:"), wiki-nl("2026-01-21 NL", "#section2101"),
  ),
  assumptions: [Handschrift 2022 *„effectief vs. actief vermogen $V_S$”* is onduidelijk: beide ($S$ en $P$) worden gegeven. Exacte deelvragen 2026 ontbreken op de wiki.],
  figure: "../assets/generated/1f_1b_circuit_oplossingen.png",
  fig-width: 58%,
  fig-caption: "Schema 2022-variant (C₁ = 100 µF serie, C₂ = 200 µF parallel) met aangeduide stromen. In 2026 zijn C₁ en C₂ omgewisseld.",
)[
  + *Referentie kiezen:* #c-grn[$underline(V)_E = underline(V)_L = 200 angle 0 degree "V"$] ($omega = 2 pi dot 50 = 314","16 "rad/s"$).
  + *Gemeenschappelijk deel (middentak $R + L$, voor beide varianten identiek):*
    $ underline(Z)_L = 15","708 j Omega, quad #c-red[$underline(I)_(R L)$] = (200 angle 0 degree) / (15","708 j) = bold(12","732 angle (-90 degree) "A") $
    $ underline(V)_R = 10 dot #c-red[$underline(I)_(R L)$] = -127","324 j "V", quad underline(V)_(D B) = 200 - 127","324 j = bold(237","09 angle (-32","48 degree) "V") $
    $ underline(S)_(R L) = bold(1621","1 + 2546","5 j "VA") quad "(verbruikt actief vermogen " P " en reactief vermogen " Q ")" $
  a.  *2022-variant (`C₁ = 100 µF` serie, `C₂ = 200 µF` parallel):*
    - Impedanties: $underline(Z)_(C 1) = -31","831 j Omega$, $underline(Z)_(C 2) = -15","915 j Omega$.
    - Stromen: #c-red[$underline(I)_(C 2)$] $= underline(V)_(D B) / underline(Z)_(C 2) = 8","000 + 12","566 j = bold(14","90 angle 57","52 degree) "A")$ en #c-red[$underline(I)_"tot"$] $= $ #c-red[$underline(I)_(R L)$] $+$ #c-red[$underline(I)_(C 2)$] $= 8","000 - 0","166 j = bold(8","002 angle (-1","19 degree) "A")$.
    - Bronspanning: $underline(V)_(C 1) = -5","29 - 254","65 j "V"$, dus $underline(V)_S = underline(V)_(C 1) + underline(V)_(D B) = bold(428","74 angle (-62","99 degree) "V")$.
    - Bronvermogen: $underline(S)_"bron" = underline(V)_S dot #c-red[$underline(I)_"tot"^*$] = bold(1621","1 - 3023","4 j "VA")$ ($P = 1621","1 "W"$, $|S| = 3430","6 "VA"$, *balans exact OK!*).
  b. *2026-variant (`C₁ = 200 µF` serie, `C₂ = 100 µF` parallel — omgewisseld):*
    - Impedanties: $underline(Z)_(C 1) = -15","915 j Omega$, $underline(Z)_(C 2) = -31","831 j Omega$.
    - Stromen: #c-red[$underline(I)_(C 2)$] $= 4","000 + 6","283 j = bold(7","448 angle 57","52 degree) "A")$ en #c-red[$underline(I)_"tot"$] $= 4","000 - 6","449 j = bold(7","589 angle (-58","19 degree) "A")$.
    - Bronspanning: $underline(V)_(C 1) = -102","64 - 63","66 j "V"$, dus $underline(V)_S = 97","36 - 190","99 j = bold(214","37 angle (-62","99 degree) "V")$.
    - Bronvermogen: $underline(S)_"bron" = bold(1621","1 - 136","1 j "VA")$ ($P = 1621","1 "W"$, $|S| = 1626","8 "VA"$, *balans exact OK!*).
  #v(0.35em)
  #align(center)[
    #image("../assets/generated/1f_1_phasor.png", width: 88%)
    #v(0.12em)
    #text(size: 7.3pt, style: "italic", fill: muted)[Fasordiagram 1F-1 (2022-variant, op schaal): spanningen kop-aan-staart links (V), stromen rechts (A).]
  ]
]

#sol(
  "1F-2",
  "Arbeidsfactor & condensatorcompensatie (100 V, 20 Hz)",
  badges: (wiki-en("2026-01-15 EN", "#section1501"), cloud-link("AC Exam 15 Jan 2025 p.3", "https://cloud.studforum.net/f/942434")),
  assumptions: [Gekozen waarde uit wiki `q2.jpeg`: middentak $5 + 2 j Omega$ (verandert niets aan de oplossingsmethode t.o.v. $1 + 2 j Omega$). Compensatie naar $"PF" = 0","95$ *naijlend (inductief)*.],
  figure: "../assets/crops_oef/1f_2026_01_15_en_q2.png",
  fig-width: 44%,
  fig-caption: "Wiki-schema q2.jpeg (2026-01-15 EN).",
)[
  - *Totale impedantie (`5 + 2j Ω`):*
    $ underline(Z)_"tot" = (2 + 3 j) + ((5 + 2 j)(3 - j)) / ((5 + 2 j) + (3 - j)) = 4","108 + 2","862 j = 5","006 angle 34","86 degree Omega $
  - *a)* $underline(I) = 19","98 angle (-34","86 degree) "A"$; $underline(S) = 1639","0 + 1141","8 j "VA"$; *$"PF" = bold(0","8205)$ (inductief)*.
  - *b)* $Q' = P tan(arccos(0","95)) = 538","7 "var" arrow.r.double |Q_C| = 1141","8 - 538","7 = 603","1 "var"$:
    $ C = abs(Q_C) / (V_s^2 dot 2 pi f) = (603","1) / (100^2 dot 40 pi) = bold(479","9 mu"F") $
  - *c) Vermogensdriehoek:* zelfde horizontale zijde $P$; verticale zijde verkort van $Q$ naar $Q'$ (hoek daalt van $34","9 degree$ naar $18","2 degree$); vector $Q_C$ wijst recht naar beneden.
]

#sol(
  "1F-3",
  [Onbekende bronspanning met $V_(R 1) = 20$ V (referentie)],
  badges: (wiki-en("2025-01-30 EN", "#section3001"), cloud-link("Solutions p.21", "https://cloud.studforum.net/f/920991")),
  assumptions: [Waarden uit Cloud-PDF p.21 ($R_1 = 4 Omega$, $X_(L 1) = 4 j Omega$, $R_2 = 5 Omega$, $X_(L 2) = 2 j Omega$, $Z_C = 2 - 3 j Omega$; $underline(V)_(R 1) = 20 angle 0 degree "V"$). Variant zonder extra $2 Omega$ staat apart.],
  figure: "../assets/crops_oef/1f_2025_01_30_en_sol_circuit.png",
  fig-width: 44%,
  fig-caption: "Schema uit Cloud Solutions AC Grids_ p.21 (Exam 30/01/2025).",
)[
  - *Stroom & serietak:* $underline(I) = 20 / 4 = bold(5","00 angle 0 degree "A")$ en $underline(V)_(L 1) = 5 dot 4 j = 20 j "V"$.
  - *Paralleltak (D–B):* $underline(Z)_"par" = (5 + 2 j) parallel (2 - 3 j) = 2","460 - 1","220 j Omega$, dus $underline(V)_(D B) = 5 dot underline(Z)_"par" = 12","30 - 6","10 j "V"$.
  - *Takstromen:* $underline(I)_1 = 1","70 - 1","90 j "A"$ en $underline(I)_2 = 3","30 + 1","90 j "A"$ *(som $= 5","00 "A"$ exact!)*.
  - *Bronspanning:*
    $ underline(V)_S = 20 + 20 j + (12","30 - 6","10 j) = 32","30 + 13","90 j = bold(35","16 angle 23","28 degree) "V") $
  - *a) Vermogens:* $underline(S)_"bron" = bold(161","5 + 69","5 j "VA")$ ($P = 161","5 "W"$, $Q = 69","5 "var"$, *balans OK!*).
  - *b) Arbeidsfactor:* *$"PF" = cos(23","28 degree) = bold(0","9186)$ (inductief)*.
  - *Variant zonder extra $2 Omega$ in $C$-tak:* $underline(V)_S = 29","43 angle 13","22 degree "V"$, $underline(S) = 143","3 + 33","7 j "VA"$, $"PF" = 0","9735$.
]

#sol(
  "1F-4",
  [Onbekende $R$ en $L$ uit 3 stromen (100 Hz, $I$ ijlt na op $I_C$)],
  badges: (wiki-en("2025-01-13 EN", "#section1301"),),
  assumptions: [Gebruikt `img_3797.jpeg`: $I = 25","3 "A"$, $I_C = 40 "A"$, $I_L = 17","9 "A"$ (bevestigd via Discord: geeft exact $R = 3 Omega$ en $X_L = 6 j Omega$). Referentie: $underline(V)_(D A) = 120 angle 0 degree "V"$, zodat $underline(I)_C = 40 angle 90 degree "A"$.],
  figure: "../assets/crops_oef/1f_2025_01_13_en.png",
  fig-width: 50%,
  fig-caption: "Rechtgezette wiki-foto img_3797.jpeg (2025-01-13 EN).",
)[
  - *Cosinusregel* (hoek $alpha$ tussen $underline(I)$ en $underline(I)_C$):
    $ cos alpha = (25","3^2 + 40^2 - 17","9^2) / (2 dot 25","3 dot 40) = 0","9485 arrow.r.double alpha = 18","48 degree $
  - Omdat $I$ *na-ijlt* op $I_C$:
    $ underline(I) = 25","3 angle (90 degree - 18","48 degree) = 25","3 angle 71","52 degree = 8","018 + 23","996 j "A" $
  - *RL-tak:* $underline(I)_L = underline(I) - underline(I)_C = 8","018 - 16","004 j = 17","90 angle (-63","39 degree) "A"$.
    $ underline(Z)_(R L) = (120 angle 0 degree) / underline(I)_L = 3","003 + 5","994 j Omega arrow.r.double bold(R = 3","00 Omega), quad bold(L = (5","994) / (2 pi dot 100) = 9","54 "mH") $
  - *Bronspanning:* $underline(V)_(B A) = 5 dot underline(I) + 120 = bold(200","1 angle 36","85 degree) "V")$ *(dus $underline(V)_(A B) = 200","1 angle (-143","15 degree) "V"$ )*.
  - *Vermogens (bron levert):* $underline(S)_"bron" = bold(4162","6 - 2879","5 j "VA")$ ($|S| = 5061","5 "VA"$, *balans exact OK!*).
]

#sol(
  "1F-5",
  "Gegeven bron 230 V / 50 Hz met 15 Ω en (10 Ω + 110 mH) ‖ 100 µF",
  badges: (wiki-nl("2024-08-22 NL", "#section2208"), cloud-link("Solutions p.15", "https://cloud.studforum.net/f/920991")),
  assumptions: [Referentie: $underline(V)_S = 230 angle 0 degree "V"$ ($omega = 314","16 "rad/s"$).],
  figure: "../assets/crops_oef/1f_2024_08_22_nl.png",
  fig-width: 48%,
  fig-caption: "Crop uit examen_30aug.jpg (2024-08-22 NL).",
)[
  - *Impedanties:*
    $ underline(Z)_(R L) = 10 + 34","558 j Omega, quad underline(Z)_C = -31","831 j Omega $
    $ underline(Z)_(D B) = 94","310 - 57","545 j Omega, quad underline(Z)_"tot" = 109","31 - 57","55 j Omega $
  - *Totale stroom & knoopspanning DB:*
    $ underline(I)_"tot" = 230 / underline(Z)_"tot" = 1","648 + 0","867 j = bold(1","862 angle 27","76 degree) "A") $
    $ underline(V)_(D B) = underline(I)_"tot" dot underline(Z)_(D B) = 205","29 - 13","01 j = bold(205","70 angle (-3","63 degree) "V") $
  - *Takstromen:* $underline(I)_(R L) = 5","718 angle (-77","49 degree) "A"$ en $underline(I)_C = 6","462 angle 86","37 degree "A"$.
  - *Vermogens:* $underline(S)_(D B) = bold(326","9 - 199","5 j "VA")$ ($|S| = 383","0 "VA"$) en $underline(S)_"bron" = bold(378","9 - 199","5 j "VA")$ ($|S| = 428","2 "VA"$, *balans OK!*).
]

#sol(
  "1F-6",
  [Onbekende $Z$ en $V_S$ uit 2 ampèremeters en 1 voltmeter (50 Hz)],
  badges: (wiki-nl("2024-01-20 NL", "#section2001"), cloud-link("Examenvraag 1 p.1–2", "https://cloud.studforum.net/f/890817")),
  assumptions: [Passieve belasting ($"Re"(Z) >= 0$). Referentie: $underline(I)_(R C) = 10 angle 0 degree "A"$ (uit $30 "V" / 3 Omega = 10 "A"$).],
  figure: "../assets/crops_oef/1f_2024_01_20_nl.png",
  fig-width: 50%,
  fig-caption: "Crop uit examenfoto 2024-01-20 NL (Vraag 1).",
)[
  - *Rechtertak:* $underline(Z)_C = -31","831 j Omega$, dus $underline(V)_(D B) = 10 dot (3 - 31","831 j) = 30 - 318","31 j = bold(319","72 angle (-84","62 degree) "V")$.
  - *Cosinusregel* voor $underline(I)_"tot" = underline(I)_(R C) + underline(I)_Z$ ($12$, $10$ en $5 "A"$):
    $ cos gamma = (12^2 + 10^2 - 5^2) / 240 = 0","9125 arrow.r.double gamma = 24","15 degree $
  - *Tekenkeuze:* $+24","15 degree$ geeft $"Re"(Z) = -61","4 Omega$ (*passief onmogelijk!*). Enkel *$-24","15 degree$* voldoet:
    - $underline(I)_"tot" = 12 angle (-24","15 degree) "A"$ en $underline(I)_Z = 5","00 angle (-79","05 degree) "A"$.
    - *$bold(underline(Z) = underline(V)_(D B) / underline(I)_Z = 63","64 - 6","21 j Omega)$* (licht capacitief, $"Re" > 0$!).
    - *$bold(underline(V)_S = underline(I)_"tot" dot (2 + 3 j) + underline(V)_(D B) = 302","70 angle (-77","28 degree) "V")$*; $underline(S)_"bron" = bold(2179","1 - 2906","2 j "VA")$ ($|S| = 3632","4 "VA"$).
]

#sol(
  "1F-7",
  "Netwerk met spanningsbron (8∠30° V) én stroombron (1∠90° A)",
  badges: (wiki-nl("2023-01-18 NL", "#section18012023"), pdf-link("2023-01-18 EN p.1", "https://wiki.studforum.net/_media/pub/bac2/exam_18_01.pdf#page=1"), cloud-link("De Nayer p.2", "https://cloud.studforum.net/f/814862")),
  assumptions: [Beide PDF's (NL & EN) geven *$-j Omega$* op verticale tak (NL-foto noteerde $-2 j Omega$). Opgelost met referentie $V_N = 0 "V"$ (bovenste tak $-2 j + 4 j = +2 j Omega$).],
  figure: "../assets/crops_oef/1f_2023_01_18_nl.png",
  fig-width: 46%,
  fig-caption: "Crop uit Campus De Nayer PDF p.2 (2023-01-18 NL).",
)[
  - *Knoopvergelijkingen ($V_D = 8 angle 30 degree = 6","928 + 4","000 j "V"$):*
    - Knoop $A$: $(V_A - V_D)/2 + V_A/(-j) + (V_A - V_B)/(2 j) = 0$.
    - Knoop $B$: $(V_B - V_A)/(2 j) + (V_B - V_D)/(2 j) = 1 angle 90 degree$.
  - *Oplossing stelsel:*
    $ underline(V)_A = 3","456 - 3","648 j = 5","025 angle (-46","55 degree) "V", quad underline(V)_B = 4","192 + 0","176 j = 4","196 angle 2","40 degree "V" $
  - *Gevraagde stroom $underline(I)$ (omlaag door $-j Omega$):*
    $ bold(underline(I) = underline(V)_A / (-j) = 3","648 + 3","456 j = 5","025 angle 43","45 degree "A") $
  - *Controle (overige stromen):* $underline(I)_3 = 4","20 angle 65","58 degree "A"$, $underline(I)_4 = 1","95 angle 169","10 degree "A"$, $underline(I)_5 = 2","35 angle (-35","58 degree) "A"$ *(KCL-fout $< 5 times 10^(-16)$!)*.
]

#pagebreak()

// =============================================================================
// DEEL 3 — 3-FASE OPLOSSINGEN
// =============================================================================
= Uitwerkingen Deel 3 · 3-fase rekenoefeningen

#sol(
  "3F-1",
  "Gebalanceerde Δ-belasting (3×173 V, 30 + 10j Ω) met knopen A en B",
  badges: (wiki-en("2026-01-15 EN", "#section1501"), cloud-link("AC Exam 15 Jan 2025 p.1", "https://cloud.studforum.net/f/942434"), wiki-nl("2022-01-20 NL", "#section20012022")),
  assumptions: [Rechtsdraaiend ($1 -> 2 -> 3$), $underline(V)_12 = 173 angle 0 degree "V"$ als referentie, $underline(Z)_Delta = 30 + 10 j Omega$ (50 Hz, $L = 31","83 "mH"$ — bevestigd via Discord).],
  figure: "../assets/crops_oef/3f_2026_01_15_q3.png",
  fig-width: 44%,
  fig-caption: "Wiki-schema q3.jpeg (2026-01-15 EN; zelfde opgave als 2022-01-20 NL).",
)[
  - *Fasestromen:*
    $ underline(I)_12 = (173 angle 0 degree) / (30 + 10 j) = 5","190 - 1","730 j = bold(5","471 angle (-18","43 degree) "A") $
    ($underline(I)_23$ op $-138","43 degree$, $underline(I)_31$ op $+101","57 degree$).
  - *Lijnstromen ($I_L = sqrt(3) I_f$):*
    $ underline(I)_1 = underline(I)_12 - underline(I)_31 = 6","287 - 7","090 j = bold(9","476 angle (-48","43 degree) "A") $
    ($underline(I)_2$ op $-168","43 degree$, $underline(I)_3$ op $+71","57 degree$).
  - *Vermogens:* $underline(S)_"tot" = 3 underline(V)_12 underline(I)_12^* = bold(2693","6 + 897","9 j "VA")$ ($|S| = 2839","3 "VA"$, $P = 2693","6 "W"$, $Q = 897","9 "var"$, $"PF" = 0","9487$ ind.).
  - *Knoopspanning $underline(V)_(A B)$* (met $underline(V)_1 = 99","88 angle (-30 degree) "V"$, $underline(V)_2 = 99","88 angle (-150 degree) "V"$):
    $ underline(V)_A = underline(V)_1 - 30 underline(I)_12 = -69","20 + 1","96 j "V", quad underline(V)_B = underline(V)_2 - 30 underline(I)_23 = 36","30 + 58","95 j "V" $
    $ bold(underline(V)_(A B) = underline(V)_A - underline(V)_B = -105","50 - 56","99 j = 119","91 angle (-151","62 degree) "V") $
]

#sol(
  "3F-2",
  "Ongebalanceerde Δ-belasting (3×173 V, Stan Coene p.9)",
  badges: (cloud-link("Stan Coene p.9", "https://cloud.studforum.net/f/876305"),),
  unsure: true,
  assumptions: [Geen letterlijke vraagtekst op p.9. Uitgewerkt met standaard *rechtsdraaiende* volgorde ($underline(V)_(D E) = 173 angle 0 degree$, $underline(V)_(E F) = 173 angle (-120 degree)$, $underline(V)_(F D) = 173 angle 120 degree "V"$).],
  figure: "../assets/crops_oef/3f_2022_01_20_stan_p9_clean.jpg",
  fig-width: 54%,
  fig-caption: "Opgeschoond schema uit Stan Coene p.9.",
)[
  - *Fasestromen:*
    - $underline(I)_(D E) = 173 angle 0 degree / (30 + 10 j) = bold(5","471 angle (-18","43 degree) "A")$
    - $underline(I)_(E F) = 173 angle (-120 degree) / (20 + 15 j) = bold(6","920 angle (-156","87 degree) "A")$
    - $underline(I)_(F D) = 173 angle 120 degree / (40 + 20 j) = bold(3","868 angle 93","43 degree) "A")$
  - *Lijnstromen (KCL op hoeken):*
    - $underline(I)_D = underline(I)_(D E) - underline(I)_(F D) = bold(7","788 angle (-45","88 degree) "A")$
    - $underline(I)_E = underline(I)_(E F) - underline(I)_(D E) = bold(11","596 angle (-175","11 degree) "A")$
    - $underline(I)_F = underline(I)_(F D) - underline(I)_(E F) = bold(8","994 angle 47","02 degree) "A")$
  - *Totaal vermogen:*
    $ underline(S)_"tot" = underline(V)_(D E)underline(I)_(D E)^* + underline(V)_(E F)underline(I)_(E F)^* + underline(V)_(F D)underline(I)_(F D)^* = bold(2454","2 + 1316","9 j "VA") quad (|S| = 2785","2 "VA") $
]

#sol(
  "3F-3",
  [Gebalanceerde Y–Y met lijnimpedantie $Z_1 = 3 + 2 j$, last $Z_2 = 4 - 3 j$],
  badges: (wiki-en("2025-01-30 EN", "#section3001"),),
  assumptions: [Rechtsdraaiend ($a -> b -> c$), $underline(V)_"an" = 120 angle 0 degree "V"$. Evenwichtig, dus nulstroom $= 0$.],
  figure: "../assets/crops_oef/3f_2025_01_30_yy.png",
  fig-width: 52%,
  fig-caption: "Wiki-foto img_6199.jpeg (2025-01-30 EN, Part 3).",
)[
  - *a) Lijnstromen:*
    $ underline(Z)_"tot" = (3 + 2 j) + (4 - 3 j) = 7 - j = 7","071 angle (-8","13 degree) Omega $
    $ underline(I)_a = (120 angle 0 degree) / (7 - j) = bold(16","971 angle 8","13 degree "A") quad (underline(I)_b " op " -111","87 degree, quad underline(I)_c " op " +128","13 degree) $
  - *b) Spanningen:*
    - Lijnspanning *bron*: $underline(V)_(a b) = underline(V)_"an" sqrt(3) angle 30 degree = bold(207","85 angle 30","00 degree "V")$.
    - Fasespanning over $underline(Z)_2$: $underline(V)_(Z 2, a) = underline(I)_a (4 - 3 j) = 74","40 - 40","80 j = bold(84","85 angle (-28","74 degree) "V")$.
    - Lijnspanning over *belasting*: $V_(L L,"last") = sqrt(3) dot 84","85 = bold(146","97 "V")$.
]

#sol(
  "3F-4",
  "Gebalanceerde Y (150 kVA, PF = 0,906) + 1-fase −3j Ω op a–b",
  badges: (wiki-en("2025-01-13 EN", "#section1301"), cloud-link("Solutions p.10–11", "https://cloud.studforum.net/f/920991")),
  assumptions: [Conform Cloud p.10 & Discord: `PF = 0,906` *inductief*, volgorde `a–b–c`, referentie $underline(V)_(a b) = 200 angle 0 degree "V"$ (zodat $underline(V)_"an" = 115","47 angle (-30 degree) "V"$).],
  figure: "../assets/crops_oef/3f_2025_01_13_q3.png",
  fig-width: 48%,
  fig-caption: "Rechtgezette wiki-foto img_3797.jpeg (2025-01-13 EN, Q3).",
)[
  - *Gebalanceerde Y-stroom:* $I_Y = (150 dot 10^3) / (sqrt(3) dot 200) = 433","01 "A"$, $phi_Y = arccos(0","906) = 25","04 degree$:
    $ underline(I)_(a, Y) = 433","01 angle (-55","04 degree) "A" quad (underline(I)_(b, Y) " op " -175","04 degree, quad underline(I)_(c, Y) " op " +64","96 degree) $
  - *1-fase tak (`a–b`):* $underline(I)_(a b, C) = (200 angle 0 degree) / (-3 j) = bold(66","67 angle 90 degree "A")$.
  - *Totale lijnstromen:*
    - $underline(I)_a = underline(I)_(a, Y) + underline(I)_(a b, C) = bold(380","30 angle (-49","28 degree) "A")$
    - $underline(I)_b = underline(I)_(b, Y) - underline(I)_(a b, C) = bold(443","77 angle (-166","43 degree) "A")$
    - $underline(I)_c = underline(I)_(c, Y) = bold(433","01 angle 64","96 degree "A")$
  - *Vermogens (bron levert):* $underline(S)_Y = 135","90 + 63","49 j "kVA"$ en $underline(S)_C = -13","33 j "kVA"$.
    Totaal: *$underline(S)_"tot" = bold(135","90 + 50","16 j "kVA")$* ($|S| = 144","86 "kVA"$, *$"PF" = 0","9381$ ind.*).
]

#sol(
  "3F-5",
  "Ongebalanceerde Δ (3×400 V) met 2 wattmeters op a en c",
  badges: (wiki-nl("2024-08-22 NL", "#section2208"), cloud-link("Solutions p.14", "https://cloud.studforum.net/f/920991")),
  assumptions: [Rechtsdraaiend ($a -> b -> c$), $underline(V)_(a b) = 400 angle 0 degree "V"$ ($underline(V)_(b c)$ op $-120 degree$, $underline(V)_(c a)$ op $+120 degree$).],
  figure: "../assets/crops_oef/3f_2024_08_22_delta_2wm.png",
  fig-width: 48%,
  fig-caption: "Crop uit examen_30aug.jpg (2024-08-22 NL).",
)[
  - *Fasestromen:*
    $ underline(I)_(a b) = 110","94 angle (-56","31 degree) "A", quad underline(I)_(b c) = 100","0 angle (-120 degree) "A", quad underline(I)_(c a) = 126","49 angle 138","43 degree "A" $
  - *Lijnstromen:*
    $ underline(I)_a = 235","48 angle (-48","45 degree) "A", quad underline(I)_b = 111","68 angle 177","07 degree "A", quad underline(I)_c = 176","27 angle 104","67 degree "A" $
  - *Wattmeters:*
    - $P_1 = "Re"(underline(V)_(a b) underline(I)_a^*) = bold(62","47 "kW")$ en $P_2 = "Re"(underline(V)_(c b) underline(I)_c^*) = bold(50","14 "kW")$.
    - *Controle:* $P_1 + P_2 = bold(112","62 "kW") = P_"tot"$ exact!
  - *Echt $Q$ & arbeidsfactor:* $underline(S)_"tot" = bold(112","62 + 20","92 j "kVA")$ ($|S| = 114","54 "kVA"$, *$"PF" = 0","9832$ ind.*).
    *(Let op: de foute 2-WM-formule zou $sqrt(3)(P_2 - P_1) = -21","35 "kvar"$ geven — zelfs het verkeerde teken!)*
]

#sol(
  "3F-6",
  "Gebalanceerde Δ (80 kVA, PF = 0,9) + 1-fase last op b–c (240 V)",
  badges: (wiki-nl("2024-01-20 NL", "#section2001"), cloud-link("Solutions p.16–17", "https://cloud.studforum.net/f/920991")),
  assumptions: [Conform Cloud p.16: totale bron = $200 "kVA"$ ($"PF" = 0","8$ ind.), gebalanceerde $Delta$-last = $80 "kVA"$ ($"PF" = 0","9$ ind.), rechtsdraaiend ($underline(V)_(a b) = 240 angle 0 degree "V"$).],
  figure: "../assets/crops_oef/3f_2024_01_20_delta_1f.png",
  fig-width: 48%,
  fig-caption: "Crop uit examenfoto 2024-01-20 NL (Vraag 2).",
)[
  - *1-fase last op `b–c`:*
    $ underline(S)_(1 f) = underline(S)_"tot" - underline(S)_Delta = (160 + 120 j) - (72 + 34","87 j) = bold(88","00 + 85","13 j "kVA") $
  - *1-fase stroom:*
    $ underline(I)_(b c, 1 f) = (underline(S)_(1 f) / underline(V)_(b c))^* = bold(510","16 angle (-164","05 degree) "A") $
  - *Totale lijnstromen* (som van $Delta$-last + 1-fase last):
    - $underline(I)_a = bold(192","45 angle (-55","84 degree) "A")$
    - $underline(I)_b = bold(699","65 angle (-167","27 degree) "A")$
    - $underline(I)_c = bold(654","34 angle 28","62 degree "A")$
    - *(KCL-controle: $|underline(I)_a + underline(I)_b + underline(I)_c| = 0","00 "A"$!)*
]

#sol(
  "3F-7",
  "Ongebalanceerde resistieve Δ (3×208 V: 30 / 60 / 90 Ω) + 2 wattmeters",
  badges: (wiki-nl("2023-01-18 NL", "#section18012023"), pdf-link("2023-01-18 EN p.1", "https://wiki.studforum.net/_media/pub/bac2/exam_18_01.pdf#page=1"), cloud-link("De Nayer p.2", "https://cloud.studforum.net/f/814862")),
  assumptions: [De Nayer-PDF p.2 variant: `a–b` = $30 Omega$, `b–c` = $60 Omega$, `a–c` = $90 Omega$ (EN-PDF: 30/90/60; NL-foto: 60/30/90). Rechtsdraaiend, $underline(V)_(a b) = 208 angle 0 degree "V"$.],
  figure: "../assets/crops_oef/3f_2023_01_18_nl_denayer.png",
  fig-width: 58%,
  fig-caption: "Crop uit Campus De Nayer PDF p.2 (2023-01-18 NL: 30 / 60 / 90 Ω).",
)[
  - *a) Lijnstromen:*
    $ underline(I)_a = bold(8","333 angle (-13","90 degree) "A"), quad underline(I)_b = bold(9","172 angle (-160","89 degree) "A"), quad underline(I)_c = bold(5","037 angle 83","41 degree) "A") $
  - *b) Actief vermogen via takken:*
    $ P_(a b) = 208^2 / 30 = 1442","1 "W", quad P_(b c) = 208^2 / 60 = 721","1 "W", quad P_(c a) = 208^2 / 90 = 480","7 "W" arrow.r.double bold(P_"tot" = 2643","9 "W") $
  - *c) Aansluiting 2-wattmetermethode:* stroomspoel van $W_1$ in serie met lijn `a` (meet $underline(I)_a$), spanningsspoel tussen `a` en `b` ($underline(V)_(a b)$). Stroomspoel van $W_2$ in serie met lijn `c` (meet $underline(I)_c$), spanningsspoel tussen `c` en `b` ($underline(V)_(c b)$). Lijn `b` is dus de gemeenschappelijke referentielijn.
  - *d) Wattmeters (stroomspoelen op `a` en `c`, spanning naar `b`):*
    $ P_1 = "Re"(underline(V)_(a b) underline(I)_a^*) = bold(1682","5 "W"), quad P_2 = "Re"(underline(V)_(c b) underline(I)_c^*) = bold(961","4 "W") $
  - *e) Controle:* $P_1 + P_2 = 1682","5 + 961","4 = bold(2643","9 "W")$ *(fout $= 4","55 times 10^(-13)$!)*.
]
