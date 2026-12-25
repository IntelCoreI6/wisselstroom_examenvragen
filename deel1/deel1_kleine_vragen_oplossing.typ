// =============================================================================
// Wisselstroomnetten — Mogelijke oplossingen (Deel 1)
// Alle berekeningen geverifieerd met Python; assumpties & ONZEKER expliciet
// KU Leuven Groep T, Bachelor 2 · Typst 0.14.2 compatibel
// =============================================================================

#let kul-blue        = rgb("#004070")
#let kul-blue-light  = rgb("#E6EFF6")
#let accent-teal     = rgb("#0F766E")
#let accent-teal-bg  = rgb("#F0FDFA")
#let accent-amber    = rgb("#B45309")
#let accent-amber-bg = rgb("#FFFBEB")
#let accent-amber-bd = rgb("#FCD34D")
#let accent-red      = rgb("#991B1B")
#let accent-red-bg   = rgb("#FEF2F2")
#let accent-red-bd   = rgb("#FCA5A5")
#let card-bg         = rgb("#F8FAFC")
#let card-border     = rgb("#CBD5E1")
#let ass-bg          = rgb("#EFF6FF")
#let ass-bd          = rgb("#93C5FD")
#let ink             = rgb("#0F172A")
#let muted           = rgb("#475569")

#set document(
  title: "Wisselstroomnetten — Mogelijke oplossingen (Deel 1)",
  author: "Tom Van Doorselaere",
)

#set page(
  paper: "a4",
  margin: (top: 1.45cm, bottom: 1.4cm, left: 1.45cm, right: 1.45cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 7.9pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        [#strong[Wisselstroomnetten] · Mogelijke oplossingen (Deel 1)],
        [KU Leuven Groep T · Bac 2],
      )
      #v(-0.45em)
      #line(length: 100%, stroke: 0.45pt + card-border)
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.45pt + card-border)
      #v(-0.35em)
      #set text(size: 7.9pt, fill: muted)
      #grid(
        columns: (1fr, auto),
        [Modeloplossingen — zie #link("https://intelcorei6.github.io/wisselstroom_examenvragen/deel1/deel1_kleine_vragen_opgave.pdf")[*deel1_kleine_vragen_opgave.pdf*] voor de opgaven],
        [Pagina #counter(page).display("1 / 1", both: true)],
      )
    ]
  },
)

#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.55pt, fill: ink, lang: "nl")
#set par(leading: 0.44em, spacing: 0.38em)
#set heading(numbering: none)

#show heading.where(level: 1): it => {
  v(0.7em, weak: true)
  block(
    width: 100%,
    inset: (bottom: 3pt),
    stroke: (bottom: 1.6pt + accent-teal),
    breakable: false,
    above: 0.6em,
    below: 0.4em,
  )[#text(fill: kul-blue, size: 11pt, weight: "bold")[#it.body]]
}

#let badge-urls = (
  // Wiki (NL & EN) — exacte sectie-anchors op wiki.studforum.net (live geverifieerd)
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
  "2017-01-30 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#examen-30012017-roos",
  "2016-08-18 NL":   "https://wiki.studforum.net/pub/bac2/elektromagnetisme#herexamen-18082016",
  // Studforum Cloud — directe Nextcloud bestandlinks (/f/<fileid>) & lokale H5 slides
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
    inset: (x: 4pt, y: 1.5pt),
    baseline: 18%,
  )[#text(size: 6.6pt, weight: "semibold", fill: fg)[#label]]
  if url != none { link(url, pill) } else { pill }
}

#let src-badge(label)     = badge(label, bg: kul-blue-light, fg: kul-blue, url: badge-urls.at(label, default: none))
#let en-badge(label)      = badge(label, bg: accent-teal-bg, fg: accent-teal, url: badge-urls.at(label, default: none))
#let cloud-badge(label)   = badge(label, bg: rgb("#F1F5F9"), fg: rgb("#334155"), bd: card-border, url: badge-urls.at(label, default: none))
#let prof-badge(label)    = badge(label, bg: accent-amber-bg, fg: accent-amber, bd: accent-amber-bd)
#let discord-badge(label) = badge(label, bg: rgb("#EEF0FF"), fg: rgb("#404EED"), bd: rgb("#C7CBFA"))
#let unsure-badge(label: "ONZEKER") = badge(label, bg: accent-red-bg, fg: accent-red, bd: accent-red-bd)

#let sol(id, title, badges: (), unsure: false, assumptions: none, body) = {
  block(
    width: 100%,
    inset: (left: 10pt, top: 3.5pt, bottom: 5.5pt),
    stroke: (left: 2.5pt + if unsure { accent-red } else { accent-teal }),
    above: 0.65em,
    below: 0.35em,
    breakable: false,
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: (left + top, left + top),
      box(fill: if unsure { accent-red } else { kul-blue }, radius: 2pt, inset: (x: 4.8pt, y: 1.6pt))[
        #text(fill: white, size: 7.4pt, weight: "bold")[#id]
      ],
      [
        #text(weight: "bold", size: 9.2pt, fill: ink)[#title]
        #if unsure [#h(4pt)#unsure-badge()]
        #if badges.len() > 0 [
          #v(0.18em)
          #badges.join(h(3pt))
        ]
      ],
    )
    #if assumptions != none [
      #v(0.28em)
      #block(
        width: 100%,
        fill: ass-bg,
        inset: (x: 7pt, y: 3.5pt),
        radius: 2pt,
      )[#text(size: 8pt, fill: rgb("#1E3A8A"))[*Assumpties:* #assumptions]]
    ]
    #v(0.28em)
    #body
  ]
  v(0.1em)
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
    Mogelijke oplossingen — kleine examenvragen (Deel 1)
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
// Titelkop (luchtig & overzichtelijk, zelfde stijl als oefeningen)
// =============================================================================
#text(fill: accent-teal, size: 8.2pt, weight: "semibold", tracking: 0.9pt)[
  KU LEUVEN · GROEP T · BACHELOR 2 · WISSELSTROOMNETTEN
]
#v(0.2em)
#text(fill: kul-blue, size: 19pt, weight: "bold")[
  Mogelijke oplossingen — kleine examenvragen (Deel 1)
]
#v(0.12em)
#text(fill: muted, size: 10.2pt)[
  Uitgewerkte modelantwoorden voor Q1.1–Q5.6 (incl. Q4.11–Q4.12) + C1.1–C1.2 · Assumpties & ONZEKER expliciet gemarkeerd
]
#v(0.4em)
#line(length: 100%, stroke: 1.7pt + kul-blue)
#v(0.4em)

#block(
  width: 100%,
  fill: accent-amber-bg,
  stroke: (left: 2.5pt + accent-amber, rest: 0.4pt + accent-amber-bd),
  inset: (x: 8pt, y: 5pt),
  below: 0.55em,
)[
  #text(size: 8pt)[
    *Gebruik:* *`Assumpties:`* geeft aan waar extra waarden of conventies zijn ingevoerd omdat de originele examenvraag ze niet expliciet vermeldde. #unsure-badge() markeert vragen waarvan de originele bron deels onleesbaar, onvolledig of interpretatiegevoelig is — lees daar steeds *wat wel zeker is* vs. *wat onzeker blijft*. #discord-badge("Discord") = vragen/antwoorden afkomstig van Discord; #prof-badge("Eigen notities p.…") = handgeschreven PDF `examenvragen wisselstroomnetten.pdf`.
  ]
]

// =============================================================================
// H1
// =============================================================================
= H1 · Wisselspanning, RMS, fasoren & oscilloscoop

#sol("Q1.1", "Som van sinus en cosinus via fasordomein", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12")))[
  Zet beide termen om naar *cosinusreferentie* met $sin(alpha) = cos(alpha - 90 degree)$ ($omega = 3$ rad/s):
  $ 5 cos(3t + 7 degree) + 2 sin(3t - 28 degree) = 5 cos(3t + 7 degree) + 2 cos(3t - 118 degree) $
  In amplitude-fasorvorm (beide zelfde $omega$):
  $ overline(X)_1 = 5 angle 7 degree = 4","9627 + 0","6093 j, quad overline(X)_2 = 2 angle (-118 degree) = -0","9389 - 1","7659 j $
  $ overline(X)_"tot" = overline(X)_1 + overline(X)_2 = 4","0238 - 1","1565 j = 4","1867 angle (-16","04 degree) $
  *Resultaat in het tijdsdomein:* $x(t) = bold(4","19 cos(3t - 16","04 degree))$.
]

#sol(
  "Q1.2",
  "Ogenblikkelijk, actief en complex vermogen uit fasordiagram",
  badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud PDF p.1")),
  assumptions: [Hoekfrequentie $omega$ is niet gegeven, dus $p(t)$ blijft in functie van $omega t$. Hoofdvariant: $V_m = 208$ V op $+25 degree$, $I_m = 5$ A op $-40 degree$ (verbruikersreferentie).],
)[
  RMS-waarden: $V = 208 / sqrt(2) = 147","08$ V, $I = 5 / sqrt(2) = 3","536$ A. Faseverschuiving: $phi = theta_V - theta_I = 25 degree - (-40 degree) = 65 degree$ (inductief).
  - *Complex vermogen (let op complex toegevoegde!):*
    $ overline(S) = overline(V) dot overline(I)^* = (147","08 angle 25 degree)(3","536 angle (+40 degree)) = bold(520 angle 65 degree) "VA" = bold(219","76 + 471","28 j) "VA" $
  - *Actief vermogen:* $P = "Re"(overline(S)) = V I cos 65 degree = bold(219","76 "W")$ (reactief: $Q = 471","28$ var).
  - *Ogenblikkelijk vermogen:*
    $ p(t) = (V_m I_m)/2 [cos(theta_V - theta_I) + cos(2 omega t + theta_V + theta_I)] = bold(219","76 + 520 cos(2 omega t - 15 degree)) "W" $
  - *Foto-variant ($V_m = 230$ V, $I_m = 4$ A):* $|S| = 460$ VA, $P = 194","40$ W, $Q = 416","90$ var.
]

#sol(
  "Q1.3",
  "Voor- of na-ijlen van stroom t.o.v. spanning (C en L)",
  badges: (en-badge("2025-01-13 EN"),),
  unsure: true,
  assumptions: [De exacte vraagstelling ging verloren (*„Forgot exactly”* in wikiverslag); we geven de volledige standaardregel.],
)[
  - *Wat zeker is:* bij een ideale *condensator* ($overline(Z)_C = -j / (omega C)$) *ijlt de stroom $90 degree$ voor* op de spanning ($i = C (d v) / (d t)$). Bij een ideale *spoel* ($overline(Z)_L = j omega L$) *ijlt de stroom $90 degree$ na* op de spanning ($v = L (d i) / (d t)$). Ezelsbruggetje: *CIVIL* (of *ELI the ICE man*).
  - *Wat onzeker is:* mogelijk werd een specifieke RL- of RC-kring of de hoek t.o.v. $V$ gevraagd (bv. $0 degree < phi < 90 degree$ i.p.v. exact $90 degree$).
]

#sol(
  "Q1.4",
  [Fasordiagram: belastingtype, teken van $p(0)$, hoek & tijdstip],
  badges: (src-badge("2022-01-20 NL"),),
  unsure: true,
  assumptions: [Gebaseerd op de voorbeeldfasor ($underline(V) = V angle 0 degree$, $underline(I) = I angle (-35 degree)$, dus $phi = 35 degree$) met standaard *cosinusreferentie*. Voor het exacte tijdstip is de frequentie $f$ (of $omega$) nodig (bv. $f = 50 "Hz"$).],
)[
  - *1. Inductief of capacitief?* *Inductief*, omdat de stroom $underline(I)$ *$35 degree$ na-ijlt* op de spanning $underline(V)$ (in de voorbeeldfasor staat $underline(I)$ kloksgewijs onder $underline(V)$).
  - *2. Teken van $p(t)$ op $t = 0$:*
    - $v(0) = V_m cos(0 degree) = +V_m > 0$ en $i(0) = I_m cos(-35 degree) = +0","819 I_m > 0$.
    - Dus *$p(0) = v(0) dot i(0) > 0$ (positief)*.
  - *3. Na welke hoek verandert $p(t)$ van teken?* Telkens wanneer *$v(t) = 0$* of *$i(t) = 0$* (4× per periode):
    - De *eerste* tekenwissel vanaf $t = 0$ gebeurt bij *$omega t = 90 degree$* (of $pi / 2 " rad"$), waar $v(t) = 0$ wordt.
    - De volgende tekenwissels liggen bij *$125 degree, 270 degree, 305 degree$* (negatief vermogen in $(90 degree, 125 degree)$ en $(270 degree, 305 degree)$).
  - *4. Na welk tijdstip verandert $p(t)$ van teken?*
    - Algemeen: *$t = theta / omega = theta / (360 degree dot f)$* (dus eerste keer na $t_1 = 90 degree / (360 degree dot f) = 1 / (4 f) = T / 4$).
    - *Voorbeeld bij $f = 50 "Hz"$ ($T = 20 "ms"$):* eerste tekenwissel op *$t_1 = 5 "ms"$*, daarna op *$6","94 "ms"$*, *$15 "ms"$* en *$16","94 "ms"$*.
]

#sol("Q1.5", "Faseverschuiving aflezen op een oscilloscoopgrafiek", badges: (prof-badge("Eigen notities p.16"),))[
  - *Periode & frequentie:* één volledige periode duurt *$T = 8 " hokjes" times 2","5 "ms/div" = bold(20 "ms")$*, dus *$f = 1 / T = bold(50 "Hz")$*.
  - *Tijdsverschil:* de stijgende nuldoorgang van $i(t)$ ligt *$Delta t = 1 " hokje" = bold(2","5 "ms")$* rechts van die van $v(t)$.
  - *Faseverschuiving:* $phi = (Delta t) / T dot 360 degree = 1 / 8 dot 360 degree = bold(45 degree)$ *(of $pi / 4 " rad"$)*.
  - *Voor- of na-ijlen:* *$v(t)$* bereikt zijn nuldoorgang/piek *eerst* (meest links), dus *$v(t)$ ijlt $45 degree$ voor* op $i(t)$ (*inductief karakter*).
]

// =============================================================================
// H2
// =============================================================================
= H2 · Enkelfasige kringen, resonantie & impedanties

#sol("Q2.1", "Capaciteit C bepalen voor resonantie", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")))[
  Bereken eerst de parallelle impedantie van $R = 5 Omega$ en $overline(Z)_L = 5 j Omega$ (bij $omega = 100$ rad/s is $omega L = 5 Omega$):
  $ overline(Z)_(R parallel L) = (5 dot 5 j) / (5 + 5 j) = (25 j (5 - 5 j)) / (25 + 25) = (125 + 125 j) / 50 = 2","5 + 2","5 j Omega $
  Voeg de seriecondensator toe: $overline(Z)_"tot" = 2","5 + j (2","5 - 1 / (omega C))$.
  *Resonantievoorwaarde:* $"Im"(overline(Z)_"tot") = 0 arrow.r.double X_C = -2","5 Omega$:
  $ 1 / (omega C) = 2","5 arrow.r.double C = 1 / (100 dot 2","5) = bold(0","004 "F" = 4 "mF" = 4000 mu"F") $
]

#sol("Q2.2", "Beschrijf resonantie in AC-kringen", badges: (en-badge("2025-01-30 EN"),))[
  Resonantie treedt op in een RLC-netwerk bij de resonantiefrequentie $omega_r = 1 / sqrt(L C)$ waarbij het inductieve en capacitieve effect elkaar exact opheffen:
  - *Voorwaarde:* $"Im"(overline(Z)_"tot") = 0$ (of $"Im"(overline(Y)_"tot") = 0$). De totale impedantie/admittantie is *zuiver reëel*.
  - *Fasehoek & arbeidsfactor:* $V$ en $I$ zijn in fase ($phi = 0 degree$), dus $cos phi = 1$ en het netto reactief vermogen uit de bron is $Q_"tot" = 0$.
  - *Energie:* de magnetische energie van de spoel en de elektrische energie van de condensator wisselen elkaar intern af.
  - *Serie- vs. parallelresonantie:* bij *serieresonantie* is $|Z|$ *minimaal* ($= R$) en de stroom $|I|$ *maximaal*; bij *parallelresonantie* is $|Z|$ *maximaal* en de bronstroom $|I|$ *minimaal*.
]

#sol("Q2.3", "Resonantiekromme I(ω): fenomeen & zone rechts van de piek", badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud PDF p.1")))[
  - *Fenomeen:* *serieresonantie*. Bij $omega = omega_r = 100$ rad/s heffen $X_L = omega L$ en $X_C = 1/(omega C)$ elkaar op, zodat de impedantie minimaal wordt ($|Z| = R$) en de stroom zijn piek bereikt ($I_r = 1$ A).
  - *Zone rechts van de piek ($omega > omega_r$):* de *inductieve zone* (inductief gedrag). Omdat $omega$ groot is, domineert $X_L = omega L$ over $X_C = 1/(omega C)$: $X_L > X_C$, de impedantie stijgt weer, de stroom daalt en *ijlt na* op de spanning.
]

#sol(
  "Q2.4",
  "Impedantie Z = R + jX afleiden uit resonantiegrafiek",
  badges: (src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL")),
  unsure: true,
  assumptions: [De originele examenscans bevatten geen grafiek. De getallen hieronder komen uit de gegenereerde *voorbeeldgrafiek* ($V = 10$ V RMS, $R = 10 Omega$, $L = 100$ mH, $C = 1$ mF).],
)[
  - *Algemene afleesmethode (altijd geldig):*
    + Bij de *piek* van $I(omega)$ (of het *minimum* van $|Z(omega)|$) geldt $X = 0$, dus *$R = |Z(omega_r)| = V / I_r$*.
    + Bij een andere frequentie $omega$ lees je $|Z(omega)| = V / I(omega)$ af. Dan is $|X| = sqrt(|Z|^2 - R^2)$.
    + Het *teken* volgt uit de ligging t.o.v. $omega_r$: *links* ($omega < omega_r$) is capacitief ($X < 0$), *rechts* ($omega > omega_r$) is inductief ($X > 0$).
  - *Uitwerking op de voorbeeldgrafiek:*
    - Bij $omega_r = 100$ rad/s: $I_r = 1","0$ A $arrow.r.double R = (10) / (1","0) = bold(10 Omega)$, $X = 0 arrow.r.double bold(overline(Z) = 10 + 0 j Omega)$.
    - Bij $omega = 200$ rad/s (rechts = inductief): $|Z| = 18","03 Omega$ $arrow.r.double X = +sqrt(18","03^2 - 10^2) = +15 Omega arrow.r.double bold(overline(Z) = 10 + 15 j Omega)$.
]

#sol(
  "Q2.5",
  "Niet-ideale spoel: zelfinductie L bepalen",
  badges: (en-badge("2025-01-30 EN"),),
  assumptions: [De bron vermeldde geen frequentie; conform opdracht wordt *$f = 50$ Hz* ($omega = 2 pi dot 50 = 314","16$ rad/s) aangenomen. De spoel wordt gemodelleerd als ideale $L$ in serie met $R = 5 Omega$.],
)[
  *Valstrik:* tel spanningen *niet* scalair op ($V_R != 20 - 10$ V), maar vectorieel ($V_R perp V_L$):
  $ V_R = sqrt(V_"tot"^2 - V_L^2) = sqrt(20^2 - 10^2) = sqrt(300) = 17","32 "V" $
  $ I = V_R / R = (17","32) / 5 = 3","464 "A", quad X_L = V_L / I = (10) / (3","464) = 2","887 Omega $
  $ L = X_L / (2 pi f) = (2","887) / (2 pi dot 50) = bold(9","19 "mH") quad (= 0","00919 "H") $
  *(Controle: $phi = arctan(X_L/R) = 30","0 degree$, $sqrt(V_R^2 + V_L^2) = 20","0$ V.)*
]

#sol("Q2.6", "Reactantie X en teken uit cos φ en R", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")))[
  - *Hoofdvraag (2026-01-15 EN, capacitief):*
    $ phi = arccos(0","2588) = 75","00 degree, quad |Z| = R / (cos phi) = (1","34) / (0","2588) = 5","18 Omega $
    Omdat de belasting *capacitief* is, is de reactantie *negatief*:
    $ X = -R tan(75","00 degree) = bold(-5","00 Omega) quad ("teken: negatief, capacitief") $
  - *Cloud-variant (inductief, $R = 1","35 Omega$, $"PF" = 0","2833$):* $phi = 73","54 degree arrow.r.double X = +R tan phi = bold(+4","57 Omega)$ *(positief, inductief)*.
]

#sol("Q2.7", [Uitdrukking voor $L$ in functie van $Q_L$], badges: (src-badge("2022-01-20 NL"),))[
  Voor een ideale spoel over een spanning $V$ geldt $Q_L = V^2 / X_L = V^2 / (omega L)$. Omvormen naar $L$:
  $ bold(L = V^2 / (omega Q_L)) $
  *(Ter vergelijking: voor een condensator geldt $Q_C = V^2 omega C arrow.r.double C = abs(Q_C) / (V^2 omega)$.)*
]

// =============================================================================
// H3
// =============================================================================
= H3 · Vermogen, arbeidsfactor ($cos phi$), condensatorbank & netwerkmethoden

#sol("Q3.1", "Paradox van reactief vermogen bij PF = 1", badges: (en-badge("2025-01-30 EN"), prof-badge("Eigen notities p.1–2")))[
  - *Waarom blijven $L$ en $C$ werken?* Spoel en condensator *verbruiken* geen netto energie: ze slaan energie tijdelijk op (in respectievelijk het magnetisch veld $1/2 L i^2$ en elektrisch veld $1/2 C v^2$) en geven die een kwartperiode later weer *terug af*. Wanneer $Q_C = -Q_L$, pendelt de reactieve energie rechtstreeks heen en weer tussen de parallelle condensator en de spoel, zonder via de bron te hoeven gaan. De bron levert enkel nog het actieve vermogen $P$ (plus eventuele koper-/energieverliezen).
  - *Waarom is gemiddeld reactief vermogen niet nuttig?* Het tijdsgemiddelde van het reactief ogenblikkelijk vermogen is *altijd nul* ($P_"in" = P_"out"$ bij ideale componenten). Daarom definieert men $Q = V I sin phi$ (in var) als maat voor de *amplitude* van die heen-en-weergaande energiestroom, want die zorgt wel voor grotere stroomsterkte en dus extra leidingverliezen ($I^2 R$).
]

#sol("Q3.2", "Capaciteit C bepalen bij parallelcompensatie", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud Solutions p.12"), prof-badge("Eigen notities p.7–8")))[
  De netspanning $V$ en het actief vermogen $P$ blijven constant ($V_1 = V_2$, $P_1 = P_2$). Uit de vermogensdriehoek volgt:
  $ Q_1 = P tan|phi_1|, quad Q_2 = P tan|phi_2|, quad |Q_C| = Q_1 - Q_2 = P (tan|phi_1| - tan|phi_2|) $
  Met $I_C = abs(Q_C)/V = V omega C$ vind je:
  $ bold(C = abs(Q_C) / (V^2 omega) = (P (tan|phi_1| - tan|phi_2|)) / (V^2 omega)) $
]

#sol("Q3.3", "Tijdsgemiddelde vermogen ideale condensator is nul", badges: (src-badge("2024-01-20 NL"),))[
  Bij een ideale condensator is $phi = -90 degree$, dus $cos phi = 0$. Het ogenblikkelijk vermogen is:
  $ p(t) = v(t) i(t) = V I cos(-90 degree) + V I cos(2 omega t + theta_V + theta_I) = V I cos(2 omega t + theta_V + theta_I) $
  Het gemiddelde van een zuivere cosinus over een volledige periode is nul: $P = 1/T integral_0^T p(t) d t = bold(0 "W")$. (Fysisch: het opladen en ontladen van het elektrisch veld heffen elkaar per periode exact op.)
]

#sol("Q3.4", "Schijnbaar vermogen van een ideale condensator", badges: (src-badge("2022-01-20 NL"),))[
  $ S = V I = V^2 / X_C = V^2 omega C = |Q_C| quad ("met " overline(S) = -j Q_C) $
  *Wat is hier speciaal aan?* Omdat $P = 0$, valt het schijnbaar vermogen volledig samen met (de grootte van) het reactief vermogen: $|overline(S)| = |Q_C|$, en $overline(S)$ is *zuiver negatief imaginair*.
]

#sol("Q3.5", "Schalingsmethode (K-factor): waarom geen hoekcorrectie?", badges: (en-badge("2025-01-13 EN"),))[
  Een AC-netwerk met vaste frequentie en lineaire impedanties is *lineair en tijdsinvariant*. Als je elke spanning en stroom vermenigvuldigt met dezelfde *reële positieve scalair* $K$, veranderen enkel de *groottes* (amplitudes); alle *onderlinge faseverschuivingen* tussen spanningen en stromen blijven identiek. (Enkel wanneer je een vaste hoek voor de bronspanning als absolute referentie wilt, schuif je alle hoeken samen met dezelfde constante offset mee — dat verandert niets aan het fasordiagram.)
]

#sol("Q3.6", "Maximale actief-vermogenoverdracht: veronderstelling bij Thévenin", badges: (prof-badge("Eigen notities p.5–6"),))[
  Men veronderstelt dat het netwerk gezien vanaf de klemmen $A$–$B$ een *lineair netwerk* is (en dus te vervangen is door één Thévenin-equivalent: een ideale bron $overline(V)_"Th"$ in serie met een vaste bronimpedantie $overline(Z)_"Th"$), én dat de belastingimpedantie $overline(Z)_L$ *vrij instelbaar* is (zowel $R_L$ als $X_L$).
]

// =============================================================================
// H4
// =============================================================================
= H4 · Driefasige systemen & 2-wattmetermethode

#sol("Q4.1", "Definitie evenwichtig driefasig systeem", badges: (en-badge("2025-01-13 EN"), prof-badge("Eigen notities p.9"), discord-badge("Discord")))[
  - *Symmetrische bron:* drie identieke windingen met *gelijke RMS-spanning* per fase en telkens *$120 degree$ faseverschuiving*, zodat op elk ogenblik $v_1(t) + v_2(t) + v_3(t) = 0$.
  - *Evenwichtige belasting:* *ja*, de belastingen per fase moeten ook even groot zijn — sterker nog, de drie complexe impedanties moeten *exact identiek* zijn ($overline(Z)_1 = overline(Z)_2 = overline(Z)_3$, dus gelijk in *grootte én fasehoek*). Dan geldt ook $i_1(t) + i_2(t) + i_3(t) = 0$.
]

#sol("Q4.2", "Opwekking & bouw van een driefasige machine", badges: (en-badge("2025-01-13 EN"), prof-badge("Eigen notities p.9"), discord-badge("Discord")))[
  In een driefasige machine/synchrone generator liggen drie *identieke windingen* ruimtelijk *$120 degree$ verschoven* op de stator. Een draaiend magneetveld (rotor) induceert in elke winding dezelfde maximale spanning ($V_"max"$), maar telkens met een tijdverschuiving van $1/3 T$ ($120 degree$ faseverschil).
]

#sol("Q4.3", [Betekenis van $phi$ in $P = sqrt(3) V_L I_L cos phi$], badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), prof-badge("Eigen notities p.14–15")))[
  In zowel $P = 3 V_f I_f cos phi$ als $P = sqrt(3) V_L I_L cos phi$ *(enkel voor evenwichtige belasting)* is $phi$ *de fasehoek tussen de fasespanning en de fasestroom* — dus *niet* de hoek tussen lijnspanning en lijnstroom! Voor een evenwichtige belasting is dat gelijk aan $phi_Z$ (de fasehoek van één belastingsimpedantie).
  *Uitzondering (prof p.15):* enkel bij de *2-wattmetermethode* (waar de wattmeter zelf een lijnspanning en een lijnstroom meet) geldt $phi != phi_Z$.
]

#sol("Q4.4", "Twee 3-fase belastingen: totaal vermogen & arbeidsfactor", badges: (en-badge("2025-01-13 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2")))[
  Op basis van *behoud van actief en reactief vermogen*:
  $ P_"tot" = P_1 + P_2, quad Q_"tot" = Q_1 + Q_2 quad ("let op teken: + inductief, − capacitief!") $
  $ S_"tot" = sqrt(P_"tot"^2 + Q_"tot"^2), quad bold(cos phi_"tot" = P_"tot" / S_"tot" = (P_1 + P_2) / sqrt((P_1 + P_2)^2 + (Q_1 + Q_2)^2)) $
  *(Belangrijk: arbeidsfactoren $cos phi_1$ en $cos phi_2$ mag je nooit optellen of middelen!)*
]

#sol(
  "Q4.5",
  [Reactief vermogen $Q$ uit $V_L, I_L$ en PF],
  badges: (src-badge("2024-01-20 NL"),),
  assumptions: [Evenwichtig 3-fasig systeem. Omdat niet gegeven is of de belasting inductief of capacitief is, is enkel de *grootte* $|Q|$ eenduidig bepaald.],
)[
  $ |Q| = sqrt(3) V_L I_L sin(arccos("PF")) = bold(sqrt(3) V_L I_L sqrt(1 - "PF"^2)) $
  *Teken:* $Q > 0$ bij inductieve belasting, $Q < 0$ bij capacitieve belasting.
]

#sol("Q4.6", [Complexe impedantie $Z_Delta$ uit $V_L, I_L$ (en $P$)], badges: (en-badge("2026-01-15 EN"), src-badge("2024-08-22 NL"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2"), cloud-badge("Cloud Solutions p.12")))[
  - *Enkel $V_L$ en $I_L$ gegeven:* *neen.* Je kent enkel de *grootte* $|overline(Z)_Delta| = V_f / I_f = V_L / (I_L / sqrt(3)) = sqrt(3) V_L / I_L$, maar *niet* de fasehoek $phi_Z$.
  - *Met ook totaal vermogen $P$ gegeven:* *deels ja* — je vindt $|phi_Z|$ via $cos phi_Z = P / (sqrt(3) V_L I_L)$, dus $R = |Z_Delta| cos phi_Z$ en $|X| = |Z_Delta| sin phi_Z$. *Maar:* zonder vermelding *inductief vs. capacitief* blijft het teken van $X$ ($plus.minus j|X|$) onbepaald!
]

#sol("Q4.7", "Geen interne circulatiestroom in driehoekschakeling van bronnen", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H4"), prof-badge("Eigen notities p.12")))[
  Pas de spanningswet van Kirchhoff (KVL) toe rond de gesloten driehoeklus: de som van de drie bronspanningen in een evenwichtig systeem is op elk moment nul:
  $ overline(V)_1 + overline(V)_2 + overline(V)_3 = 0 $
  Er is dus geen netto drijvende spanning in de lus, zodat de interne circulatiestroom nul is.
]

#sol("Q4.8", "Waarom kan de naam 'nulgeleider' misleidend zijn?", badges: (src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud docx H4"), cloud-badge("Cloud Solutions p.12"), discord-badge("Discord")))[
  - *Waarom zo genoemd?* Bij een *evenwichtige* sterbelasting zijn de drie fasestromen gelijk en $120 degree$ verschoven, zodat hun vectorsom exact nul is: $overline(I)_N = overline(I)_1 + overline(I)_2 + overline(I)_3 = 0$ A.
  - *Waarom misleidend?* Bij een *onevenwichtige* belasting (de praktijk!) heft de som elkaar niet op en vloeit er *wel degelijk stroom* door de nulgeleider ($overline(I)_N != 0$ A) — ze is bovendien *niet* hetzelfde als de aardingsgeleider (`PE`) en kan onder bepaalde foutcondities (bv. onderbreking) gevaarlijke spanning voeren.
]

#sol(
  "Q4.9",
  [Fasestroom $I_"ph"$ in Y-schakeling (voorbeeldwaarde $Z_L$)],
  badges: (src-badge("2024-01-20 NL"),),
  assumptions: [De originele scan schreef *„$Z_L$ ook gegeven”* zonder getalwaarde. Gebruikte *voorbeeldwaarde*: $overline(Z)_L = 3 + 4 j Omega = 5 angle 53","13 degree Omega$. Y-schakeling (zoals op schets) en $overline(V)_"an"$ als referentie ($0 degree$), rechtsdraaiend systeem ($A arrow.r B arrow.r C$).],
)[
  $ overline(I)_a = overline(V)_"an" / overline(Z)_L = (115 angle 0 degree) / (5 angle 53","13 degree) = bold(23","0 angle (-53","13 degree) "A") = bold(13","8 - 18","4 j "A") $
  In het evenwichtige systeem zijn de overige twee fasestromen telkens $120 degree$ verschoven:
  $ overline(I)_b = 23","0 angle (-173","13 degree) "A", quad overline(I)_c = 23","0 angle (+66","87 degree) "A" $
]

#sol("Q4.10", "Tekenopgaven H4 (sterschakeling & driehoeksbelasting)", badges: (prof-badge("Eigen notities p.10–12, p.16"),))[
  - *Sterschakeling (H4 slide 9):* drie bronnen/lasten met gemeenschappelijk sterpunt $N$–$N'$ en blauwe nulgeleider, lijndraden $L_1, L_2, L_3$, fasespanningen $overline(V)_1, overline(V)_2, overline(V)_3$ (naar $N$), lijnspanningen $overline(V)_12 = overline(V)_1 - overline(V)_2$, $overline(V)_23$, $overline(V)_31$ (conventie: vector $B arrow.r A$), lijnstromen $I_L = I_f$.
  - *Driehoeksbelasting (H4 slide 15):* impedanties *tussen* de lijnen: $Z_1$ tussen $L_1$ en $L_2$, $Z_2$ tussen $L_2$ en $L_3$, $Z_3$ tussen $L_1$ en $L_3$. ($V_L = V_f$, $I_L = sqrt(3) I_f$.)
]

#sol(
  "Q4.11",
  [Driehoekschakeling ($Delta$) i.p.v. sterschakeling ($Y$) in een motor],
  badges: (discord-badge("Discord"),),
  assumptions: [Dezelfde lijnspanning $V_L$ en dezelfde fase-impedantie $overline(Z)_f$ (dezelfde drie motorwikkelingen).],
)[
  Zowel de *lijnstroom* als het *totaal vermogen* ($P$, $Q$ en $S$) worden *3 keer groter*:
  - *In ster ($Y$):* $V_(f,Y) = V_L / sqrt(3)$, dus $I_(L,Y) = I_(f,Y) = V_L / (sqrt(3) abs(Z_f))$ en $P_Y = 3 (V_L / sqrt(3))^2 / abs(Z_f) cos phi = (V_L^2 / abs(Z_f)) cos phi$.
  - *In driehoek ($Delta$):* $V_(f,Delta) = V_L = sqrt(3) V_(f,Y)$, dus $I_(f,Delta) = V_L / abs(Z_f)$ en $I_(L,Delta) = sqrt(3) I_(f,Delta) = (sqrt(3) V_L) / abs(Z_f) = bold(3 I_(L,Y))$.
  - *Vermogen:* $P_Delta = sqrt(3) V_L I_(L,Delta) cos phi = sqrt(3) V_L (3 I_(L,Y)) cos phi = bold(3 P_Y)$ *(en analoog $Q_Delta = 3 Q_Y$, $S_Delta = 3 S_Y$)*.
]

#sol("Q4.12", "Waarom is de 2-wattmetermethode zo spectaculair?", badges: (discord-badge("Discord"),))[
  - Je kunt het *totale driefasige actieve vermogen* meten met slechts *2 wattmeters* in plaats van 3.
  - De afzonderlijke uitlezingen $P_1$ en $P_2$ komen *niet* overeen met het fysisch vermogen van één aparte fase — één meter kan bij $phi > 60 degree$ zelfs *negatief* uitlezen!
  - Toch is hun som *$P_1 + P_2$* altijd *exact* gelijk aan het totale actieve vermogen $P_"tot"$, *ook bij een ongebalanceerde belasting*, zolang er geen nulgeleider is ($overline(I)_a + overline(I)_b + overline(I)_c = 0$).
]

// =============================================================================
// H5
// =============================================================================
= H5 · Elektrische veiligheid

#sol("Q5.1", "RCD (verliesstroomschakelaar): werking & synoniemen", badges: (en-badge("2026-01-15 EN"), cloud-badge("Cloud AC Exam 15 Jan 2025 p.2")))[
  - *Wat is het?* Een differentieel-/aardlekschakelaar die via een sommatiestroomtransformator continu vergelijkt of de heengaande stroom ($L$) gelijk is aan de terugkerende stroom ($N$). Bij een verschil (lekstroom $> I_(Delta n)$, typisch $30$ mA voor personen / $300$ mA voor brand) schakelt ze het circuit razendsnel uit.
  - *Beschermt tegen:* *elektrocutie / elektrische schok* (indirecte aanraking, en aanvullend directe aanraking bij $30$ mA) en *brandgevaar* door lekstromen naar aarde. *(Beschermt niet tegen overbelasting of kortsluiting tussen $L$ en $N$!)*
  - *Synoniemen:* *NL:* verliesstroomschakelaar, aardlekschakelaar, differentieelschakelaar · *EN:* Residual Current Device (RCD), Ground Fault Circuit Interrupter (GFCI), Earth Leakage Circuit Breaker (ELCB).
]

#sol("Q5.2", "Overbelasting (overstroom) vs. kortsluiting", badges: (en-badge("2025-01-30 EN"), src-badge("2023-01-18 NL"), en-badge("2023-01-18 EN p.2"), cloud-badge("Cloud docx H5")))[
  - *Verschil:* bij *overbelasting* loopt er een iets te hoge stroom ($I > I_n$, typisch $1","1$–$5 times I_n$) over een *normaal* belastingpad (bv. te veel toestellen tegelijk) $arrow.r$ geleidelijke opwarming. Bij *kortsluiting* ontstaat een rechtstreekse laagohmige verbinding (bv. $L$–$N$ of $L$–$L$) $arrow.r$ extreem hoge stroom (honderden tot duizenden A) in milliseconden.
  - *Beveiligingstoestellen:* *automaat (MCB)* of *smeltzekering (fuse)*.
  - *Zelfde uitschakelmechanisme?* *Neen* (in een MCB): overbelasting wordt *traag thermisch* uitgeschakeld (bimetaal warmt op en buigt door); kortsluiting wordt *ogenblikkelijk elektromagnetisch* uitgeschakeld (solenoïde klapt het contact open in $< 10$–$20$ ms).
]

#sol("Q5.3", "MCB-karakteristiek: assen & verklaring vorm", badges: (src-badge("2024-08-22 NL"), cloud-badge("Cloud docx H5 Fig. 50")))[
  - *Assen (dubbel-logaritmisch):* horizontale x-as = genormaliseerde stroom *$I / I_n$* *(let op: in de Cloud-docx stond foutief `V`!)*; verticale y-as = uitschakeltijd *$t$ (s)*.
  - *Vormverklaring:*
    - *Linkerdeel (gebogen band):* *thermische zone* (bimetaal). Hoe groter de overstroom, hoe sneller het bimetaal opwarmt en uitschakelt (invers verband tussen $I$ en $t$).
    - *Rechterdeel (verticale sprong + bijna vlakke onderband):* *magnetische zone*. Boven een vaste drempel (curve B: $3$–$5 times I_n$, curve C: $5$–$10 times I_n$) spreekt de magneetspoel *instant* aan ($approx 0","01$ s) om kortsluitingen direct af te schakelen.
    - De *twee lijnen* begrenzen de fabricagetolerantieband (tussen *zeker niet uitschakelen* en *zeker uitschakelen*).
]

#sol(
  "Q5.4",
  "IEC 60479-1 stroom-tijd & BB1/BB2/BB3 aanraakspanning-tijd",
  badges: (en-badge("2025-01-13 EN"), src-badge("2024-01-20 NL"), src-badge("2022-01-20 NL"), cloud-badge("Cloud Solutions p.13 & p.18")),
  unsure: true,
  assumptions: [Exacte examengrafieken hadden soms geen bijschrift; drempelwaarden volgen de standaard IEC 60479-1 (15–100 Hz, linkerhand naar voeten) en AREI-grenzen.],
)[
  - *Stroom-tijdcurve (IEC 60479-1):* toont fysiologische effecten van wisselstroom $I_b$ (mA) vs. blootstellingsduur $t$ (ms): `AC-1` ($< 0","5$ mA, nauwelijks voelbaar), `AC-2` (voelbaar, geen blijvende schade), `AC-3` (spiercontracties, ademhalingsmoeilijkheden), `AC-4` (kans op ventrikelfibrillatie / dodelijk: `4.1` $< 5\%$, `4.2` $approx 5$–$50\%$, `4.3` $> 50\%$).
  - *Aanraakspanning-tijdcurve (BB1/BB2/BB3):* maximaal toelaatbare aanraakspanning $V_"eff"$ (V) vs. tijd $t$ (s) afhankelijk van de omgeving: `BB1` (droog: $50$ V AC), `BB2` (vochtig: $25$ V AC), `BB3` (ondergedompeld: $12$ V AC).
  - *Verband:* beide curves zijn gekoppeld via de wet van Ohm en de *lichaamsimpedantie* $Z_B$: $U_B = I_B dot Z_B$. In vochtige ruimtes daalt $Z_B$ sterk, zodat bij dezelfde veilige stroomgrens een *lagere* aanraakspanning nog veilig is.
]

#sol("Q5.5", "De Veilige Vijf (Golden rules of electric switching)", badges: (cloud-badge("Cloud Solutions p.13 #5(2)"), cloud-badge("H5 slides p.16–17")))[
  + *Vrijschakelen* (*cut off / disconnect*): alle voedingsbronnen fysiek en zichtbaar onderbreken.
  + *Vergrendelen* (*lock out*): beveiligen tegen ongewenst of per ongeluk opnieuw inschakelen (slot + label).
  + *Meten* (*verify absence of voltage*): met een geschikte spanningszoeker controleren dat alle geleiders spanningsloos zijn.
  + *Aarden en kortsluiten* (*ground & short-circuit*): eventuele restlading of foutspanning veilig naar aarde afleiden.
  + *Afbakenen / signaleren* (*sign post / barrier*): de werkzone markeren en naburige onder spanning staande delen afschermen.
]

#sol("Q5.6", "Directe vs. indirecte aanraking & aarding (PE)", badges: (cloud-badge("H5 slides p.22–23, p.34–37"), cloud-badge("Cloud Elektrische veiligheid.docx")))[
  - *Directe aanraking:* rechtstreeks contact met een normaal onder spanning staand (actief) deel (bv. ontblote fasedraad).
  - *Indirecte aanraking:* contact met een metalen behuizing die *normaal spanningsloos* is, maar door een isolatiefout onder een foutspanning $U_z$ komt te staan.
  - *Rol van aarding (`PE`):* de laagohmige aardingsgeleider voert de foutstroom $I_"fault"$ veilig naar de aarde af, beperkt de aanraakspanning $U_z$ en zorgt dat de *RCD* of *MCB* snel uitschakelt.
]

// =============================================================================
// Optionele pre-2021 bewijzen
// =============================================================================
= Relevante pre-2021 bewijzen (optioneel, nog in H3/H4)

#sol("C1.1", "2-wattmetermethode: doel, bewijzen & geldigheid", badges: (src-badge("2020-01-21 NL"), src-badge("2020-01-11 NL"), src-badge("2019-01-16 NL")))[
  - *Werking & doel:* een analoge wattmeter bevat een stroomspoel (in serie) en een spanningsspoel (parallel) en meet $P = V I cos(angle(overline(V), overline(I)))$. Doel van de 2-wattmetermethode: met *2* wattmeters het totaal vermogen meten van elk *3-draads* systeem (zonder nulleider), ongeacht Y of $Delta$.
  - *Bewijs actief vermogen (met $W_1$ op lijn $a$–$b$ en $W_2$ op lijn $c$–$b$, zonder nulleider zodat $i_b = -(i_a + i_c)$):*
    $ p_"tot" (t) = v_a i_a + v_b i_b + v_c i_c = v_a i_a - v_b dot (i_a + i_c) + v_c i_c = (v_a - v_b) i_a + (v_c - v_b) i_c = p_1 (t) + p_2 (t) $
    Tijdsgemiddelde: *$bold(P_"tot" = P_1 + P_2)$* — *geldig voor zowel evenwichtige als onevenwichtige systemen zonder nulleider!*
  - *Reactief vermogen (enkel evenwichtig systeem, positieve volgorde):*
    $ P_1 = V_L I_L cos(phi + 30 degree), quad P_2 = V_L I_L cos(phi - 30 degree) arrow.r.double P_2 - P_1 = V_L I_L sin phi = Q_"tot" / sqrt(3) $
    Dus *$bold(Q_"tot" = sqrt(3)(P_2 - P_1))$* *(let op: *niet* geldig bij onevenwichtige belastingen!)*
]

#sol("C1.2", "Maximale actief-vermogenoverdracht (Thévenin)", badges: (src-badge("2017-01-30 NL"), src-badge("2016-08-18 NL")))[
  Voor een belasting $overline(Z)_L = R_L + j X_L$ op een Thévenin-equivalent $(overline(V)_"Th", R_"Th" + j X_"Th")$:
  $ P_L = R_L I_L^2 = (R_L V_"Th"^2) / ((R_"Th" + R_L)^2 + (X_"Th" + X_L)^2) $
  Maximaliseer via twee partiële afgeleiden:
  + $(partial P_L) / (partial X_L) = 0 arrow.r.double bold(X_L = -X_"Th")$ (reactanties heffen elkaar op).
  + $(partial P_L) / (partial R_L) = 0 arrow.r.double bold(R_L = R_"Th")$.
  Samen geeft dit de complex toegevoegde aanpassing: *$bold(overline(Z)_L = overline(Z)_"Th"^*)$*.
  Bij een puur resistieve belasting ($X_L = 0$) wordt het maximaal vermogen *$bold(P_"max" = V_"Th"^2 / (4 R_"Th"))$*.
  *(Nut: maximaal signaalvermogen overbrengen in communicatie/elektronica; in hoogspanningsnetten niet gewenst wegens slechts 50% rendement.)*
]
