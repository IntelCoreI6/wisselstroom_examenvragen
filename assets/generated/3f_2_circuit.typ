#set page(width: 11.4cm, height: 7.4cm, margin: 0.35cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.6pt, fill: rgb("#0F172A"))

#let wire = 1.2pt + rgb("#0F172A")
#let ink = rgb("#0F172A")
#let blue = rgb("#004070")
#let red = rgb("#B91C1C")
#let green = rgb("#0F766E")

// Pure native Typst schematic for 3F-2 (Stan Coene p.9 — unbalanced delta, 3 x 173 V)
// D = (2.6, 5.7), E = (5.5, 2.1), F = (8.4, 5.7)
#box(width: 10.7cm, height: 6.7cm)[
  // --- Three horizontal supply rails (3 x 173 V) ---
  #place(top + left, dx: 1.55cm, dy: 0.55cm, line(length: 8.15cm, stroke: 1.05pt + ink))
  #place(top + left, dx: 1.55cm, dy: 0.90cm, line(length: 8.15cm, stroke: 1.05pt + ink))
  #place(top + left, dx: 1.55cm, dy: 1.25cm, line(length: 8.15cm, stroke: 1.05pt + ink))
  #place(top + left, dx: 0.02cm, dy: 0.72cm, text(size: 8.4pt, weight: "bold", fill: blue)[3 × 173 V])

  // Line drops to D, E, F
  #place(top + left, dx: 2.6cm, dy: 0.55cm, line(angle: 90deg, length: 5.15cm, stroke: wire))
  #place(top + left, dx: 5.5cm, dy: 0.90cm, line(angle: 90deg, length: 1.20cm, stroke: wire))
  #place(top + left, dx: 8.4cm, dy: 1.25cm, line(angle: 90deg, length: 4.45cm, stroke: wire))

  // Supply tap dots
  #place(top + left, dx: 2.52cm, dy: 0.47cm, circle(radius: 0.08cm, fill: ink))
  #place(top + left, dx: 5.42cm, dy: 0.82cm, circle(radius: 0.08cm, fill: ink))
  #place(top + left, dx: 8.32cm, dy: 1.17cm, circle(radius: 0.08cm, fill: ink))

  // Line current arrows (green, pointing down)
  #for (ax, ay, lbl, lx) in (
    (2.26cm, 2.05cm, $underline(I)_(L 1)$, 1.48cm),
    (5.16cm, 1.32cm, $underline(I)_(L 2)$, 4.38cm),
    (8.72cm, 2.05cm, $underline(I)_(L 3)$, 8.92cm),
  ) {
    place(top + left, dx: ax, dy: ay, line(angle: 90deg, length: 0.95cm, stroke: 1.35pt + green))
    place(top + left, dx: ax - 0.10cm, dy: ay + 0.82cm, polygon(
      fill: green,
      (0.10cm, 0.22cm), (0cm, 0cm), (0.20cm, 0cm),
    ))
    place(top + left, dx: lx, dy: ay + 0.24cm, text(size: 8.6pt, weight: "bold", fill: green)[#lbl])
  }

  // --- Side D–E: D(2.6, 5.7) -> R=30 Ω -> A(4.05, 3.90) -> L=10j Ω -> E(5.5, 2.1) ---
  // Backbone line D-E
  #place(top + left, dx: 2.6cm, dy: 5.7cm, curve(
    stroke: wire,
    curve.move((0cm, 0cm)),
    curve.line((2.9cm, -3.6cm)),
  ))
  // Resistor 30 Ω centered at (3.325, 4.80) along D-E (angle ≈ -51.1°)
  #place(top + left, dx: 2.84cm, dy: 4.58cm, rotate(-51.1deg, origin: center)[
    #rect(width: 0.98cm, height: 0.44cm, stroke: 1.25pt + ink, fill: white)
  ])
  #place(top + left, dx: 3.66cm, dy: 4.86cm, text(size: 7.9pt, weight: "bold")[30 Ω])
  // Inductor 10j Ω centered at (4.775, 3.00) along D-E
  #place(top + left, dx: 4.24cm, dy: 2.74cm, rotate(-51.1deg, origin: center)[
    #box(width: 1.07cm, height: 0.50cm, fill: white)[
      #for i in range(4) {
        place(top + left, dx: i * 0.26cm, dy: 0.03cm, curve(
          stroke: 1.25pt + ink,
          curve.move((0cm, 0.24cm)),
          curve.cubic((0cm, -0.02cm), (0.26cm, -0.02cm), (0.26cm, 0.24cm)),
        ))
      }
    ]
  ])
  #place(top + left, dx: 4.80cm, dy: 3.12cm, text(size: 7.9pt, weight: "bold")[10j Ω])
  // Mid node A
  #place(top + left, dx: 3.97cm, dy: 3.82cm, circle(radius: 0.08cm, fill: blue))
  #place(top + left, dx: 4.18cm, dy: 3.74cm, text(size: 8.6pt, weight: "bold", fill: blue)[A])

  // --- Side E–F: E(5.5, 2.1) -> R=20 Ω -> B(6.95, 3.90) -> L=15j Ω -> F(8.4, 5.7) ---
  #place(top + left, dx: 5.5cm, dy: 2.1cm, curve(
    stroke: wire,
    curve.move((0cm, 0cm)),
    curve.line((2.9cm, 3.6cm)),
  ))
  // Resistor 20 Ω centered at (6.225, 3.00)
  #place(top + left, dx: 5.74cm, dy: 2.78cm, rotate(51.1deg, origin: center)[
    #rect(width: 0.98cm, height: 0.44cm, stroke: 1.25pt + ink, fill: white)
  ])
  #place(top + left, dx: 6.62cm, dy: 2.66cm, text(size: 7.9pt, weight: "bold")[20 Ω])
  // Inductor 15j Ω centered at (7.675, 4.80)
  #place(top + left, dx: 7.14cm, dy: 4.54cm, rotate(51.1deg, origin: center)[
    #box(width: 1.07cm, height: 0.50cm, fill: white)[
      #for i in range(4) {
        place(top + left, dx: i * 0.26cm, dy: 0.03cm, curve(
          stroke: 1.25pt + ink,
          curve.move((0cm, 0.24cm)),
          curve.cubic((0cm, -0.02cm), (0.26cm, -0.02cm), (0.26cm, 0.24cm)),
        ))
      }
    ]
  ])
  #place(top + left, dx: 6.62cm, dy: 4.78cm, text(size: 7.9pt, weight: "bold")[15j Ω])
  // Mid node B
  #place(top + left, dx: 6.87cm, dy: 3.82cm, circle(radius: 0.08cm, fill: blue))
  #place(top + left, dx: 7.12cm, dy: 3.66cm, text(size: 8.6pt, weight: "bold", fill: blue)[B])

  // --- Side F–D: D(2.6, 5.7) -> L=20j Ω -> C(5.5, 5.7) -> R=40 Ω -> F(8.4, 5.7) ---
  #place(top + left, dx: 2.6cm, dy: 5.7cm, line(length: 5.8cm, stroke: wire))
  // Inductor 20j Ω at x=3.40..4.52
  #place(top + left, dx: 3.40cm, dy: 5.42cm, box(width: 1.12cm, height: 0.50cm, fill: white)[
    #for i in range(4) {
      place(top + left, dx: i * 0.28cm, dy: 0.04cm, curve(
        stroke: 1.25pt + ink,
        curve.move((0cm, 0.24cm)),
        curve.cubic((0cm, -0.02cm), (0.28cm, -0.02cm), (0.28cm, 0.24cm)),
      ))
    }
  ])
  #place(top + left, dx: 3.55cm, dy: 5.98cm, text(size: 7.9pt, weight: "bold")[20j Ω])
  // Mid node C
  #place(top + left, dx: 5.42cm, dy: 5.62cm, circle(radius: 0.08cm, fill: blue))
  #place(top + left, dx: 5.39cm, dy: 5.14cm, text(size: 8.6pt, weight: "bold", fill: blue)[C])
  // Resistor 40 Ω at x=6.35..7.45
  #place(top + left, dx: 6.35cm, dy: 5.48cm, rect(width: 1.10cm, height: 0.44cm, stroke: 1.25pt + ink, fill: white))
  #place(top + left, dx: 6.55cm, dy: 5.98cm, text(size: 7.9pt, weight: "bold")[40 Ω])

  // --- Corner nodes D, E, F ---
  #for (nx, ny, lbl, lx, ly) in (
    (2.6cm, 5.7cm, "D", 2.22cm, 5.74cm),
    (5.5cm, 2.1cm, "E", 5.64cm, 1.84cm),
    (8.4cm, 5.7cm, "F", 8.58cm, 5.74cm),
  ) {
    place(top + left, dx: nx - 0.09cm, dy: ny - 0.09cm, circle(radius: 0.09cm, fill: ink))
    place(top + left, dx: lx, dy: ly, text(size: 9.6pt, weight: "bold")[#lbl])
  }

  // --- Branch voltage polarity labels (red, matching Stan Coene p.9) ---
  // V_L1: + at D, - at E
  #place(top + left, dx: 1.98cm, dy: 5.36cm, text(size: 8.5pt, weight: "bold", fill: red)[$+$])
  #place(top + left, dx: 4.86cm, dy: 2.38cm, text(size: 8.5pt, weight: "bold", fill: red)[$-$])
  #place(top + left, dx: 2.66cm, dy: 4.02cm, text(size: 8.2pt, weight: "bold", fill: red)[$underline(V)_(L 1)$])
  // V_L2: + at E, - at F
  #place(top + left, dx: 5.84cm, dy: 2.02cm, text(size: 8.5pt, weight: "bold", fill: red)[$+$])
  #place(top + left, dx: 8.66cm, dy: 5.36cm, text(size: 8.5pt, weight: "bold", fill: red)[$-$])
  #place(top + left, dx: 7.45cm, dy: 3.92cm, text(size: 8.2pt, weight: "bold", fill: red)[$underline(V)_(L 2)$])
  // V_L3: + at F, - at D
  #place(top + left, dx: 7.98cm, dy: 5.82cm, text(size: 8.5pt, weight: "bold", fill: red)[$+$])
  #place(top + left, dx: 2.84cm, dy: 5.82cm, text(size: 8.5pt, weight: "bold", fill: red)[$-$])
  #place(top + left, dx: 5.20cm, dy: 6.10cm, text(size: 8.2pt, weight: "bold", fill: red)[$underline(V)_(L 3)$])
]
