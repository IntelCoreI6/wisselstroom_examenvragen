// =============================================================================
// Wisselstroomnetten — Alle mogelijke kleine examenvragen (Deel 1)
// KU Leuven Groep T, Bachelor 2 — Volledige bundel 2015–2026
// Typst 0.14.2 compatibel
// =============================================================================

#let kul-blue       = rgb("#004070")
#let kul-blue-light = rgb("#E6EFF6")
#let accent-teal    = rgb("#0F766E")
#let accent-teal-bg = rgb("#F0FDFA")
#let accent-amber   = rgb("#B45309")
#let accent-amber-bg = rgb("#FFFBEB")
#let accent-amber-bd = rgb("#FCD34D")
#let accent-red     = rgb("#991B1B")
#let accent-red-bg  = rgb("#FEF2F2")
#let accent-red-bd  = rgb("#FCA5A5")
#let card-bg        = rgb("#F8FAFC")
#let card-border    = rgb("#CBD5E1")
#let hint-bg        = rgb("#EFF6FF")
#let hint-border    = rgb("#93C5FD")
#let ink            = rgb("#0F172A")
#let muted          = rgb("#475569")
#let rule-gray      = rgb("#E2E8F0")

// =============================================================================
// Pagina-instellingen & typografie
// =============================================================================
#set document(
  title: "Wisselstroomnetten — Alle mogelijke kleine examenvragen (Deel 1)",
  author: "Samengesteld uit Studforum Wiki, Studforum Cloud, Toledo & prof-notities",
)

#set page(
  paper: "a4",
  margin: (top: 2.0cm, bottom: 1.9cm, left: 1.65cm, right: 1.65cm),
  header: context {
    let pg = counter(page).get().first()
    if pg > 1 [
      #set text(size: 8pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [#strong[Wisselstroomnetten] #h(0.4em) · #h(0.4em) Kleine examenvragen (Deel 1)],
        [KU Leuven Groep T · Bac 2],
      )
      #v(-0.45em)
      #line(length: 100%, stroke: 0.5pt + card-border)
    ]
  },
  footer: context {
    let pg = counter(page).get().first()
    if pg > 1 [
      #line(length: 100%, stroke: 0.5pt + card-border)
      #v(-0.35em)
      #set text(size: 8pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [Bronnen: Studforum Wiki, Studforum Cloud, Toledo & lesnotities (2015–2026)],
        [Pagina #counter(page).display("1 / 1", both: true)],
      )
    ]
  },
)

#set text(
  font: "Segoe UI",
  size: 9.2pt,
  fill: ink,
  lang: "nl",
)
#set par(leading: 0.55em, spacing: 0.65em, justify: false)
#set heading(numbering: none)

// Kopteksten
#show heading.where(level: 1): it => {
  v(0.8em, weak: true)
  block(
    width: 100%,
    fill: kul-blue,
    inset: (x: 10pt, y: 7pt),
    radius: 3pt,
    breakable: false,
    above: 0.6em,
    below: 0.6em,
  )[
    #set text(fill: white, size: 12.5pt, weight: "bold")
    #it.body
  ]
}

#show heading.where(level: 2): it => {
  v(0.85em, weak: true)
  block(
    width: 100%,
    inset: (bottom: 3pt),
    stroke: (bottom: 1.5pt + accent-teal),
    breakable: false,
    above: 0.7em,
    below: 0.5em,
  )[
    #set text(fill: kul-blue, size: 11pt, weight: "bold")
    #it.body
  ]
}

#show heading.where(level: 3): it => {
  v(0.5em, weak: true)
  text(fill: accent-teal, size: 9.5pt, weight: "bold")[#it.body]
  v(0.2em)
}

// Stijl voor inhoudsopgave
#show outline.entry.where(level: 1): it => {
  v(0.4em, weak: true)
  strong[#text(fill: kul-blue)[#it]]
}

// =============================================================================
// Herbruikbare componenten
// =============================================================================
#let badge(label, bg: kul-blue-light, fg: kul-blue, bd: none) = {
  box(
    fill: bg,
    stroke: if bd == none { 0.4pt + fg.lighten(60%) } else { 0.4pt + bd },
    radius: 2.5pt,
    inset: (x: 4.5pt, y: 1.8pt),
    baseline: 18%,
  )[#text(size: 6.9pt, weight: "semibold", fill: fg)[#label]]
}

#let src-badge(label) = badge(label, bg: kul-blue-light, fg: kul-blue)
#let en-badge(label)  = badge(label, bg: accent-teal-bg, fg: accent-teal)
#let cloud-badge(label) = badge(label, bg: rgb("#F1F5F9"), fg: rgb("#334155"), bd: card-border)
#let prof-badge(label) = badge(label, bg: accent-amber-bg, fg: accent-amber, bd: accent-amber-bd)
#let old-badge(label)  = badge(label, bg: accent-red-bg, fg: accent-red, bd: accent-red-bd)

#let tbd(note) = {
  box(
    fill: accent-amber-bg,
    stroke: 0.6pt + accent-amber-bd,
    radius: 2pt,
    inset: (x: 3.5pt, y: 1pt),
    baseline: 15%,
  )[#text(size: 7.6pt, weight: "semibold", fill: accent-amber)[nog te bevestigen: #note]]
}

#let qcard(
  id,
  title,
  badges: (),
  body,
  hint: none,
  figure: none,
  fig-width: 78%,
  fig-caption: none,
) = {
  block(
    width: 100%,
    fill: card-bg,
    stroke: (left: 2.8pt + kul-blue, rest: 0.5pt + card-border),
    radius: (right: 3pt, left: 0pt),
    inset: (x: 9pt, y: 7pt),
    above: 0.55em,
    below: 0.55em,
    breakable: false,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: (left + top, left + top),
      box(
        fill: kul-blue,
        radius: 2pt,
        inset: (x: 4.5pt, y: 1.8pt),
      )[#text(fill: white, size: 7.5pt, weight: "bold")[#id]],
      [
        #text(weight: "bold", size: 9.2pt, fill: ink)[#title]
        #if badges.len() > 0 [
          #h(0.35em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #v(0.28em)
    #body
    #if figure != none [
      #v(0.35em)
      #align(center)[
        #box(
          stroke: 0.5pt + card-border,
          fill: white,
          radius: 2pt,
          inset: 4pt,
        )[
          #image(figure, width: fig-width)
        ]
        #if fig-caption != none [
          #v(0.15em)
          #text(size: 7.6pt, style: "italic", fill: muted)[#fig-caption]
        ]
      ]
    ]
    #if hint != none [
      #v(0.32em)
      #block(
        width: 100%,
        fill: hint-bg,
        stroke: (left: 2pt + hint-border),
        inset: (x: 7pt, y: 4.5pt),
        radius: (right: 2pt),
      )[
        #text(size: 8.1pt, fill: rgb("#1E3A8A"))[#hint]
      ]
    ]
  ]
}

#let callout(title, body, bg: hint-bg, bd: kul-blue, fg: kul-blue) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3pt + bd, rest: 0.4pt + bd.lighten(55%)),
    radius: (right: 3pt),
    inset: (x: 9pt, y: 7pt),
    above: 0.5em,
    below: 0.5em,
    breakable: true,
  )[
    #text(weight: "bold", size: 8.8pt, fill: fg)[#title]
    #v(0.2em)
    #text(size: 8.5pt)[#body]
  ]
}

#let old-qcard(id, title, badges: (), body, figure: none, fig-width: 65%, fig-caption: none) = {
  block(
    width: 100%,
    fill: rgb("#FFFBFB"),
    stroke: (left: 2.5pt + accent-red.lighten(25%), rest: 0.5pt + rgb("#E5E7EB")),
    radius: (right: 3pt),
    inset: (x: 9pt, y: 6.5pt),
    above: 0.45em,
    below: 0.45em,
    breakable: false,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: (left + top, left + top),
      box(
        fill: accent-red.lighten(10%),
        radius: 2pt,
        inset: (x: 4.5pt, y: 1.5pt),
      )[#text(fill: white, size: 7.3pt, weight: "bold")[#id]],
      [
        #text(weight: "bold", size: 9pt, fill: ink)[#title]
        #if badges.len() > 0 [
          #h(0.35em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #v(0.25em)
    #body
    #if figure != none [
      #v(0.3em)
      #align(center)[
        #box(stroke: 0.4pt + card-border, fill: white, inset: 3pt)[
          #image(figure, width: fig-width)
        ]
        #if fig-caption != none [
          #v(0.1em)
          #text(size: 7.5pt, style: "italic", fill: muted)[#fig-caption]
        ]
      ]
    ]
  ]
}

// =============================================================================
// 1. VOORBLAD / OVERZICHTSPAGINA
// =============================================================================
#page(margin: (top: 0cm, bottom: 1.8cm, left: 0cm, right: 0cm))[
  #block(width: 100%, fill: kul-blue, inset: (x: 1.8cm, top: 1.65cm, bottom: 1.25cm))[
    #text(fill: rgb("#BFDBFE"), size: 9pt, weight: "semibold", tracking: 1.1pt)[
      KU LEUVEN · FACULTEIT INDUSTRIËLE INGENIEURSWETENSCHAPPEN · GROEP T · BACHELOR 2
    ]
    #v(0.55em)
    #text(fill: white, size: 23pt, weight: "bold")[
      Wisselstroomnetten
    ]
    #v(0.1em)
    #text(fill: rgb("#E0F2FE"), size: 14.5pt, weight: "medium")[
      Alle mogelijke kleine examenvragen (Deel 1)
    ]
    #v(0.65em)
    #line(length: 4.5cm, stroke: 2pt + rgb("#38BDF8"))
    #v(0.55em)
    #text(fill: rgb("#DBEAFE"), size: 9.2pt)[
      Volledige, gededupliceerde bundeling van alle korte open theorie- en inzichtsvragen
      uit 2015–2026 (met focus op het huidige curriculum vanaf 2021–2022), inclusief
      originele vraagstellingen, schema's, veiligheidscurves en lesnotities van de professor.
    ]
  ]

  #pad(x: 1.8cm, top: 0.9cm)[
    #grid(
      columns: (1fr, 1fr, 1fr, 1fr),
      gutter: 8pt,
      ..((
        ("33", "Unieke vragen\nhuidig curriculum"),
        ("9", "Thema's uit\noud curriculum"),
        ("31 / 31", "Wiki-media\ngedownload"),
        ("124 / 346", "Cloud-mappen /\nbestanden gecheckt"),
      ).map(((num, desc)) => block(
        width: 100%,
        fill: card-bg,
        stroke: (top: 2.5pt + accent-teal, rest: 0.5pt + card-border),
        radius: 2.5pt,
        inset: (x: 7pt, y: 7pt),
      )[
        #align(center)[
          #text(size: 15pt, weight: "bold", fill: kul-blue)[#num]
          #v(0.05em)
          #text(size: 7.4pt, fill: muted)[#desc]
        ]
      ]))
    )

    #v(0.8em)
    #text(size: 10.5pt, weight: "bold", fill: kul-blue)[Examenstructuur (huidig curriculum vanaf 2021–2022)]
    #v(0.25em)
    #table(
      columns: (auto, 1.25fr, 2.3fr),
      inset: (x: 7pt, y: 4.5pt),
      stroke: 0.5pt + card-border,
      fill: (_, y) => if y == 0 { kul-blue-light } else if calc.odd(y) { white } else { card-bg },
      [*Deel*], [*Type vraag*], [*Focus & praktische info*],
      [*Deel 1*], [5 korte open vraagjes], [Inzicht, definities, korte berekeningen, resonantiegrafieken, 3-fase begrippen & elektrische veiligheid *(focus van dit document)*.],
      [*Deel 2*], [1-fasige oefening], [Rekenkundig: fasordiagram eerst tekenen, 1 referentie kiezen, geen knooppuntsanalyse nodig (prof-hint).],
      [*Deel 3*], [3-fasige oefening], [Rekenkundig: Y/Δ-verbindingen, vermogensdriehoek, evenwichtig of onevenwichtig (soms met 2 wattmeters).],
    )
    #v(0.2em)
    #text(size: 7.9pt, fill: muted)[
      *Examencondities (wiki 2024–2025):* 80% examen / 20% labo (4 Multisim-labo's). *Geen formularium.*
      Mee te brengen: rekenmachine (complexe getallen + stelsels), geodriehoek, passer.
      *Opmerking:* vóór 2021–2022 maakte ook *Trillingen en Golven* deel uit van het examen (*Elektromagnetisme*).
      Die oude vragen zijn apart gebundeld in *Deel C*.
    ]

    #v(0.75em)
    #text(size: 10.5pt, weight: "bold", fill: kul-blue)[Overzicht van alle doorzochte bronnen]
    #v(0.25em)
    #table(
      columns: (1.45fr, 1.05fr, 2.3fr),
      inset: (x: 6.5pt, y: 4pt),
      stroke: 0.5pt + card-border,
      fill: (_, y) => if y == 0 { kul-blue-light } else if calc.odd(y) { white } else { card-bg },
      [*Bron*], [*Omvang*], [*Relevante inhoud voor Deel 1*],
      [Studforum Wiki NL & EN (`pub/bac2/elektromagnetisme`)], [31/31 mediabestanden (2017–2026)], [Alle examens 2022–2026 incl. PDF's 2023-01-18 (`De Nayer` & `EN`) en foto's 2022/2024/2025/2026 + oude examens 2015–2021.],
      [Studforum Cloud (`GTS-Fase2/Semester 1/`)], [124 mappen · 346 bestanden · 16 downloads], [`AC Exam 15 Jan 2025.pdf` (EN), `Exam 18_01.pdf` (EN), `Examen-Wisselstroomnetten-Jan-18` (NL), `Samenvatting + examenvragen 2024-2025.docx`, `Solutions to Exam questions AC Grids_.pdf`, `Elektrische veiligheid.docx`, pre-2021 examens.],
      [Toledo-cache (`ULTRA-C21551739-B-2627`)], [Course outline + lokale slides H1–H3 & H5], [Curriculumindeling 2026–2027, waarschuwing over oude video's, bevestiging dat 2-wattmetermethode *wel* in H4 blijft, labo-pretests.],
      [Persoonlijke prof-notities (`examenvragen wisselstroomnetten.pdf`)], [16 pagina's (12 handgeschreven + 4 slides)], [Directe examenhints uit hoorcolleges (W8–W10 & laatste les), veelgemaakte fouten & afbakening. 7/8 punten bevestigd; enkel p.4 nog open (Deel B).],
    )

    #v(0.7em)
    #callout(
      "Hoe dit document te gebruiken",
      [
        - Elke vraag in *Deel A* bewaart de *exacte originele vraagstelling* (NL of EN, met korte NL-verduidelijking bij EN-vragen) en vermeldt alle gevonden jaartallen/bronnen als badges.
        - *Geen uitgevonden antwoorden:* dit is een volledige vragenlijst. Enkel officiële hints uit de prof-notities of directe aanwijzingen uit de bronnen staan in subtiele blauwe kaders.
        - *Toledo-tip:* in de Toledo outline staan 4 niet-gecachete feedback-PDF's vermeld (`Feedback AC netten jan 2025/2026.pdf` en `EN`). Die ophalen levert extra officieel verbetercommentaar op.
        - *Dubbele bestandsnaam opgemerkt:* `AC Exam 15 Jan 2025.pdf` (Cloud EN) blijkt inhoudelijk identiek aan het `2026-01-15 (EN)` wiki-examen.
      ],
      bg: kul-blue-light,
      bd: kul-blue,
      fg: kul-blue,
    )
  ]
]

#pagebreak()

// =============================================================================
// INHOUDSOPGAVE
// =============================================================================
#text(size: 15pt, weight: "bold", fill: kul-blue)[Inhoudsopgave]
#v(0.2em)
#line(length: 100%, stroke: 1.5pt + accent-teal)
#v(0.6em)
#outline(title: none, indent: 1.2em, depth: 2)

#v(1.2em)
#text(size: 9pt, weight: "bold", fill: kul-blue)[Legenda van de bron-badges]
#v(0.3em)
#grid(
  columns: (auto, 1.35fr, auto, 0.9fr),
  gutter: (8pt, 5pt),
  align: (left, left, left, left),
  src-badge("2024-08-22 NL"), [Nederlandstalig wiki-examen met datum],
  en-badge("2026-01-15 EN"),  [Engelstalig wiki-examen met datum],
  cloud-badge("Cloud docx"),  [Studforum Cloud samenvatting / bundel],
  prof-badge("Prof p.14"),    [Persoonlijke lesnotitie (Deel B)],
  old-badge("Oud curriculum"), [Vóór 2021–2022 (mogelijk buiten huidige scope)],
  [], [],
)

#pagebreak()

// =============================================================================
// DEEL A — HUIDIG CURRICULUM (VANAF 2021–2022)
// =============================================================================
= Deel A — Huidig curriculum (vanaf 2021–2022)

Alle unieke korte antwoordvragen (*Deel 1*) sinds de hervorming van 2021–2022, gegroepeerd per hoofdstuk van de huidige Toledo-indeling (`H1–H5`) en ontdaan van dubbele vermeldingen.

// -----------------------------------------------------------------------------
// H1: Wisselspanning, RMS, fasoren & oscilloscoop
// -----------------------------------------------------------------------------
== H1 · Wisselspanning, RMS, fasoren & oscilloscoop

#qcard(
  "Q1.1",
  "Som van sinus en cosinus omzetten via fasordomein",
  badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12")),
  [
    - *Origineel (NL):* „$5 cos(3t + 7 degree) + 2 sin(3t - 28 degree) = ?$ reken uit en zet in tijdsdomein”
    - *Origineel (EN, Cloud):* “Calculate the following expression in phasor domain and convert it to the time domain: $5 cos(3t + 7 degree) + 2 sin(3t - 28 degree)$.”
  ],
  hint: [*Aandachtspunt:* eerst $sin$ en $cos$ naar dezelfde referentie omzetten ($sin(alpha) = cos(alpha - 90 degree)$) vóór je de fasoren optelt. Let op: zelfde pulsatie $omega = 3$ rad/s.],
)

#qcard(
  "Q1.2",
  "Ogenblikkelijk, actief en complex vermogen uit fasordiagram",
  badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN"), cloud-badge("Cloud PDF")),
  [
    - *Origineel (NL PDF, `De Nayer`):* Fasordiagram met $V_m = 208$ V op $+25 degree$ en $I_m = 5$ A op $-40 degree$ *(op handgeschreven foto `20230118_164256.png`: $V_m = 230$ V, $I_m = 4$ A)* — gevraagd: *„ogenblikkelijk vermogen: ... / actief vermogen: ...”* *(foto: „geef $S$ en $P$”)*
    - *Origineel (EN PDF, `exam_18_01.pdf`):* “Find complex power.” *(met schets van fasordiagram op $+25 degree$ en $-40 degree$)*
  ],
  figure: "assets/crops/jan18_phasor_diagram.png",
  fig-width: 52%,
  fig-caption: "Originele crop uit Examen 2023-01-18 NL (De Nayer / Joris).",
  hint: [*Prof-hint (p.3):* meest gemaakte fout is $overline(S) = overline(V) dot overline(I)$. Het moet zijn $overline(S) = overline(V) dot overline(I)^*$ (complex toegevoegde), en met *RMS-waarden* ($V = V_m / sqrt(2)$, $I = I_m / sqrt(2)$).],
)

#qcard(
  "Q1.3",
  "Voor- of na-ijlen van stroom t.o.v. spanning (C en L)",
  badges: (en-badge("2025-01-13 EN"),),
  [
    - *Origineel (EN):* “One question was asked regarding current leading/lagging voltage across capacitors or coils. Forgot exactly.”
    - *NL-verduidelijking:* Vraag over het voor- of na-ijlen van de stroom ten opzichte van de spanning over een condensator ($C$) of een spoel ($L$).
  ],
)

#qcard(
  "Q1.4",
  "Fasor bij veranderende hoekfrequentie ω en teken van p(t)",
  badges: (src-badge("2022-01-20 NL"),),
  [
    - *Origineel (NL, handgeschreven):* „fasor gegeven $->$ wanneer als $omega$ verandert ... is $p(t)$ van teken, wat is teken van [reactief / ...]” *(handschrift op foto `271354548_...jpg` is onderaan licht vaag — zie volledige scan in Bijlage).*
  ],
)

#callout(
  "Aanvullende H1-accenten uit Toledo-slides & prof-notities",
  [
    - *Faseverschuiving op oscilloscoop* (prof-notitie p.16, met schets van twee sinussen).
    - *Vormfactor* (niet-sinusoïdale signalen, H1 slide 9) en *draaispoelmeters* (DC-gemiddelde vs. RMS, H1 slides 10–15) staan nog altijd in het huidige curriculum.
  ],
  bg: hint-bg,
  bd: hint-border,
  fg: kul-blue,
)

// -----------------------------------------------------------------------------
// H2: Enkelfasige kringen, resonantie & impedanties
// -----------------------------------------------------------------------------
== H2 · Enkelfasige kringen, resonantie & impedanties

#qcard(
  "Q2.1",
  "Capaciteit C bepalen voor resonantie (gemengde R‖L + C kring)",
  badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")),
  [
    - *Origineel (EN):* “Whats the $C$ for the circuit to be in resonance”
    - *Gegeven schakeling:* AC-bron met $omega = 100$ rad/s in serie met condensator $C$ en parallelle tak ($R = 5 Omega parallel X_L = 5j Omega$). *(In de Cloud-PDF staat $50$ mH i.p.v. $5j Omega$, wat bij $omega = 100$ rad/s exact overeenkomt met $X_L = omega L = 5 Omega$!)*
  ],
  figure: "assets/wiki/q1.jpeg",
  fig-width: 56%,
  fig-caption: "Originele wikifoto q1.jpeg (2026-01-15 EN).",
  hint: [*Principe:* bij resonantie is het imaginaire deel van de totale impedantie $Z_"tot"$ nul: $"Im"(Z_"tot") = 0$.],
)

#qcard(
  "Q2.2",
  "Beschrijf resonantie in wisselstroomkringen",
  badges: (en-badge("2025-01-30 EN"),),
  [
    - *Origineel (EN):* “Describe resonance in AC circuits.”
    - *NL-verduidelijking:* Leg het fenomeen resonantie in AC-kringen uit (voorwaarde, fasehoek tussen $V$ en $I$, reactief vermogen, serie- vs. parallelresonantie).
  ],
)

#qcard(
  "Q2.3",
  "Resonantiekromme I(ω): benoeming fenomeen en zone rechts van de piek",
  badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN"), cloud-badge("Cloud PDF")),
  [
    - *Origineel (NL PDF, `De Nayer`):* „als we rechts van de piek zitten hoe noemen we deze zone?” *(op handgeschreven foto: „figuur gegeven, wat is het gedrag aan de rechter helft? Leg uit:”)*
    - *Origineel (EN PDF, `exam_18_01.pdf`):* “- What is this phenomenon called / - Explain shortly why”
  ],
  figure: "assets/crops/jan18_resonance_curve.png",
  fig-width: 62%,
  fig-caption: [Resonantiekromme $I(omega)$ uit Examen 2023-01-18 NL (piek $I_r = 1$ A bij $omega_r = 100$ rad/s; originele labels zwartgemaakt).],
)

#qcard(
  "Q2.4",
  "Impedantie Z = R + jX afleiden uit oscillatie-/resonantiegrafiek",
  badges: (src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL")),
  [
    - *Origineel (2024-01-20 NL):* „oscillatie grafiek gegeven, gevraagd: $Z = R + X j$” *(R en X omcirkeld op de foto)*
    - *Origineel (2022-01-20 NL):* „oscillatie grafiek gegeven, geef $Z$ in $R$ en $X_L$”
  ],
)

#qcard(
  "Q2.5",
  "Niet-ideale spoel: zelfinductie L bepalen (let op fasehoeken!)",
  badges: (en-badge("2025-01-30 EN"),),
  [
    - *Origineel (EN):* “Given a non-ideal coil (a coil win series with a resistor). The total voltage across them is 20 V. Measured voltage across the coil is 10 V. Find the self-induction coefficient (L) of the circuit. Also given R = 5 $Omega$. (Mind!! This problem tricks you and make you apply theory of the course Electricity. However, this is AC source!! So, you have to consider the phase angles!!)”
    - *NL-verduidelijking:* Niet-ideale spoel ($R = 5 Omega$ in serie met $L$), $V_"tot" = 20$ V, $V_L = 10$ V. Tel spanningen *vectorieel* op ($V_"tot"^2 = V_R^2 + V_L^2$), niet scalair!
  ],
)

#qcard(
  "Q2.6",
  "Reactantie X en teken bepalen uit cos φ en ohmse component R",
  badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")),
  [
    - *Origineel (2026-01-15 EN):* “If capacitive $cos phi = 0.2588$ and the ohmic part $= 1.34 Omega$ what is the value of reactance? What is the sign?”
    - *Variant (Cloud EN PDF):* “$R = 1.35 Omega$ *(or something like that)*, $"PF" = 0.2833$ (inductive) *(something in that vibe)* $->$ find reactance!”
  ],
)

#qcard(
  "Q2.7",
  [Uitdrukking voor $L$ in functie van $Q_L$ i.p.v. $Q_C$],
  badges: (src-badge("2022-01-20 NL"),),
  [
    - *Origineel (NL):* „geef een uitdrukking voor $L$ in $Q_L$ i.p.v. $Q_C$.”
  ],
)

// -----------------------------------------------------------------------------
// H3: Vermogen, arbeidsfactor (cos φ), condensatorbank & netwerkmethoden
// -----------------------------------------------------------------------------
== H3 · Vermogen, arbeidsfactor ($cos phi$), condensatorbank & netwerkmethoden

#qcard(
  "Q3.1",
  "Paradox van reactief vermogen bij arbeidsfactorverbetering (PF = 1)",
  badges: (en-badge("2025-01-30 EN"), prof-badge("Prof p.1–2")),
  [
    - *Origineel (EN):* “Suppose a simple RL circuit with a total power factor of 0.6. By choosing a right capacitor and putting it in parallel they improve the power factor in such a way that the total reactive power produced by the source is zero (p.f = 1). Considering that coil and the capacitor only consumes reactive power and there is no reactive power produced by the source, how can still these components function?”
    - *Prof-notitie (p.1–2):* *„waarom is het raar om te zeggen dat een spoel reactief vermogen gebruikt”* / *„als enkel reactief vermogen: tijdsgem $= 0$, waarom dan gedefinieerd?”*
  ],
  hint: [*Prof-hint (p.2):* een spoel/condensator slaat energie op in een magnetisch/elektrisch veld en geeft die daarna weer terug; het reactieve vermogen pendelt heen en weer tussen $L$ en $C$ zonder netto verbruik uit de bron.],
)

#qcard(
  "Q3.2",
  "Condensator parallel met bron: capaciteit C bepalen via Q_C",
  badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12"), prof-badge("Prof p.7–8")),
  [
    - *Origineel (NL, 2024-08-22):* „(formule $Q_C$) 'condensator parallel met bron, hoe bepaal je $C$?'”
    - *Origineel (EN, Cloud p.12):* “Suppose a capacitor is put in parallel to the source. How do you determine the capacitance of the capacitor?”
  ],
  hint: [*Slide 46–47 (Prof p.7–8):* bij gegeven netspanning $V$ ($V_1 = V_2$) en actief vermogen $P$ ($P_1 = P_2$): $|Q_C| = P(tan|phi_1| - tan|phi_2|)$ en $C = abs(Q_C) / (V^2 omega)$.],
)

#qcard(
  "Q3.3",
  "Tijdsgemiddelde vermogen van een ideale condensator is nul",
  badges: (src-badge("2024-01-20 NL"),),
  [
    - *Origineel (NL):* „tijdsgemiddelde ideale condensator is gelijk aan nul, hoe?”
  ],
)

#qcard(
  "Q3.4",
  "Schijnbaar vermogen van een condensator — wat is hier speciaal aan?",
  badges: (src-badge("2022-01-20 NL"),),
  [
    - *Origineel (NL):* „geef schijnbaar vermogen condensator, wat is hier speciaal?”
  ],
)

#qcard(
  "Q3.5",
  "Schalingsmethode (K-factor) in 1-fasig netwerk: waarom geen hoekcorrectie?",
  badges: (en-badge("2025-01-13 EN"),),
  [
    - *Origineel (EN):* “Setup is composed of a single phase power grid. We are given the voltage of the source, and we are asked to find the Voltage Vb across the loads. A strategy to solve this is to assume a voltage Vb, calculate the voltage across the source, then find scalar K and multiply all currents and voltages found by K. Why is it not necessary to correct the angles?”
    - *NL-verduidelijking:* Bij de methode waarbij je een willekeurige spanning $V_b$ aanneemt en achteraf alles met een scalaire factor $K$ vermenigvuldigt, waarom hoef je de fasehoeken niet aan te passen?
  ],
)

#qcard(
  "Q3.6",
  "Maximale actief-vermogenoverdracht: welke veronderstelling bij Thévenin?",
  badges: (prof-badge("Prof p.5–6"),),
  [
    - *Origineel (prof-notitie p.6 bij slide 35):* „s.35 examenvraag $->$ welke veronderstelling” *(met schets van blok `lin netwerk` met klemmen A–B en deels afgesneden Thévenin-schema — zie ook C.1 voor oudere uitwerkingen uit 2016–2017).*
  ],
)

// -----------------------------------------------------------------------------
// H4: Driefasige systemen & 2-wattmetermethode
// -----------------------------------------------------------------------------
== H4 · Driefasige systemen & 2-wattmetermethode

#qcard(
  "Q4.1",
  "Definitie van een evenwichtig (gebalanceerd) driefasig systeem",
  badges: (en-badge("2025-01-13 EN"), prof-badge("Prof p.9")),
  [
    - *Origineel (EN):* “What is a balanced three phase system?”
  ],
  hint: [*Prof-notitie (p.9):* „evenwichtig systeem $arrow.l.r.double$ spanningen zelfde grootte en $120 degree$ verschil tussen elkaar” (en $V_1(t) + V_2(t) + V_3(t) = 0$).],
)

#qcard(
  "Q4.2",
  "Hoe wordt driefasig vermogen van een commercieel net opgewekt?",
  badges: (en-badge("2025-01-13 EN"), prof-badge("Prof p.9")),
  [
    - *Origineel (EN):* “How is the three phase power of a commercial grid produced?”
  ],
  hint: [*Prof-notitie (p.9):* elke wikkeling ligt fysiek $120 degree$ verschoven in de generator $arrow.r$ $1/3 T$ tijdverschuiving; identieke wikkelingen $arrow.r$ gelijke $V_"max"$ voor elke fase.],
)

#qcard(
  "Q4.3",
  [Betekenis van $phi$ in $P = sqrt(3) V_L I_L cos phi$ (vs. $P = 3 V_f I_f cos phi$)],
  badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), prof-badge("Prof p.14–15")),
  [
    - *Origineel (2026-01-15 EN):* “What does the $phi$ stand for in $P = sqrt(3) V I cos phi$”
    - *Origineel (Cloud EN PDF):* “What is $phi$ in $P = sqrt(3) V_L I_L cos(phi)$?”
  ],
  hint: [*Prof-notitie (p.14–15):* bij *fasegrootheden* ($3 V_f I_f cos phi$) en bij *lijngrootheden* ($sqrt(3) V_L I_L cos phi$, *enkel voor evenwichtige belasting*) is $phi$ *niet* de hoek tussen lijnspanning en lijnstroom, maar de fasehoek tussen *fasespanning en fasestroom* ($= phi_Z$, fasehoek van de impedantie). Uitzondering (bevestigd, marge p.15): enkel bij de *2-wattmetermethode* geldt $phi != phi_Z$.],
)

#qcard(
  "Q4.4",
  "Twee 3-fase belastingen (P₁, Q₁ en P₂, Q₂): totaal vermogen & arbeidsfactor",
  badges: (en-badge("2025-01-13 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN")),
  [
    - *Origineel (2025-01-13 EN):* “Two loads are connected to a three phase power system. Load 1 consumes P1 and Q1, Load 2 consumes P2 and Q2. What is the total power produced by the source?”
    - *Origineel (2023-01-18 NL):* „Er zijn 2 3-fase belastingen aan dezelfde generator aangesloten. De belastingen hebben $P_1, Q_1, P_2, Q_2$. Wat is de arbeidsfactor van het gehele systeem?”
    - *Origineel (2023-01-18 EN):* “In a 3 phase system with 2 loads you have $P_1, P_2, Q_1$ and $Q_2$. How would you calculate the power factor of the whole circuit using the given values.”
  ],
  hint: [*Behoud van vermogen (Labo 3):* $P_"tot" = P_1 + P_2$ en $Q_"tot" = Q_1 + Q_2$ (let op teken!), $S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2)$, en $cos phi_"tot" = P_"tot" / S_"tot"$. Arbeidsfactoren mag je *niet* optellen of middelen!],
)

#qcard(
  "Q4.5",
  [Reactief vermogen $Q$ bepalen uit $V_L$, $I_L$ en PF],
  badges: (src-badge("2024-01-20 NL"),),
  [
    - *Origineel (NL):* „$V_l$ & $I_l$ & PF gegeven, gevr: $Q$”
  ],
)

#qcard(
  "Q4.6",
  [Complexe impedantie $Z_Delta$ bepalen uit lijnspanning, lijnstroom (en $P$)],
  badges: (en-badge("2026-01-15 EN"), src-badge("2024-08-22 NL"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), cloud-badge("Cloud Solutions p.12")),
  [
    - *Origineel (2026-01-15 EN):* “For a delta connected balanced load if given the line voltage, line current and the total power can you calculate the complex impedance? If yes how?”
    - *Origineel (2024-08-22 NL):* „$V_l$ en $I_l$ gegeven, kan je dan complexe impedantie van belasting in driehoek bepalen”
    - *Origineel (Cloud EN PDF):* “If given $P$ of three phase system and $V_L$ and $I_L$, can the complex impedance be calculated? If yes, how?”
    - *Origineel (Cloud Solutions p.12):* “Given $V_L$ and $I_L$, how would you determine the complex impedance of the load in the delta connection?”
  ],
  hint: [*Let op het verschil:* zonder $P$ (of $phi$) ken je enkel de *grootte* $|Z_Delta| = V_L / (I_L / sqrt(3)) = sqrt(3) V_L / I_L$, *niet* de fasehoek! Met $P$ erbij vind je $|phi|$ via $cos phi = P / (sqrt(3) V_L I_L)$, maar zonder vermelding *inductief vs. capacitief* blijft het teken van $phi$ onbepaald.],
)

#qcard(
  "Q4.7",
  "Driehoekschakeling van bronnen: waarom geen interne circulatiestroom?",
  badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H4"), prof-badge("Prof p.12")),
  [
    - *Origineel (2024-08-22 NL):* „bij een evenwichtige 3-fase driehoekschakeling van bronnen, waarom loopt er geen stroom in de driehoek?”
    - *Origineel (Cloud docx H4):* „Waarom loopt er geen stroom in de driehoek bij een driehoekschakeling van bronnen.”
  ],
  hint: [*Prof-notitie (p.12):* $V_1 + V_2 + V_3 = 0 arrow.r.double$ geen interne circulatiestroom.],
)

#qcard(
  "Q4.8",
  "Waarom kan de naam 'nulgeleider' (neutral wire) misleidend zijn?",
  badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN"), cloud-badge("Cloud docx H4"), cloud-badge("Cloud Solutions p.12")),
  [
    - *Origineel (2023-01-18 NL):* „In een 3 fasig systeem wordt er soms over een nulgeleider gesproken. Waarom noemt die zo? Waarom kan dit een verwarrende naam zijn?”
    - *Origineel (2023-01-18 EN):* “Why is the name 'neutral wire' in a 3 phase system with neutral wire, possibly misleading?”
    - *Origineel (Cloud docx H4):* „Waarom is de nulgeleider misleidend?”
    - *Gerelateerde variant (Cloud Solutions p.12 \#3):* “In a balanced three-phase wye connected load, why is there no current flowing through the neutral line?”
  ],
)

#qcard(
  "Q4.9",
  [Schema 3-fase bron met $V_"an" = 115$ V en 3 impedanties $Z_L$: zoek $I_"ph"$],
  badges: (src-badge("2024-01-20 NL"),),
  [
    - *Origineel (NL):* Schema van 3-fase bron ($V_"an" = 115$ V, $V_"bn"$, $V_"cn"$) verbonden met 3 impedanties $Z_L$ ($Z_L$ ook gegeven). Gevraagd: *„$I_"ph"$”*.
  ],
  figure: "assets/crops/jan2024_q3a_circuit.png",
  fig-width: 64%,
  fig-caption: "Originele crop uit Examen 2024-01-20 NL (vraag 3a).",
)

#qcard(
  "Q4.10",
  "Tekenopgaven H4 (ster / driehoek) & 2-wattmetermethode",
  badges: (prof-badge("Prof p.10–12, p.16"), src-badge("2019–2020")),
  [
    - *Prof-notitie p.10 (H4 s.9):* *„teken dit netwerk”* (sterschakeling met nulgeleider $N$–$N'$, lijn- en fasespanningen en stromen).
    - *Prof-notitie p.12 (H4 s.15):* *„duid aan welke last 1, last 2 en last 3”* ($L_1 arrow.l.r L_2 = Z_1$, $L_2 arrow.l.r L_3 = Z_2$, $L_1 arrow.l.r L_3 = Z_3$).
    - *2-wattmetermethode:* nog steeds in het huidige curriculum (bevestigd door Toledo outline & prof p.16 in rood). Zie *Deel C.1* voor alle klassieke deelvragen en bewijzen uit 2019–2020.
  ],
)

// -----------------------------------------------------------------------------
// H5: Elektrische veiligheid
// -----------------------------------------------------------------------------
== H5 · Elektrische veiligheid

#qcard(
  "Q5.1",
  "Wat is een RCD (verliesstroomschakelaar)? Werking, bescherming & synoniemen",
  badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")),
  [
    - *Origineel (2026-01-15 EN):* “What is an RCD? What does it prevent against? Give synonyms.”
    - *Origineel (Cloud EN PDF):* “What is RCD? What does it prevent? Give a synonym.”
  ],
  figure: "assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image55.png",
  fig-width: 66%,
  fig-caption: "Werkingsprincipe RCD / verliesstroomschakelaar (uit Studforum Cloud samenvatting 2024–2025).",
  hint: [*Synoniemen:* *NL:* verliesstroomschakelaar, aardlekschakelaar, differentieelschakelaar · *EN:* Residual Current Device (RCD), Ground Fault Circuit Interrupter (GFCI), Earth Leakage Circuit Breaker (ELCB).],
)

#qcard(
  "Q5.2",
  "Verschil tussen overbelastingsstroom (overstroom) en kortsluitstroom",
  badges: (en-badge("2025-01-30 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN"), cloud-badge("Cloud docx H5")),
  [
    - *Origineel (2025-01-30 EN):* “What is the difference between overload current and a short-circuit current? What are the installations against them? Are they switched off the same way?”
    - *Origineel (2023-01-18 NL):* „Wat is het verschil tussen overstroom en kortsluitstroom? Welk mechanisme wordt gebruikt om het netwerk hiertegen te beschermen?” *(foto: „Is het bij beide dezelfde manier? Geef naam toestel.”)*
    - *Origineel (2023-01-18 EN):* “What is the main difference between short circuit current and overload current. What devices are used to protect installations against it? Are they switched off the same way?”
    - *Origineel (Cloud docx H5):* „Wat is het verschil tussen overstroom en kortsluiting? Aan de hand van welke toestellen kunnen deze gevaren tegengegaan worden?”
  ],
)

#qcard(
  "Q5.3",
  "MCB-karakteristiek (automaat): benoem assen en verklaar de vorm",
  badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H5 Fig. 50")),
  [
    - *Origineel (2024-08-22 NL):* „grafiek MCB karakteristiek benoem assen en leg grafiek uit”
    - *Origineel (Cloud docx H5):* „Benoem de assen van onderstaande grafiek en verklaar waarom deze er zo uitziet.” *(Opmerking: in de Cloud-docx typte de student per ongeluk `x-as = V`; in werkelijkheid is de x-as de genormaliseerde stroom $I / I_n$ en de y-as de uitschakeltijd $t$ in seconden.)*
  ],
  figure: "assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image53.png",
  fig-width: 60%,
  fig-caption: "MCB uitschakelkarakteristieken (thermische overbelastingszone links, magnetische kortsluitzone rechts).",
)

#qcard(
  "Q5.4",
  "Twee veiligheidscurves: stroom-tijd (IEC 60479-1) & aanraakspanning-tijd (BB1/BB2/BB3)",
  badges: (en-badge("2025-01-13 EN"), src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL"), cloud-badge("Cloud Solutions p.13 & p.18")),
  [
    - *Origineel (2025-01-13 EN):* “What is the relationship between these two graphs? (Safety curves of Voltage and Current exposure overtime were given, but with no description).”
    - *Origineel (2024-01-20 NL):* „2 grafieken (elek veiligheid) met stroom & spanning in functie van de tijd gegeven, leg uit wat ze betekenen en hun verband”
    - *Origineel (2022-01-20 NL):* „2 diagramma's elektrische veiligheid (stroom en spanning)”
    - *Origineel (Cloud Solutions p.13 \#5(1)):* “Describe the graph given:” *(IEC 60479-1 zones AC-1, AC-2, AC-3, AC-4 en drempels A, B, C1, C2, C3)*
  ],
  hint: [*Verband:* de aanraakspanningscurve (`BB1`: droog 50 V AC, `BB2`: vochtig 25 V AC, `BB3`: ondergedompeld 12 V AC) wordt via de lichaamimpedantie $Z_B$ gekoppeld aan de maximaal toelaatbare stroom-tijdcurve (IEC 60479-1).],
)

#block(width: 100%, breakable: false, above: 0.2em, below: 0.6em)[
  #grid(
    columns: (1.18fr, 0.82fr),
    gutter: 8pt,
    align: (center + top, center + top),
    [
      #box(stroke: 0.5pt + card-border, fill: white, radius: 2pt, inset: 4pt)[
        #image("assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image47.jpeg", width: 100%)
      ]
      #v(0.15em)
      #text(size: 7.4pt, style: "italic", fill: muted)[IEC 60479-1: lichaamstroom $I_b$ (mA) vs. duur $t$ (ms) — zones AC-1 t.e.m. AC-4.]
    ],
    [
      #box(stroke: 0.5pt + card-border, fill: white, radius: 2pt, inset: 4pt)[
        #image("assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image51.png", width: 100%)
      ]
      #v(0.15em)
      #text(size: 7.4pt, style: "italic", fill: muted)[Aanraakspanning $V_"eff"$ (V) vs. tijd $t$ (s) — BB1 / BB2 / BB3 (15–100 Hz).]
    ],
  )
]

#qcard(
  "Q5.5",
  "De 'Veilige Vijf' (Golden rules of electric switching)",
  badges: (cloud-badge("Cloud Solutions p.13 #5(2)"), cloud-badge("H5 slides p.13–17")),
  [
    - *Origineel (Cloud Solutions p.13):* “Golden rules of electric switching” *(NL: De Veilige Vijf: 1. Vrijschakelen, 2. Vergrendelen, 3. Meten / spanningsloosheid verifiëren, 4. Aarden en kortsluiten, 5. Afbakenen / signaleren).*
  ],
  figure: "assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image48.jpeg",
  fig-width: 52%,
  fig-caption: "De Veilige Vijf — uit Studforum Cloud samenvatting 2024–2025.",
)

#qcard(
  "Q5.6",
  [Directe & indirecte aanraking — aarding en foutspanning $U_z$],
  badges: (cloud-badge("H5 slides p.22–23, p.31–38"), cloud-badge("Cloud Elektrische veiligheid.docx")),
  [
    - *Theoriecontext voor Deel 1 veiligheidsvragen:* onderscheid tussen directe aanraking (actief deel) en indirecte aanraking (metalen omhulsel onder spanning door isolatiefout). Door aarding (`PE`) wordt $I_"fault"$ veilig naar de aarde afgeleid.
  ],
  figure: "assets/cloud/extracted_images/docx_Elektrische_veiligheid/image1.png",
  fig-width: 50%,
  fig-caption: [Indirecte aanraking met foutstroom $I_"fault"$, aardingsgeleider PE en foutspanning $U_z$.],
)

#pagebreak()

// =============================================================================
// DEEL B — EXAMENAANWIJZINGEN & VEELGEMAAKTE FOUTEN (PROF-NOTITIES)
// =============================================================================
= Deel B — Examenaanwijzingen & veelgemaakte fouten (prof-notities)

Samenvatting van alle expliciete aanwijzingen uit `examenvragen wisselstroomnetten.pdf` (16 pagina's: 12 handgeschreven lesnotitiepagina's + 4 slide-foto's), bijgewerkt met alle bevestigingen van de gebruiker (enkel p.4 wordt nog nagekeken).

== 1. Overzicht van de 3 examenvragen (laatste les, p.15–16)

#set text(size: 8.6pt)
#table(
  columns: (auto, 2.25fr, 1.3fr),
  inset: (x: 6.5pt, y: 4.5pt),
  stroke: 0.45pt + card-border,
  fill: (_, y) => if y == 0 { kul-blue-light } else if calc.odd(y) { white } else { card-bg },
  [*Vraag*], [*Concreet advies uit de laatste les*], [*Extra opmerkingen*],
  [*Vraag 1*\ (5 kort antwoord)],
  [
    - *Focus:* inzicht (zie Studforum). *1 vraag veiligheid:* automaat vs. *verliesstroomschakelaar*, installatie- vs. persoonsbescherming (*voor mensen te beschermen*), *overstroom* vs. *kortsluiting*, karakteristieken.
    - *1 vraag:* $P = dots cos phi$ — „wat is $phi$?” $arrow.r$ $phi = phi_Z =$ fasehoek impedantie. *Faseverschuiving op oscilloscoop* (schets p.16).
  ],
  [Marge p.15 (bevestigd):\ enkel bij *2-wattmetermethode*: $phi != phi_Z$.],
  [*Vraag 2*\ (1-faseschakeling)],
  [*Eerst fasordiagram schetsen* (op schaal) · *Geen knooppuntsanalyse* · *Maar 1 keer referentie kiezen!*],
  [Rekenkundige vraag.],
  [*Vraag 3*\ (3-fasesystemen)],
  [Formulering *„vermogens”* $arrow.r$ verbanden uit vermogensdriehoek · *Magische driehoek* kennen · niets gegeven = *rechtsdraaiend* ($A -> B -> C$).],
  [*„oefeningen examen $lt.triple$ oefenzittingen”* (zeker 3-fase!).],
)

== 2. Veelgemaakte fouten & kernbegrippen (p.1–14)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  callout(
    "Vermogen & complex toegevoegde (p.1–3)",
    [
      - *Meest gemaakte fout:* $overline(S) != overline(V) dot overline(I)$, maar wel *$overline(S) = overline(V) dot overline(I)^*$*.
      - $phi_i$ hangt af van referentie; $phi_Z = arctan(X_L / R)$ is *onafhankelijk* (voorkeur!).
      - *Examenvraag p.1–2 (bevestigd):* *waarom is het niet nuttig om het gemiddelde van reactief vermogen te bekijken?* (*„1 zijdige consumptie”* is enkel context erboven.) Energie pendelt heen en weer (*energieverliezen* in niet-ideaal geval); ideale spoel/condensator $P_"in" = P_"out"$, bouwt veld op en geeft het daarna *terug af* (tijdsgem. $= 0$).
    ],
    bg: accent-red-bg,
    bd: accent-red,
    fg: accent-red,
  ),
  callout(
    "Netwerkmethoden & schakelingen (p.4–8)",
    [
      - *Veelgemaakte fout (p.4):* grootte $V_1$ verwarren met fasor $overline(V)_1$ (incl. hoek $phi$).
      - Complexe stelsels in $a + b j$-vorm oplossen (reëel/imaginair groeperen).
      - *Max. vermogen (slide 35, p.5–6):* context is het Thévenin-schema uit *slide 35* (jaar: 2026); $(partial P_L) / (partial X_L) = 0$ en $(partial P_L) / (partial R_L) = 0$.
      - *cos φ-verbetering (s.46–47):* $V_1 = V_2$ en $P_1 = P_2$.
    ],
    bg: hint-bg,
    bd: kul-blue,
    fg: kul-blue,
  ),
)

#callout(
  "Driefasige systemen & wat te kennen (p.9–16)",
  [
    - *Evenwichtig:* gelijke grootte en $120 degree$ faseverschil ($V_1 + V_2 + V_3 = 0$). *Conventie:* $V_"AB" = V_A - V_B$. `3 × 400 V` = *lijnspanning*.
    - *Examenvraag p.10 (slide 9):* *„teken dit netwerk”* (sterschakeling met nulgeleider).
    - *Ster:* $I_L = I_f$. *Driehoek:* $V_L = V_f$ en $I_L = sqrt(3) I_f$ ($overline(I)_(L 1) = overline(I)_(f 1) - overline(I)_(f 3)$).
    - *Formules kennen (bevestigd, p.16):* complexe impedanties, definities $P, Q, S$, *vermogenformules voor evenwichtige lasten* — *„next-level-formules” niet* kennen! *2-wattmetermethode:* in rood op p.16.
  ],
  bg: kul-blue-light,
  bd: accent-teal,
  fg: accent-teal,
)

== 3. Status van de 8 handgeschreven controlepunten

#callout(
  "7 van 8 punten bevestigd door de gebruiker — enkel p.4 nog open",
  [
    - *Bevestigd & verwerkt:* *p.1* (`1 zijdige consumptie` als context + gemiddelde van reactief vermogen), *p.2* (`energieverliezen`, `terug af`), *p.6* (jaar 2026; context = slide 35 op p.5), *p.10* (enkel examenvraag *slide 9: teken dit netwerk*), *p.14* (focus op examenvragen/fouten, afgesneden regel weggelaten), *p.15* (`overstroom`/`kortsluiting`, `automaat v.s. verliesstroom`, `voor mensen te beschermen`, `2-wattmetermethode`), *p.16* (`vermogenformules voor evenwichtige lasten`).
    - *Nog open:* *p.4 — in rood tussen `V₁` en `V̲₁`:* staat daar „cmpr” (compare)? #tbd("p.4 — wordt herbekeken in hoge resolutie")
  ],
  bg: accent-amber-bg,
  bd: accent-amber,
  fg: accent-amber,
)
#set text(size: 9.2pt)

#pagebreak()

// =============================================================================
// DEEL C — OUD CURRICULUM (VÓÓR 2021–2022)
// =============================================================================
= Deel C — Oud curriculum (vóór 2021–2022)

== C.1 · Elektriciteit / Wisselstroom *(deels nog relevant als achtergrond & inzicht)*

#old-qcard(
  "C1.1",
  "2-wattmetermethode: schets, werking & bewijzen (NOG in H4!)",
  badges: (src-badge("2020-01-21 NL"), src-badge("2020-01-11 NL"), src-badge("2019-01-16 NL")),
  [
    - *Deelvragen uit oude examens:*
      + Schets een analoge wattmeter en leg de werking uit.
      + Wat is het nut/doel van de 2-wattmetermethode?
      + Teken de 2 wattmeters (met duidelijke polariteit!) in een gebalanceerde Y–Y, Y–Δ of Δ-schakeling.
      + Leid af / bewijs dat $P_"tot" = P_1 + P_2$ en $Q_"tot" = sqrt(3)(P_2 - P_1)$.
      + Zijn deze formules ook geldig voor een *ongebalanceerd* systeem? Leg uit. *(Let op: $P_"tot" = P_1 + P_2$ blijft geldig zonder nulleider; de $Q$-formule niet!)*
  ],
  figure: "assets/wiki/schakeling_1.png",
  fig-width: 58%,
  fig-caption: "Wiki-schema 2-wattmetermethode (schakeling_1.png).",
)

#old-qcard(
  "C1.2",
  "Maximale actief-vermogenoverdracht (NOG in H3!)",
  badges: (src-badge("2017-01-30 NL"), src-badge("2016-08-18 NL")),
  [
    - *Deelvragen:* waarom is maximale vermogensoverdracht nuttig? Bepaal last $Z_L$ vanuit het Thévenin-equivalent. Fysische betekenis. Toon aan dat $P_"max"$ optreedt bij $Z_L = Z_"Th"^*$. Geef de uitdrukking bij puur resistieve belasting ($R_L = R_"Th"$).
  ],
)

#old-qcard(
  "C1.3",
  "Labo-examen 1e semester (2019)",
  badges: (src-badge("2019 Labo NL"),),
  [
    - Wat is en wat zijn de eenheden van $S$, $P$ en $Q$?
    - Contacten van de 2-wattmetermethode (ongebalanceerde belasting).
  ],
)

#old-qcard(
  "C1.4",
  "Wien-brug oscillator (120 kHz uit DC-bron)",
  badges: (old-badge("Oud / elektronica"), src-badge("2018-01-17 wit NL")),
  [
    - Hoe maak je een golf van 120 kHz met een DC-bron (bewijs oscillator + kwantitatieve waarden + waar zit DC + waarom geen rood licht 700 nm?). *(Zie wiki-schema `schakeling_2.png`: RL/RC-gekoppelde kring met afhankelijke bron `A V_R`.)*
  ],
)

#old-qcard(
  "C1.5",
  "Capaciteitsvermenigvuldiger (factor 200)",
  badges: (old-badge("Oud / elektronica"), src-badge("2015-01-17 NL")),
  [
    - Bespreek de werking (spanningsvolger + inverterende versterker), typische voedingsspanning op-amp, beperkingen (saturatie) en kost (voeding op-amps).
    - *Extra historische MCQ-examens op Cloud:* `VoorbeeldExamen2020.pdf` (eigenlijk `01/02/2018`, 10 MCQ's over 2-wattmeter & op-amp) en `VoorbeeldExamen2016.pdf` (eigenlijk `26/01/2013`, 10 MCQ's).
  ],
  figure: "assets/wiki/capaciteitsvermenigvuldiger_examen_2017.png",
  fig-width: 56%,
  fig-caption: "Schema capaciteitsvermenigvuldiger (capaciteitsvermenigvuldiger_examen_2017.png).",
)

== C.2 · Trillingen & Golven *(NIET meer in de leerstof sinds 2021–2022)*

#callout(
  "Buiten huidig curriculum",
  [Onderstaande vragen behoorden tot het vroegere vak *Elektromagnetisme / Trillingen en Golven* en vallen *niet* langer onder *Wisselstroomnetten* (Bac 2). Enkel ter volledigheid van het bronnenoverzicht opgenomen.],
  bg: accent-red-bg,
  bd: accent-red,
  fg: accent-red,
)

#old-qcard(
  "C2.1",
  "Experiment van Young (dubbelspleet-interferentie)",
  badges: (old-badge("Niet meer in leerstof"), src-badge("2021-01-27 NL"), src-badge("2019-09-04 NL"), src-badge("2018-03-22 NL")),
  [Doel, fysische fenomenen, formule golflengte eerste maximum, intensiteitsprofielen bij kleine vs. $10 times$ grotere spleetbreedte.],
)

#old-qcard(
  "C2.2",
  "Regenboog (dispersie & interne reflectie)",
  badges: (old-badge("Niet meer in leerstof"), src-badge("2020-01-21 NL"), src-badge("2015-01-14 NL")),
  [Primaire & secundaire regenboog, chromatische dispersie & interne reflectie, kleurvolgorde, lagere intensiteit secundair, positie waarnemer, regenboog vanuit de ruimte (cirkel?), wat bij diamantdruppels?],
)

#old-qcard(
  "C2.3",
  "Golfvergelijking uit wetten van Maxwell en Faraday",
  badges: (old-badge("Niet meer in leerstof"), src-badge("2018-01-17 geel NL"), cloud-badge("Cloud Examen Jan 2018")),
  [Afleiding golfvergelijking, verband amplitudes $E$ en $B$, snelheid in medium via $epsilon, mu$, eenheidsanalyse.],
)

#old-qcard(
  "C2.4",
  "Staande golf & Radar",
  badges: (old-badge("Niet meer in leerstof"), src-badge("2015-01-16 NL"), src-badge("2015-01-22 NL")),
  [*Staande golf:* definitie, bron, link met microgolf. *Radar:* werking, target range, Poynting-vector, afkorting, waarom pulsen i.p.v. continu, eenheden.],
)

#pagebreak()

// =============================================================================
// DEEL D — CHRONOLOGISCHE INDEX VAN ALLE GEVONDEN EXAMENS (2013–2026)
// =============================================================================
= Deel D — Chronologische index van alle gevonden examens

Compacte controletabel zodat direct zichtbaar is dat elke relevante wiki- en cloudbron verwerkt is.

#table(
  columns: (auto, auto, 1.3fr, 2.3fr),
  inset: (x: 6pt, y: 4.2pt),
  stroke: 0.45pt + card-border,
  fill: (_, y) => if y == 0 { kul-blue-light } else if calc.odd(y) { white } else { card-bg },
  [*Datum*], [*Taal*], [*Bron*], [*Deel 1 inhoud / opmerking*],
  [2026-01-21], [NL], [Wiki (`circuit_1_.png`)], [Geen korte vragen op wiki; enkel 1-fase oefening + slide *Solving a grid*.],
  [2026-01-15], [EN], [Wiki (`q1.jpeg`–`q3.jpeg`) + Cloud `AC Exam 15 Jan 2025.pdf`\*], [5 korte vragen: Q2.1, Q4.3, Q4.6, Q2.6, Q5.1 (\*Cloud-bestandsnaam zegt 2025, inhoud = 2026!).],
  [2025-01-30], [EN], [Wiki (`img_6198/6199`)], [4 korte vragen: Q2.2, Q3.1, Q2.5, Q5.2.],
  [2025-01-13], [EN], [Wiki (`img_3797/3798`)], [5+ korte vragen: Q4.1, Q4.2, Q4.4, Q3.5, Q5.4, Q1.3.],
  [2024–2025], [NL], [Cloud `Samenvatting + examenvragen.docx`], [4 expliciete examenvragen: Q4.7, Q4.8, Q5.3 (Fig. 50), Q5.2.],
  [2024-08-22], [NL], [Wiki (`examen_30aug.jpg`)], [5 korte vragen: Q1.1, Q3.2, Q4.7, Q4.6, Q5.3 *(bestandsnaam `30aug`, wiki-kop `22/08`)*.],
  [2024-01-20], [NL], [Wiki (`449816228_...jpg`) + Cloud], [5 korte vragen: Q4.9, Q2.4, Q4.5, Q5.4, Q3.3.],
  [2023-01-18], [NL], [Wiki PDF/foto + Cloud (`De Nayer`)], [5 korte vragen: Q2.3, Q1.2 ($208$ V / $5$ A), Q4.8, Q4.4, Q5.2.],
  [2023-01-18], [EN], [Wiki (`exam_18_01.pdf`) + Cloud], [5 korte vragen: Q5.2, Q1.2, Q4.4, Q2.3, Q4.8.],
  [2022-01-20], [NL], [Wiki (`271354548_...jpg`)], [5 korte vragen: Q2.4, Q2.7, Q5.4, Q1.4, Q3.4.],
  [2021-01-27], [NL], [Wiki (oud)], [Trillingen & Golven: Experiment van Young *(C2.1)*.],
  [2020-01-21], [NL], [Wiki (oud)], [Blauw: 2-wattmeter *(C1.1)* · Wit/groen: Regenboog *(C2.2)*.],
  [2020-01-11], [NL], [Wiki (oud)], [Blauw: 2-wattmetermethode *(C1.1)*.],
  [2019-09-04], [NL], [Wiki (oud)], [Herexamen: Experiment van Young *(C2.1)*.],
  [2019-01-16], [NL], [Wiki (oud)], [2-wattmeter Δ-belasting *(C1.1)* + labo-examen *(C1.3)*.],
  [2018-03-22], [NL], [Wiki (oud)], [Experiment van Young *(C2.1)*.],
  [2018-02-01], [EN], [Cloud `VoorbeeldExamen2020.pdf`], [10 MCQ's: 2-wattmeter & ideale op-amp *(C1.5)*.],
  [2018-01-17], [NL], [Wiki + Cloud `Examen Jan 2018`], [Wit: Wien-brug oscillator *(C1.4)* · Geel: Maxwell/Faraday *(C2.3)*.],
  [2017-01-30], [NL], [Wiki (oud)], [Maximale vermogensoverdracht *(C1.2)*.],
  [2016-08-18], [NL], [Wiki (oud)], [Herexamen: maximale vermogensoverdracht *(C1.2)*.],
  [2015-01-22], [NL], [Wiki (oud)], [Radar *(C2.4)*.],
  [2015-01-17], [NL], [Wiki (oud)], [Capaciteitsvermenigvuldiger *(C1.5)*.],
  [2015-01-16], [NL], [Wiki (oud)], [Staande golf *(C2.4)*.],
  [2015-01-14], [NL], [Wiki (oud)], [Regenboog *(C2.2)*.],
  [2013-01-26], [EN], [Cloud `VoorbeeldExamen2016.pdf`], [10 MCQ's + oplossingsbundel (negatieve sequentie Δ, 2-wattmeter).],
)

#v(0.8em)
#callout(
  "Niet-opgenomen maar wel aanwezige Cloud-bundels",
  [
    - `Solutions to Exam questions AC Grids_.pdf` (21 p.): bevat uitgewerkte oplossingen voor 2023-01-18, 2025-01-13, 2025-01-30 en de 7 korte vragen (p.12–13, p.18) die hierboven verwerkt zijn.
    - `WN Samenvatting + Examenoplossingen Stan Coene.pdf` (9 p.) & `Examenvraag 1 20_01_2024.pdf` (2 p.): uitgewerkte oplossingen voor de grote *rekenoefeningen* (Deel 2/3).
    - `AC solutions.pdf` (1972 p.): Alexander & Sadiku *Fundamentals of Electric Circuits* 4th ed. solutions manual (geen examenvragen).
    - `onlinetest2020.pdf` (10 p., pre-2021): gescande oude online test (*Elektromagnetisme*).
  ],
  bg: card-bg,
  bd: muted,
  fg: muted,
)

#pagebreak()

// =============================================================================
// BIJLAGE — ORIGINELE VOLLEDIGE EXAMENFOTO'S (2022–2024)
// =============================================================================
= Bijlage — Originele examenfoto's (2022–2024)

Ter referentie en zelfcontrole van het handschrift zijn de vier volledige handgeschreven examenscans uit het huidige curriculum hieronder in groot formaat opgenomen.

== Scan 1 · Examen 2024-08-22 (NL) — `examen_30aug.jpg`
#align(center)[
  #box(stroke: 0.6pt + card-border, inset: 4pt, fill: white)[
    #image("assets/wiki/examen_30aug.jpg", height: 22.0cm, fit: "contain")
  ]
]

#pagebreak()

== Scan 2 · Examen 2024-01-20 (NL) — `449816228_...jpg`
#align(center)[
  #box(stroke: 0.6pt + card-border, inset: 4pt, fill: white)[
    #image("assets/wiki/449816228_957863642758345_1494290424072223757_n.jpg", height: 23.2cm, fit: "contain")
  ]
]

#pagebreak()

== Scan 3 · Examen 2023-01-18 (NL, Campus De Nayer / Joris) — pagina 1
#align(center)[
  #box(stroke: 0.6pt + card-border, inset: 4pt, fill: white)[
    #image("assets/cloud/extracted_images/jan18_denayer/p01_img01_FXX1.png", height: 23.2cm, fit: "contain")
  ]
]

#pagebreak()

== Scan 4 · Examen 2022-01-20 (NL) — `271354548_...jpg`
#align(center)[
  #box(stroke: 0.6pt + card-border, inset: 4pt, fill: white)[
    #image("assets/wiki/271354548_3081308668798269_9047667606863425989_n.jpg", height: 23.2cm, fit: "contain")
  ]
]
