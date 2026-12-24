#set page(width: 11.4cm, height: 6.2cm, margin: 0.35cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 9pt, fill: rgb("#0F172A"))

#let wire = 1.25pt + rgb("#0F172A")
#let accent = rgb("#004070")
#let volt-col = rgb("#0F766E")
#let curr-col = rgb("#B91C1C")

// Solutions-only schematic for 1F-1 (2022-01-20 NL / Stan Coene p.8) WITH current arrows:
// I_tot (A -> D), I_RL (D -> R -> L -> B), I_C2 (D -> C2 -> B)
#box(width: 10.7cm, height: 5.5cm)[
  // --- Main outer wires ---
  // Top rail: A (1.8, 1.0) -> D (5.4, 1.0) -> (8.8, 1.0)
  #place(top + left, dx: 1.8cm, dy: 1.0cm, line(length: 1.6cm, stroke: wire))
  #place(top + left, dx: 3.72cm, dy: 1.0cm, line(length: 5.08cm, stroke: wire))
  // Bottom rail: B (1.8, 4.7) -> (8.8, 4.7)
  #place(top + left, dx: 1.8cm, dy: 4.7cm, line(length: 7.0cm, stroke: wire))

  // Left vertical rail (AC source Vs): A (1.8, 1.0) -> B (1.8, 4.7)
  #place(top + left, dx: 1.8cm, dy: 1.0cm, line(angle: 90deg, length: 1.35cm, stroke: wire))
  #place(top + left, dx: 1.8cm, dy: 3.35cm, line(angle: 90deg, length: 1.35cm, stroke: wire))
  #place(top + left, dx: 1.3cm, dy: 2.35cm, circle(radius: 0.5cm, stroke: 1.35pt + accent, fill: white))
  #place(top + left, dx: 1.61cm, dy: 2.36cm, text(size: 8.5pt, weight: "bold", fill: accent)[$+$])
  #place(top + left, dx: 1.62cm, dy: 2.86cm, text(size: 8.5pt, weight: "bold", fill: accent)[$-$])
  #place(top + left, dx: 0.35cm, dy: 2.62cm, text(size: 10pt, weight: "bold", fill: accent)[$underline(V)_S$])

  // Capacitor C1 (horizontal between x=3.4 and x=3.72 at y=1.0)
  #place(top + left, dx: 3.4cm, dy: 0.62cm, line(angle: 90deg, length: 0.76cm, stroke: 1.8pt + rgb("#0F172A")))
  #place(top + left, dx: 3.72cm, dy: 0.62cm, line(angle: 90deg, length: 0.76cm, stroke: 1.8pt + rgb("#0F172A")))
  #place(top + left, dx: 2.7cm, dy: 0.02cm, align(center, box(width: 1.9cm)[
    #text(size: 8.8pt, weight: "bold")[C#sub[1] = 100 µF]
  ]))

  // --- Current arrow I_tot (pointing right, between C1 and D) ---
  #place(top + left, dx: 4.10cm, dy: 1.0cm, line(length: 0.85cm, stroke: 1.5pt + curr-col))
  #place(top + left, dx: 4.80cm, dy: 0.89cm, polygon(
    fill: curr-col,
    (0.22cm, 0.11cm), (0cm, 0cm), (0cm, 0.22cm),
  ))
  #place(top + left, dx: 4.22cm, dy: 1.16cm, text(size: 8.5pt, weight: "bold", fill: curr-col)[$underline(I)_"tot"$])

  // Middle vertical branch: D (5.4, 1.0) -> R -> E (5.4, 2.75) -> L -> B (5.4, 4.7)
  #place(top + left, dx: 5.4cm, dy: 1.0cm, line(angle: 90deg, length: 0.42cm, stroke: wire))
  // --- Current arrow I_RL (pointing down, just below D) ---
  #place(top + left, dx: 5.88cm, dy: 1.25cm, line(angle: 90deg, length: 0.85cm, stroke: 1.5pt + curr-col))
  #place(top + left, dx: 5.77cm, dy: 1.96cm, polygon(
    fill: curr-col,
    (0.11cm, 0.22cm), (0cm, 0cm), (0.22cm, 0cm),
  ))
  #place(top + left, dx: 6.08cm, dy: 1.48cm, text(size: 8.5pt, weight: "bold", fill: curr-col)[$underline(I)_(R L)$])

  // Resistor R (IEC rectangle: x=5.12..5.68, y=1.42..2.32)
  #place(top + left, dx: 5.12cm, dy: 1.42cm, rect(width: 0.56cm, height: 0.90cm, stroke: 1.3pt + rgb("#0F172A"), fill: white))
  #place(top + left, dx: 4.02cm, dy: 1.56cm, align(right, box(width: 0.98cm)[
    #text(size: 8.6pt, weight: "bold")[R]\
    #text(size: 8pt, fill: rgb("#475569"))[10 Ω]
  ]))
  // Wire R -> E
  #place(top + left, dx: 5.4cm, dy: 2.32cm, line(angle: 90deg, length: 0.43cm, stroke: wire))

  // Wire E -> L
  #place(top + left, dx: 5.4cm, dy: 2.75cm, line(angle: 90deg, length: 0.30cm, stroke: wire))
  // Inductor L (4 crisp semicircles along x=5.4 from y=3.05 to y=4.25)
  #for i in range(4) {
    let yc = 3.05cm + i * 0.30cm
    place(top + left, dx: 5.20cm, dy: yc, curve(
      stroke: 1.35pt + rgb("#0F172A"),
      curve.move((0.20cm, 0cm)),
      curve.cubic((0.46cm, 0cm), (0.46cm, 0.30cm), (0.20cm, 0.30cm)),
    ))
  }
  #place(top + left, dx: 3.92cm, dy: 3.33cm, align(right, box(width: 1.15cm)[
    #text(size: 8.6pt, weight: "bold")[L]\
    #text(size: 8pt, fill: rgb("#475569"))[50 mH]
  ]))
  // Wire L -> B
  #place(top + left, dx: 5.4cm, dy: 4.25cm, line(angle: 90deg, length: 0.45cm, stroke: wire))

  // Voltmeter V across L (parallel branch from E (5.4, 2.75) -> (7.0, 2.75) -> (7.0, 4.7))
  #place(top + left, dx: 5.4cm, dy: 2.75cm, line(length: 1.6cm, stroke: 1.1pt + volt-col))
  #place(top + left, dx: 7.0cm, dy: 2.75cm, line(angle: 90deg, length: 0.57cm, stroke: 1.1pt + volt-col))
  #place(top + left, dx: 7.0cm, dy: 4.12cm, line(angle: 90deg, length: 0.58cm, stroke: 1.1pt + volt-col))
  #place(top + left, dx: 6.6cm, dy: 3.32cm, circle(radius: 0.4cm, stroke: 1.3pt + volt-col, fill: white))
  #place(top + left, dx: 6.84cm, dy: 3.49cm, text(size: 10pt, weight: "bold", fill: volt-col)[V])
  #place(top + left, dx: 6.66cm, dy: 2.95cm, text(size: 7.8pt, weight: "bold", fill: volt-col)[$+$])
  #place(top + left, dx: 6.68cm, dy: 4.13cm, text(size: 7.8pt, weight: "bold", fill: volt-col)[$-$])
  #place(top + left, dx: 7.46cm, dy: 3.43cm, text(size: 7.5pt, fill: volt-col, weight: "semibold")[200 V\ 50 Hz])

  // Right vertical branch: Capacitor C2 (between D (8.8, 1.0) and B (8.8, 4.7))
  #place(top + left, dx: 8.8cm, dy: 1.0cm, line(angle: 90deg, length: 1.69cm, stroke: wire))
  // --- Current arrow I_C2 (pointing down, above C2) ---
  #place(top + left, dx: 9.18cm, dy: 1.35cm, line(angle: 90deg, length: 0.85cm, stroke: 1.5pt + curr-col))
  #place(top + left, dx: 9.07cm, dy: 2.06cm, polygon(
    fill: curr-col,
    (0.11cm, 0.22cm), (0cm, 0cm), (0.22cm, 0cm),
  ))
  #place(top + left, dx: 9.38cm, dy: 1.58cm, text(size: 8.5pt, weight: "bold", fill: curr-col)[$underline(I)_(C 2)$])

  #place(top + left, dx: 8.42cm, dy: 2.69cm, line(length: 0.76cm, stroke: 1.8pt + rgb("#0F172A")))
  #place(top + left, dx: 8.42cm, dy: 3.01cm, line(length: 0.76cm, stroke: 1.8pt + rgb("#0F172A")))
  #place(top + left, dx: 8.8cm, dy: 3.01cm, line(angle: 90deg, length: 1.69cm, stroke: wire))
  #place(top + left, dx: 9.28cm, dy: 2.52cm, box(width: 1.3cm)[
    #text(size: 8.8pt, weight: "bold")[C#sub[2]]\
    #text(size: 8pt, fill: rgb("#475569"))[200 µF]
  ])

  // Node dots & labels (A, B, D, E)
  #for (nx, ny, lbl, lx, ly) in (
    (1.8cm, 1.0cm, "A", 1.50cm, 0.56cm),
    (1.8cm, 4.7cm, "B", 1.50cm, 4.82cm),
    (5.4cm, 1.0cm, "D", 5.26cm, 0.52cm),
    (5.4cm, 2.75cm, "E", 4.96cm, 2.52cm),
    (5.4cm, 4.7cm, "", 0cm, 0cm),
    (7.0cm, 4.7cm, "", 0cm, 0cm),
  ) {
    place(top + left, dx: nx - 0.08cm, dy: ny - 0.08cm, circle(radius: 0.08cm, fill: rgb("#0F172A")))
    if lbl != "" {
      place(top + left, dx: lx, dy: ly, text(size: 9.2pt, weight: "bold", fill: accent)[#lbl])
    }
  }
]
