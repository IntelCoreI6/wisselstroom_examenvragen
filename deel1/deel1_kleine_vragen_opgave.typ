// =============================================================================
// Wisselstroomnetten — Studielijst kleine examenvragen (Deel 1)
// Zuiver studiemateriaal: 1 heldere Nederlandse vraag per item, alle bron-badges
// KU Leuven Groep T, Bachelor 2 · Typst 0.14.2 compatibel
// =============================================================================

#let kul-blue       = rgb("#004070")
#let kul-blue-light = rgb("#E6EFF6")
#let accent-teal    = rgb("#0F766E")
#let accent-teal-bg = rgb("#F0FDFA")
#let accent-amber   = rgb("#B45309")
#let accent-amber-bg = rgb("#FFFBEB")
#let accent-amber-bd = rgb("#FCD34D")
#let accent-red     = rgb("#B91C1C")
#let accent-red-bg  = rgb("#FEF2F2")
#let accent-red-bd  = rgb("#FCA5A5")
#let card-bg        = rgb("#F8FAFC")
#let card-border    = rgb("#CBD5E1")
#let ink            = rgb("#0F172A")
#let muted          = rgb("#475569")

#set document(
  title: "Wisselstroomnetten — Studielijst kleine examenvragen (Deel 1)",
  author: "Tom Van Doorselaere",
)

#set page(
  paper: "a4",
  margin: (top: 1.5cm, bottom: 1.5cm, left: 1.6cm, right: 1.6cm),
)

#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 9.2pt, fill: ink, lang: "nl")
#set par(leading: 0.52em, spacing: 0.55em)
#set heading(numbering: none)

#show heading.where(level: 1): it => {
  v(0.75em, weak: true)
  block(
    width: 100%,
    inset: (bottom: 3pt),
    stroke: (bottom: 1.6pt + accent-teal),
    breakable: false,
    above: 0.65em,
    below: 0.45em,
  )[#text(fill: kul-blue, size: 11.2pt, weight: "bold")[#it.body]]
}

#let badge-urls = (
  // Wiki (NL & EN) — exacte sectie-anchors op wiki.studforum.net (live geverifieerd)
  "NL wiki":         "https://wiki.studforum.net/pub/bac2/elektromagnetisme",
  "EN wiki":         "https://wiki.studforum.net/pub/bac2/elektromagnetisme",
  "2022-01-20 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section20012022",
  "2023-01-18 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section18012023",
  "2023-01-18 EN p.2":   "https://wiki.studforum.net/_media/pub/bac2/exam_18_01.pdf#page=2",
  "2024-01-20 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section2001",
  "2024-08-22 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section2208",
  "2025-01-13 EN":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section1301",
  "2025-01-30 EN":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section3001",
  "2026-01-15 EN":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section1501",
  "2020-01-21 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section210120",
  "2020-01-11 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section110120",
  "2019-01-16 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#examen-16012019",
  "2019–2020":       "https://wiki.studforum.net/pub/bac2/elektromagnetisme#section2019",
  "2017-01-30 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#examen-30012017-roos",
  "2016-08-18 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#herexamen-18082016",
  // Studforum Cloud — directe Nextcloud bestandlinks (/f/<fileid>) & lokale H5 slides
  "Studforum Cloud / slides":          "https://cloud.studforum.net/f/791814",
  "Cloud AC Exam 15 Jan 2025 p.2":     "https://cloud.studforum.net/f/942434",
  "Cloud PDF p.1":                         "https://cloud.studforum.net/f/814862",
  "Cloud Solutions p.12":              "https://cloud.studforum.net/f/920991",
  "Cloud Solutions p.13 #5(2)":        "https://cloud.studforum.net/f/920991",
  "Cloud Solutions p.13 & p.18":       "https://cloud.studforum.net/f/920991",
  "Cloud Elektrische veiligheid.docx": "https://cloud.studforum.net/f/814852",
  "Cloud docx H4":                     "https://cloud.studforum.net/f/926701",
  "Cloud docx H5":                     "https://cloud.studforum.net/f/926701",
  "Cloud docx H5 Fig. 50":             "https://cloud.studforum.net/f/926701",
  "H5 slides p.16–17":                 "file:///C:/Users/T-07-DV/OneDrive%20-%20KU%20Leuven/bach%202/wisselstroomnetten/Electrical%20safety_k.pdf#page=16",
  "H5 slides p.22–23, p.34–37":        "file:///C:/Users/T-07-DV/OneDrive%20-%20KU%20Leuven/bach%202/wisselstroomnetten/Electrical%20safety_k.pdf#page=22",
)

#let badge(label, bg: kul-blue-light, fg: kul-blue, bd: none, url: none) = {
  let pill = box(
    fill: bg,
    stroke: if bd == none { 0.4pt + fg.lighten(60%) } else { 0.4pt + bd },
    radius: 2.5pt,
    inset: (x: 4.2pt, y: 1.6pt),
    baseline: 18%,
  )[#text(size: 6.7pt, weight: "semibold", fill: fg)[#label]]
  if url != none { link(url, pill) } else { pill }
}

#let src-badge(label)     = badge(label, bg: kul-blue-light, fg: kul-blue, url: badge-urls.at(label, default: none))
#let en-badge(label)      = badge(label, bg: accent-teal-bg, fg: accent-teal, url: badge-urls.at(label, default: none))
#let cloud-badge(label)   = badge(label, bg: rgb("#F1F5F9"), fg: rgb("#334155"), bd: card-border, url: badge-urls.at(label, default: none))
#let prof-badge(label)    = badge(label, bg: accent-amber-bg, fg: accent-amber, bd: accent-amber-bd)
#let discord-badge(label) = badge(label, bg: rgb("#EEF0FF"), fg: rgb("#404EED"), bd: rgb("#C7CBFA"))
#let FIXME(label)         = badge(label, bg: accent-red-bg, fg: accent-red, bd: accent-red-bd)

#let sq(id, badges: (), body, figure: none, fig-width: 58%, fig-caption: none) = {
  block(
    width: 100%,
    inset: (left: 10pt, top: 3pt, bottom: 5pt),
    stroke: (left: 2.4pt + kul-blue),
    above: 0.65em,
    below: 0.38em,
    breakable: false,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: (left + top, left + top),
      box(fill: kul-blue, radius: 2pt, inset: (x: 4.8pt, y: 1.6pt))[
        #text(fill: white, size: 7.4pt, weight: "bold")[#id]
      ],
      [
        #body
        #if badges.len() > 0 [
          #v(0.22em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #if figure != none [
      #v(0.36em)
      #align(center)[
        #image(figure, width: fig-width)
        #if fig-caption != none [
          #v(0.14em)
          #text(size: 7.3pt, style: "italic", fill: muted)[#fig-caption]
        ]
      ]
    ]
  ]
  v(0.12em)
  line(length: 100%, stroke: 0.4pt + rgb("#E2E8F0"))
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
    Studielijst kleine examenvragen (Deel 1)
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
  #link("https://github.com/IntelCoreI6/wisselstroom_examenvragen/issues/new?template=fout.yml&title=%5BDeel%201%20Opgave%5D%20")[Meld een issue op GitHub]

  *Oplossingen:*\
  #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel1/deel1_kleine_vragen_oplossing.pdf")[deel1_kleine_vragen_oplossing.pdf]

  *Opmerking:*\
  Work in progress — er kunnen nog fouten in staan. Download de PDF niet, want deze wordt regelmatig bijgewerkt.

  *Hoe gemaakt?*\
  Met behulp van AI zijn alle bestanden op Studforum (Nederlandse en Engelse Cloud) en de volledige wiki doorgenomen om alle examenvragen zo goed mogelijk te reconstrueren.
]

// =============================================================================
// Compacte titelkop (luchtig & overzichtelijk, zelfde stijl als oefeningen)
// =============================================================================
#text(fill: accent-teal, size: 8.2pt, weight: "semibold", tracking: 0.9pt)[
  KU LEUVEN · GROEP T · BACHELOR 2 · WISSELSTROOMNETTEN
]
#v(0.2em)
#text(fill: kul-blue, size: 19pt, weight: "bold")[
  Studielijst kleine examenvragen (Deel 1)
]
#v(0.12em)
#text(fill: muted, size: 10.5pt)[
  35 unieke vragen uit het huidige curriculum (H1–H5) + 2 relevante pre-2021 bewijzen · 1 beknopte Nederlandse formulering per vraag
]
#v(0.4em)
#line(length: 100%, stroke: 1.7pt + kul-blue)
#v(0.4em)

#text(size: 7.9pt, fill: muted)[
  *Bronlegende:* #src-badge("NL wiki") #h(4pt) #en-badge("EN wiki") #h(4pt) #cloud-badge("Studforum Cloud / slides") #h(4pt) #prof-badge("Eigen notities") #h(4pt) #discord-badge("Discord") · *Archief & originele scans:* `kleine_examenvragen_wisselstroomnetten.pdf` · *Modeloplossingen:* `oplossingen_examenvragen_wisselstroomnetten.pdf`.
]

// =============================================================================
// H1
// =============================================================================
= H1 · Wisselspanning, RMS, fasoren & oscilloscoop

#sq("Q1.1", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12")))[
  Bereken $5 cos(3t + 7 degree) + 2 sin(3t - 28 degree)$ reken uit en zet in het tijdsdomein.
]

#sq("Q1.2", badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud PDF p.1")), figure: "../assets/crops/jan18_phasor_diagram.png", fig-width: 48%, fig-caption: "Fasordiagram (Examen 2023-01-18 NL: V_m = 208 V op +25°, I_m = 5 A op −40°).")[
  Gegeven het fasordiagram met $V_m = 208$ V op $+25 degree$ en $I_m = 5$ A op $-40 degree$ *(foto-variant: $V_m = 230$ V, $I_m = 4$ A)*. Bepaal het ogenblikkelijk vermogen $p(t)$, het actief vermogen $P$ en het complex vermogen $overline(S)$.
]

#sq("Q1.3", badges: (en-badge("2025-01-13 EN"),))[
  Leg uit of de stroom voor- of na-ijlt ten opzichte van de spanning bij een ideale condensator en bij een ideale spoel.
]

#sq("Q1.4", badges: (FIXME("Heel onzeker over formulering orginele vraag moeilijk leesbaar:"), src-badge("2022-01-20 NL")), figure: "../assets/generated/q1_4_fasor.png", fig-width: 48%, fig-caption: "Voorbeeldfasor (niet uit de originele scan).")[
  Gegeven een fasor van spanning en stroom bij t=0. Is de belasting inductief/capacitief?, wat is het teken van ogenblikkelijk vermogen p(t) op t = 0 ? na welke hoek veranderd p(t) van teken? Na welk tijdstip veranderd p(t) van teken ? ]

#sq("Q1.5", badges: (prof-badge("Eigen notities p.16"),), figure: "../assets/generated/q1_5_oscilloscoop.png", fig-width: 72%, fig-caption: "Oscilloscoopbeeld (tijdbasis 2,5 ms/div): bepaal T, f, Δt, φ en welk signaal voor-ijlt.")[
  Bepaal uit onderstaande oscilloscoopgrafiek de periode $T$, de frequentie $f$ en de faseverschuiving $phi$ (in graden) tussen $v(t)$ en $i(t)$. Welk signaal ijlt voor?
]

// =============================================================================
// H2
// =============================================================================
= H2 · Enkelfasige kringen, resonantie & impedanties

#sq("Q2.1", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")), figure: "../assets/wiki/q1.jpeg", fig-width: 46%, fig-caption: "Bron: ω = 100 rad/s; parallel: 5 Ω ‖ 5j Ω; in serie met condensator C.")[
  Bepaal de capaciteit $C$ zodat onderstaande schakeling in resonantie is.
]

#sq("Q2.2", badges: (en-badge("2025-01-30 EN"),))[
  Beschrijf resonantie in wisselstroomkringen.
]

#sq("Q2.3", badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud PDF p.1")), figure: "../assets/crops/jan18_resonance_curve.png", fig-width: 54%, fig-caption: "Resonantiekromme I(ω) met piek I_r = 1 A bij ω_r = 100 rad/s.")[
  Hoe noemen we het getoonde fenomeen in onderstaande grafiek $I(omega)$, hoe heet de zone rechts van de piek, en verklaar kort het gedrag daar.
]

#sq("Q2.4", badges: (src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL")), figure: "../assets/generated/voorbeeld_resonantie.png", fig-width: 88%, fig-caption: "Voorbeeldgrafiek (niet uit de originele scan): serie-RLC-kring bij V = 10 V RMS.")[
  Leid uit onderstaande resonantiegrafiek de complexe impedantie $Z = R + j X$ af bij resonantie ($omega_r = 100$ rad/s) en bij $omega = 200$ rad/s.
]

#sq("Q2.5", badges: (en-badge("2025-01-30 EN"),))[
  Een niet-ideale spoel bestaat uit een weerstand $R = 5 Omega$ in serie met een ideale spoel $L$, aangesloten op een wisselspanningsbron van $f = 50$ Hz. De totale spanning bedraagt $20$ V en de gemeten spanning over de spoel is $10$ V. Bepaal de zelfinductiecoëfficiënt $L$.
]

#sq("Q2.6", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")))[
  Een capacitieve belasting heeft een arbeidsfactor $cos phi = 0","2588$ en een ohmse component $R = 1","34 Omega$. Bepaal de grootte en het teken van de reactantie $X$.
]

#sq("Q2.7", badges: (src-badge("2022-01-20 NL"),))[
  Geef een uitdrukking voor de zelfinductie $L$ in functie van het inductief reactief vermogen $Q_L$ (analoog aan de uitdrukking voor $C$ in functie van $Q_C$).
]

// =============================================================================
// H3
// =============================================================================
= H3 · Vermogen, arbeidsfactor ($cos phi$), condensatorbank & netwerkmethoden

#sq("Q3.1", badges: (en-badge("2025-01-30 EN"),))[
  Een eenvoudige RL-kring heeft $cos phi = 0","6$. Door een geschikte condensator parallel te schakelen wordt de arbeidsfactor opgetrokken tot $cos phi = 1$, zodat de bron geen reactief vermogen meer levert. Hoe kunnen de spoel en condensator dan toch blijven functioneren?
]

#sq("Q3.1b", badges: (prof-badge("Eigen notities p.1–2"),))[
  Waarom definiëren we reactief vermogen $Q$, ook al is het tijdsgemiddelde ervan gelijk aan nul?
]

#sq("Q3.2", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12"), prof-badge("Eigen notities p.7–8")))[
  Om de arbeidsfactor van een installatie te verbeteren wordt een condensator parallel met de bron geplaatst. Hoe bepaal je de vereiste capaciteit $C$ via $Q_C$?
]

#sq("Q3.3", badges: (src-badge("2024-01-20 NL"),))[
  Leg uit waarom het tijdsgemiddelde vermogen van een ideale condensator gelijk is aan nul.
]

#sq("Q3.4", badges: (src-badge("2022-01-20 NL"),))[
  Geef het schijnbaar vermogen van een ideale condensator. Wat is hier speciaal aan?
]

#sq("Q3.5", badges: (en-badge("2025-01-13 EN"),))[
  In een enkelfasig netwerk met gegeven bronspanning wordt de spanning $V_b$ over de lasten gezocht door eerst een willekeurige $V_b$ aan te nemen, de bijhorende bronspanning te berekenen en achteraf alle spanningen en stromen met een scalaire factor $K$ te vermenigvuldigen. Waarom hoeven de fasehoeken hierbij niet gecorrigeerd te worden?
]

#sq("Q3.6", badges: (prof-badge("Eigen notities p.5–6"),))[
  Welke veronderstelling wordt bij het Thévenin-equivalent gemaakt om de stelling van maximale actief-vermogenoverdracht toe te passen?
]

// =============================================================================
// H4
// =============================================================================
= H4 · Driefasige systemen & 2-wattmetermethode

#sq("Q4.1", badges: (en-badge("2025-01-13 EN"), prof-badge("Eigen notities p.9"), discord-badge("Discord")))[
  Wanneer is een driefasig systeem evenwichtig (gebalanceerd)? Moeten de belastingen per fase ook even groot zijn?
]

#sq("Q4.2", badges: (en-badge("2025-01-13 EN"), prof-badge("Eigen notities p.9"), discord-badge("Discord")))[
  Hoe maak je een driefasige machine, en hoe wordt de driefasige spanning van een commercieel elektriciteitsnet opgewekt?
]

#sq("Q4.3", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), prof-badge("Eigen notities p.14–15")))[
  Wat stelt de hoek $phi$ voor in $P = sqrt(3) V_L I_L cos phi$ (en in $P = 3 V_f I_f cos phi$)?
]

#sq("Q4.4", badges: (en-badge("2025-01-13 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2")))[
  Op een driefasig net zijn twee belastingen aangesloten met vermogens $(P_1, Q_1)$ en $(P_2, Q_2)$. Hoe bepaal je het totale vermogen dat door de bron wordt geleverd en de arbeidsfactor van het volledige systeem?
]

#sq("Q4.5", badges: (src-badge("2024-01-20 NL"),))[
  Gegeven de lijnspanning $V_L$, lijnstroom $I_L$ en arbeidsfactor $"PF"$ van een evenwichtig driefasig systeem: hoe bepaal je het reactief vermogen $Q$?
]

#sq("Q4.6", badges: (en-badge("2026-01-15 EN"), src-badge("2024-08-22 NL"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), cloud-badge("Cloud Solutions p.12")))[
  Kan je voor een evenwichtige driehoeksbelasting ($Delta$) de complexe impedantie $overline(Z)_Delta$ bepalen als enkel $V_L$ en $I_L$ gegeven zijn? En wat als ook het totaal actief vermogen $P$ gegeven is? Zo ja, hoe?
]

#sq("Q4.7", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H4"), prof-badge("Eigen notities p.12")))[
  Waarom loopt er geen interne circulatiestroom in een evenwichtige driefasige driehoekschakeling van bronnen?
]

#sq("Q4.8", badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud docx H4"), cloud-badge("Cloud Solutions p.12"), discord-badge("Discord")))[
  In een driefasig systeem wordt er soms over een nulgeleider gesproken. Waarom heet die zo? Waarom kan dit een verwarrende naam zijn?
]

#sq("Q4.9", badges: (src-badge("2024-01-20 NL"),), figure: "../assets/crops/jan2024_q3a_circuit.png", fig-width: 56%, fig-caption: "Originele crop uit Examen 2024-01-20 NL (vraag 3a).")[
  Gegeven een evenwichtige driefasige sterbron met $V_"an" = 115$ V en drie gelijke belastingsimpedanties $overline(Z)_L = 3 + 4j Omega$ *(voorbeeldwaarde)*. Bepaal de fasestroom $overline(I)_"ph"$.
]

#sq("Q4.10", badges: (prof-badge("Eigen notities p.10–12, p.16"), src-badge("2019–2020")))[
  Teken een driefasige sterschakeling met nulgeleider (met aanduiding van fase- en lijnspanningen en stromen) en duid op een driehoeksbelasting aan welke impedantie tussen elke lijn zit.
]

#sq("Q4.11", badges: (discord-badge("Discord"),))[
  Als je in een motor een driehoekschakeling ($Delta$) in plaats van een sterschakeling ($Y$) toepast, wat gebeurt er dan?
]

#sq("Q4.12", badges: (discord-badge("Discord"),))[
  Waarom is de 2-wattmetermethode zo spectaculair?
]

// =============================================================================
// H5
// =============================================================================
= H5 · Elektrische veiligheid

#sq("Q5.1", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")), figure: "../assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image55.png", fig-width: 56%, fig-caption: "Werkingsprincipe van een RCD / verliesstroomschakelaar.")[
  Wat is een RCD, waartegen beschermt ze, en geef enkele synoniemen (NL/EN).
]

#sq("Q5.2", badges: (en-badge("2025-01-30 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud docx H5")))[
  Wat is het verschil tussen overbelastingsstroom (overstroom) en kortsluitstroom? Welke beveiligingstoestellen beschermen hiertegen en worden beide op dezelfde manier uitgeschakeld?
]

#sq("Q5.3", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H5 Fig. 50")), figure: "../assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image53.png", fig-width: 58%, fig-caption: "MCB uitschakelkarakteristieken (curve B links, curve C rechts).")[
  Benoem de assen van onderstaande MCB-karakteristiek (automaat) en verklaar de vorm van de curve.
]

#sq("Q5.4", badges: (en-badge("2025-01-13 EN"), src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL"), cloud-badge("Cloud Solutions p.13 & p.18")))[
  Leg uit wat onderstaande twee veiligheidscurves (stroom en spanning in functie van de tijd) betekenen en wat hun verband is.
]

#block(width: 100%, breakable: false, above: 0.15em, below: 0.45em)[
  #grid(
    columns: (1.18fr, 0.82fr),
    gutter: 8pt,
    align: (center + top, center + top),
    [
      #box(stroke: 0.45pt + card-border, fill: white, radius: 2pt, inset: 3pt)[
        #image("../assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image47.jpeg", width: 100%)
      ]
      #v(0.1em)
      #text(size: 7.2pt, style: "italic", fill: muted)[Grafiek 1: tijd(stroom)]
    ],
    [
      #box(stroke: 0.45pt + card-border, fill: white, radius: 2pt, inset: 3pt)[
        #image("../assets/cloud/extracted_images/docx_Samenvatting_+_examenvragen_2024-2025_Wi/image51.png", width: 100%)
      ]
      #v(0.1em)
      #text(size: 7.2pt, style: "italic", fill: muted)[Grafiek 2: tijd(spanning).]
    ],
  )
]

#sq("Q5.5", badges: (cloud-badge("Cloud Solutions p.13 #5(2)"), cloud-badge("H5 slides p.16–17")))[
  Som de *Veilige Vijf* (*Golden rules of electric switching*) in de juiste volgorde op en leg elke stap kort uit.
]

#sq("Q5.6", badges: (cloud-badge("H5 slides p.22–23, p.34–37"), cloud-badge("Cloud Elektrische veiligheid.docx")))[
  Wat is het verschil tussen directe en indirecte aanraking, en hoe beschermt een aarding (`PE`) hiertegen?
]

// =============================================================================
// Compacte optionele sectie: relevante pre-2021 bewijzen
// =============================================================================
= Relevante pre-2021 bewijzen (optioneel, nog in H3/H4)

#sq("C1.1", badges: (src-badge("2020-01-21 NL"), src-badge("2020-01-11 NL"), src-badge("2019-01-16 NL")), figure: "../assets/wiki/schakeling_1.png", fig-width: 48%, fig-caption: "Schema 2-wattmetermethode.")[
  *2-wattmetermethode:* schets een analoge wattmeter en de aansluiting in een 3-fase schakeling, wat is het doel, bewijs $P_"tot" = P_1 + P_2$ en $Q_"tot" = sqrt(3)(P_2 - P_1)$, en zijn deze formules ook geldig bij een ongebalanceerd systeem? Leg uit.
]

#sq("C1.2", badges: (src-badge("2017-01-30 NL"), src-badge("2016-08-18 NL")))[
  *Maximale actief-vermogenoverdracht:* waarom is dit nuttig? Leid vanuit het Thévenin-equivalent af dat $P_L$ maximaal is bij $overline(Z)_L = overline(Z)_"Th"^*$ en geef $P_"max"$ bij een puur resistieve belasting.
]

#v(0.5em)
#text(size: 7.7pt, style: "italic", fill: muted)[
  *Opmerking:* verouderde pre-2021 vragen over elektronica (Wien-brug, capaciteitsvermenigvuldiger) en *Trillingen & Golven* (Young, regenboog, Maxwell/Faraday, staande golf, radar) vallen buiten het huidige curriculum en zijn bewust weggelaten — raadpleeg `kleine_examenvragen_wisselstroomnetten.pdf` voor het volledige archief.
]
