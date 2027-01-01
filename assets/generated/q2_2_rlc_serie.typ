#set page(width: 11.4cm, height: 2.05cm, margin: 0.15cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 7.8pt, fill: rgb("#0F172A"))

#let ink  = rgb("#0F172A")
#let kul  = rgb("#004070")
#let teal = rgb("#0F766E")
#let red  = rgb("#B91C1C")

#let wire(x0, y0, x1, y1) = {
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: 1.15pt + ink,
    curve.move((x0, y0)),
    curve.line((x1, y1)),
  ))
}

#let yc = 0.85cm

#box(width: 11.1cm, height: 1.65cm)[
  // Left terminal
  #wire(0.35cm, yc, 1.15cm, yc)
  #place(top + left, dx: 0.25cm, dy: yc - 0.09cm, circle(radius: 0.09cm, fill: white, stroke: 1.15pt + ink))

  // Resistor R (box)
  #place(top + left, dx: 1.15cm, dy: yc - 0.20cm, rect(width: 0.95cm, height: 0.40cm, fill: white, stroke: 1.2pt + kul))
  #place(top + left, dx: 1.48cm, dy: yc - 0.54cm, text(size: 7.6pt, weight: "bold", fill: kul)[$R$])
  #wire(2.10cm, yc, 2.75cm, yc)

  // Inductor L (3 clean arcs)
  #place(top + left, dx: 2.75cm, dy: yc - 0.22cm, curve(
    stroke: 1.25pt + teal,
    curve.move((0cm, 0.22cm)),
    curve.cubic((0.02cm, -0.06cm), (0.31cm, -0.06cm), (0.33cm, 0.22cm)),
    curve.cubic((0.35cm, -0.06cm), (0.64cm, -0.06cm), (0.66cm, 0.22cm)),
    curve.cubic((0.68cm, -0.06cm), (0.97cm, -0.06cm), (0.99cm, 0.22cm)),
  ))
  #place(top + left, dx: 2.86cm, dy: yc - 0.54cm, text(size: 7.6pt, weight: "bold", fill: teal)[$j omega L$])
  #wire(3.74cm, yc, 4.45cm, yc)

  // Capacitor C (two parallel plates)
  #wire(4.45cm, yc - 0.28cm, 4.45cm, yc + 0.28cm)
  #wire(4.65cm, yc - 0.28cm, 4.65cm, yc + 0.28cm)
  #place(top + left, dx: 4.18cm, dy: yc - 0.70cm, text(size: 7.6pt, weight: "bold", fill: red)[$-j / (omega C)$])
  #wire(4.65cm, yc, 5.45cm, yc)

  // Right terminal
  #place(top + left, dx: 5.45cm, dy: yc - 0.09cm, circle(radius: 0.09cm, fill: white, stroke: 1.15pt + ink))

  // Compact formula on the right side
  #place(top + left, dx: 6.0cm, dy: yc - 0.34cm, text(size: 8.6pt, fill: ink)[
    $overline(Z)_"tot" = R + j (#text(fill: teal)[$omega L$] - #text(fill: red)[$1 / (omega C)$])$
  ])

  // Tiny note under terminals
  #place(top + left, dx: 1.05cm, dy: 1.36cm, text(size: 6.3pt, fill: rgb("#64748B"))[
    $omega < omega_r$: capacitief · $omega = omega_r$: zuiver reëel ($R$) · $omega > omega_r$: inductief
  ])
]
