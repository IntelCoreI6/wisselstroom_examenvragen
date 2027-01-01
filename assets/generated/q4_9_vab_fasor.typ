#set page(width: 11.2cm, height: 8.6cm, margin: 0.35cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.6pt, fill: rgb("#0F172A"))

#let arrow(x0, y0, x1, y1, color: rgb("#004070"), lw: 1.8pt, dash: none) = {
  let dx = (x1 - x0) / 1cm
  let dy = (y1 - y0) / 1cm
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hl = 0.24
  let hw = 0.09
  let sx = x1 - ux * hl * 0.65cm
  let sy = y1 - uy * hl * 0.65cm
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: if dash == none { (paint: color, thickness: lw) } else { (paint: color, thickness: lw, dash: dash) },
    curve.move((x0, y0)),
    curve.line((sx, sy)),
  ))
  let bx = x1 - ux * hl * 1cm
  let by = y1 - uy * hl * 1cm
  place(top + left, dx: 0cm, dy: 0cm, polygon(
    fill: color,
    (x1, y1),
    (bx - uy * hw * 1cm, by + ux * hw * 1cm),
    (bx + uy * hw * 1cm, by - ux * hw * 1cm),
  ))
}

#let seg(x0, y0, x1, y1, color: rgb("#94A3B8"), lw: 0.9pt, dash: "dashed") = {
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: (paint: color, thickness: lw, dash: dash),
    curve.move((x0, y0)),
    curve.line((x1, y1)),
  ))
}

// Origin & scale (115 V -> 2.7 cm)
#let ox = 3.2cm
#let oy = 4.4cm
#let r = 2.7cm

// Key coordinates (note: y goes DOWN in Typst, so angle +theta has dy = -sin(theta))
#let van_x = ox + r * 1.0
#let van_y = oy

// V_bn at -120 deg -> cos=-0.5, sin=-0.866 -> dy = +0.866*r
#let vbn_x = ox - r * 0.5
#let vbn_y = oy + r * 0.8660

// -V_bn at +60 deg -> cos=+0.5, sin=+0.866 -> dy = -0.866*r
#let mvbn_x = ox + r * 0.5
#let mvbn_y = oy - r * 0.8660

// V_ab = V_an + (-V_bn) -> (1.5*r, -0.866*r) -> length sqrt(3)*r at +30 deg
#let vab_x = ox + r * 1.5
#let vab_y = oy - r * 0.8660

#box(width: 10.5cm, height: 7.9cm)[
  // Subtle axes
  #place(top + left, dx: 0.6cm, dy: oy, line(length: 9.2cm, stroke: 0.6pt + rgb("#CBD5E1")))
  #place(top + left, dx: ox, dy: 0.6cm, line(angle: 90deg, length: 6.9cm, stroke: 0.6pt + rgb("#CBD5E1")))
  #place(top + left, dx: 9.35cm, dy: oy + 0.1cm, text(size: 7.5pt, fill: rgb("#64748B"))[Re ($0 degree$)])

  // Parallelogram dashed guides
  #seg(van_x, van_y, vab_x, vab_y, color: rgb("#0F766E"), lw: 1.0pt, dash: "dashed")
  #seg(mvbn_x, mvbn_y, vab_x, vab_y, color: rgb("#64748B"), lw: 1.0pt, dash: "dashed")

  // Angle arc for +30° (between 0° and +30°)
  #place(top + left, dx: ox, dy: oy, curve(
    stroke: 1.1pt + rgb("#B91C1C"),
    curve.move((1.45cm, 0cm)),
    curve.cubic((1.45cm, -0.26cm), (1.38cm, -0.50cm), (1.256cm, -0.725cm)),
  ))
  #place(top + left, dx: ox + 1.55cm, dy: oy - 0.56cm, text(size: 8.2pt, weight: "bold", fill: rgb("#B91C1C"))[$+30 degree$])

  // Angle arc for +60° (between 0° and +60°)
  #place(top + left, dx: ox, dy: oy, curve(
    stroke: 0.9pt + rgb("#0F766E"),
    curve.move((0.92cm, 0cm)),
    curve.cubic((0.92cm, -0.30cm), (0.76cm, -0.60cm), (0.46cm, -0.797cm)),
  ))
  #place(top + left, dx: ox + 0.64cm, dy: oy - 1.02cm, text(size: 7.6pt, weight: "bold", fill: rgb("#0F766E"))[$+60 degree$])

  // Angle arc for -120° (between 0° and -120°)
  #place(top + left, dx: ox, dy: oy, curve(
    stroke: 0.9pt + rgb("#94A3B8"),
    curve.move((0.68cm, 0cm)),
    curve.cubic((0.68cm, 0.45cm), (0.18cm, 0.78cm), (-0.34cm, 0.589cm)),
  ))
  #place(top + left, dx: ox + 0.25cm, dy: oy + 0.68cm, text(size: 7.6pt, fill: rgb("#64748B"))[$-120 degree$])

  // Vectors
  #arrow(ox, oy, vbn_x, vbn_y, color: rgb("#64748B"), lw: 1.8pt)
  #arrow(ox, oy, mvbn_x, mvbn_y, color: rgb("#0F766E"), lw: 1.8pt, dash: "solid")
  #arrow(ox, oy, van_x, van_y, color: rgb("#004070"), lw: 2.1pt)
  #arrow(ox, oy, vab_x, vab_y, color: rgb("#B91C1C"), lw: 2.2pt)

  // Copy of -V_bn at tip of V_an for clear head-to-tail intuition
  #place(top + left, dx: van_x + 0.88cm, dy: oy - 1.32cm, text(size: 7.6pt, fill: rgb("#0F766E"))[$= -underline(V)_("bn")$])

  // Labels
  #place(top + left, dx: van_x - 0.55cm, dy: van_y + 0.2cm, text(size: 8.6pt, weight: "bold", fill: rgb("#004070"))[$underline(V)_("an")$])
  #place(top + left, dx: van_x - 0.85cm, dy: van_y + 0.56cm, text(size: 7.4pt, fill: rgb("#004070"))[($115 angle 0 degree$ V)])

  #place(top + left, dx: vbn_x - 0.95cm, dy: vbn_y - 0.05cm, text(size: 8.6pt, weight: "bold", fill: rgb("#475569"))[$underline(V)_("bn")$])
  #place(top + left, dx: vbn_x - 1.55cm, dy: vbn_y + 0.30cm, text(size: 7.4pt, fill: rgb("#64748B"))[($115 angle -120 degree$ V)])

  #place(top + left, dx: mvbn_x - 0.95cm, dy: mvbn_y - 0.42cm, text(size: 8.6pt, weight: "bold", fill: rgb("#0F766E"))[$-underline(V)_("bn")$])
  #place(top + left, dx: mvbn_x - 1.48cm, dy: mvbn_y - 0.78cm, text(size: 7.4pt, fill: rgb("#0F766E"))[($115 angle +60 degree$ V)])

  #place(top + left, dx: vab_x + 0.16cm, dy: vab_y - 0.36cm, text(size: 9pt, weight: "bold", fill: rgb("#B91C1C"))[$underline(V)_("ab")$])
  #place(top + left, dx: vab_x + 0.16cm, dy: vab_y + 0.08cm, text(size: 7.4pt, fill: rgb("#B91C1C"))[($sqrt(3) dot 115 angle +30 degree$ V)])
  #place(top + left, dx: vab_x + 0.16cm, dy: vab_y + 0.44cm, text(size: 7.4pt, fill: rgb("#B91C1C"))[$= 199","19 angle +30 degree$ V])

  // Origin dot
  #place(top + left, dx: ox - 0.08cm, dy: oy - 0.08cm, circle(radius: 0.08cm, fill: rgb("#0F172A")))
]
