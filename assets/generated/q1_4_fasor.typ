#set page(width: 8.6cm, height: 4.8cm, margin: 0.3cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.5pt, fill: rgb("#0F172A"))

#let arrow(x0, y0, x1, y1, color: rgb("#004070"), lw: 1.6pt) = {
  let dx = (x1 - x0) / 1cm
  let dy = (y1 - y0) / 1cm
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hl = 0.22
  let hw = 0.085
  let sx = x1 - ux * hl * 0.7cm
  let sy = y1 - uy * hl * 0.7cm
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: (paint: color, thickness: lw),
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

#let ox = 1.6cm
#let oy = 1.75cm

#box(width: 8.0cm, height: 4.2cm)[
  // Axes
  #place(top + left, dx: 0.6cm, dy: oy, line(length: 6.7cm, stroke: 0.7pt + rgb("#94A3B8")))
  #place(top + left, dx: ox, dy: 0.45cm, line(angle: 90deg, length: 3.35cm, stroke: 0.7pt + rgb("#94A3B8")))
  #place(top + left, dx: 7.0cm, dy: oy + 0.08cm, text(size: 7.4pt, fill: rgb("#64748B"))[Re])
  #place(top + left, dx: ox - 0.46cm, dy: 0.48cm, text(size: 7.4pt, fill: rgb("#64748B"))[Im])

  // Example phasors: V = 10∠0°, I = 4∠-35° (lagging)
  #arrow(ox, oy, ox + 4.4cm, oy, color: rgb("#004070"), lw: 2.0pt)
  #arrow(ox, oy, ox + 3.05cm, oy + 2.13cm, color: rgb("#B91C1C"), lw: 2.0pt)

  // Angle arc (0° to -35°)
  #place(top + left, dx: ox + 1.32cm, dy: oy, curve(
    stroke: 1pt + rgb("#0F766E"),
    curve.move((0cm, 0cm)),
    curve.cubic((0.06cm, 0.30cm), (-0.06cm, 0.56cm), (-0.24cm, 0.76cm)),
  ))
  #place(top + left, dx: ox + 1.44cm, dy: oy + 0.24cm, text(size: 8pt, weight: "bold", fill: rgb("#0F766E"))[$phi = 35 degree$])

  // Labels
  #place(top + left, dx: ox + 3.2cm, dy: oy - 0.42cm, text(size: 8.6pt, weight: "bold", fill: rgb("#004070"))[$underline(V)$])
  #place(top + left, dx: ox + 3.18cm, dy: oy + 1.85cm, text(size: 8.6pt, weight: "bold", fill: rgb("#B91C1C"))[$underline(I)$])
  #place(top + left, dx: ox + 0.15cm, dy: 0.45cm, text(size: 7.4pt, fill: rgb("#475569"))[Voorbeeldfasor (stroom ijlt na)])
]
