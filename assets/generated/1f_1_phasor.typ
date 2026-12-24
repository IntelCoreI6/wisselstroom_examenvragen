#set page(width: 14.4cm, height: 6.8cm, margin: 0.35cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.2pt, fill: rgb("#0F172A"))

#let arrow(x0, y0, x1, y1, color: rgb("#004070"), lw: 1.5pt, dash: none) = {
  let dx = (x1 - x0) / 1cm
  let dy = (y1 - y0) / 1cm
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hl = 0.21
  let hw = 0.085
  let sx = x1 - ux * hl * 0.7cm
  let sy = y1 - uy * hl * 0.7cm
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: (paint: color, thickness: lw, dash: dash),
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

#let panel-V = box(width: 6.6cm, height: 6.0cm)[
  // Title
  #place(top + left, dx: 0cm, dy: 0cm, align(center, box(width: 6.6cm)[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#004070"))[Spanningen — 2022-variant (V, op schaal)]
  ]))
  // Scale: 1 V = 0.011 cm, origin (1.35cm, 1.25cm), y points DOWN in Typst so Im<0 => +dy!
  #let ox = 1.35cm
  #let oy = 1.25cm
  #let s = 0.011cm

  // Grid & axes
  #for gx in (-50, 0, 50, 100, 150, 200, 250) {
    let x = ox + gx * s
    place(top + left, dx: x, dy: 0.55cm, line(angle: 90deg, length: 5.15cm, stroke: if gx == 0 { 0.8pt + rgb("#94A3B8") } else { 0.4pt + rgb("#E2E8F0") }))
  }
  #for gy in (50, 0, -100, -200, -300, -400) {
    let y = oy - gy * s
    place(top + left, dx: 0.65cm, dy: y, line(length: 5.45cm, stroke: if gy == 0 { 0.8pt + rgb("#94A3B8") } else { 0.4pt + rgb("#E2E8F0") }))
  }
  #place(top + left, dx: 5.75cm, dy: oy + 0.08cm, text(size: 6.8pt, fill: rgb("#64748B"))[Re])
  #place(top + left, dx: ox - 0.42cm, dy: 0.56cm, text(size: 6.8pt, fill: rgb("#64748B"))[Im])

  // Vectors
  #let VLx = ox + 200.0 * s
  #let VLy = oy
  #let VDBx = ox + 200.0 * s
  #let VDBy = oy + 127.324 * s
  #let VSx = ox + 194.715 * s
  #let VSy = oy + 381.972 * s

  #arrow(ox, oy, VLx, VLy, color: rgb("#0F766E"), lw: 1.8pt)
  #arrow(VLx, VLy, VDBx, VDBy, color: rgb("#475569"), lw: 1.3pt, dash: "dashed")
  #arrow(ox, oy, VDBx, VDBy, color: rgb("#0284C7"), lw: 1.6pt)
  #arrow(VDBx, VDBy, VSx, VSy, color: rgb("#64748B"), lw: 1.3pt, dash: "dashed")
  #arrow(ox, oy, VSx, VSy, color: rgb("#004070"), lw: 2.0pt)

  // Labels
  #place(top + left, dx: 1.60cm, dy: 0.78cm, text(size: 7.4pt, weight: "bold", fill: rgb("#0F766E"))[$underline(V)_L = 200 angle 0 degree$ V])
  #place(top + left, dx: 3.70cm, dy: 1.72cm, text(size: 7.2pt, weight: "semibold", fill: rgb("#475569"))[$underline(V)_R$\ 127∠−90°])
  #place(top + left, dx: 2.25cm, dy: 1.48cm, text(size: 7.2pt, weight: "bold", fill: rgb("#0284C7"))[$underline(V)_(D B)$\ 237∠−32,5°])
  #place(top + left, dx: 3.68cm, dy: 3.80cm, text(size: 7.2pt, weight: "semibold", fill: rgb("#64748B"))[$underline(V)_(C 1)$\ 255∠−91,2°])
  #place(top + left, dx: 0.72cm, dy: 3.80cm, text(size: 7.5pt, weight: "bold", fill: rgb("#004070"))[$underline(V)_S$\ 429∠−63,0° V])
]

#let panel-I = box(width: 6.6cm, height: 6.0cm)[
  // Title
  #place(top + left, dx: 0cm, dy: 0cm, align(center, box(width: 6.6cm)[
    #text(size: 8.8pt, weight: "bold", fill: rgb("#B91C1C"))[Stromen — 2022-variant (A, op schaal)]
  ]))
  // Scale: 1 A = 0.165 cm, origin (2.05cm, 3.15cm)
  #let ox = 2.05cm
  #let oy = 3.15cm
  #let s = 0.165cm

  // Grid & axes
  #for gx in (-5, 0, 5, 10, 15) {
    let x = ox + gx * s
    place(top + left, dx: x, dy: 0.55cm, line(angle: 90deg, length: 5.15cm, stroke: if gx == 0 { 0.8pt + rgb("#94A3B8") } else { 0.4pt + rgb("#E2E8F0") }))
  }
  #for gy in (15, 10, 5, 0, -5, -10, -15) {
    let y = oy - gy * s
    place(top + left, dx: 0.75cm, dy: y, line(length: 4.95cm, stroke: if gy == 0 { 0.8pt + rgb("#94A3B8") } else { 0.4pt + rgb("#E2E8F0") }))
  }
  #place(top + left, dx: 5.38cm, dy: oy + 0.08cm, text(size: 6.8pt, fill: rgb("#64748B"))[Re])
  #place(top + left, dx: ox - 0.42cm, dy: 0.56cm, text(size: 6.8pt, fill: rgb("#64748B"))[Im])

  // Vectors
  #let IRLx = ox
  #let IRLy = oy + 12.732 * s
  #let IC2x = ox + 8.000 * s
  #let IC2y = oy - 12.566 * s
  #let Itx = ox + 8.000 * s
  #let Ity = oy + 0.166 * s

  #arrow(ox, oy, IRLx, IRLy, color: rgb("#B91C1C"), lw: 1.8pt)
  #arrow(ox, oy, IC2x, IC2y, color: rgb("#DC2626"), lw: 1.8pt)
  #arrow(IRLx, IRLy, Itx, Ity, color: rgb("#DC2626"), lw: 1.2pt, dash: "dotted")
  #arrow(ox, oy, Itx, Ity, color: rgb("#7F1D1D"), lw: 2.1pt)

  // Labels
  #place(top + left, dx: 0.45cm, dy: 4.05cm, text(size: 7.3pt, weight: "bold", fill: rgb("#B91C1C"))[$underline(I)_(R L)$\ 12,7∠−90° A])
  #place(top + left, dx: 3.38cm, dy: 1.16cm, text(size: 7.3pt, weight: "bold", fill: rgb("#DC2626"))[$underline(I)_(C 2)$\ 14,9∠+57,5° A])
  #place(top + left, dx: 3.15cm, dy: 4.18cm, text(size: 6.9pt, fill: rgb("#DC2626"))[$underline(I)_(C 2)$])
  #place(top + left, dx: 3.55cm, dy: 2.95cm, text(size: 7.4pt, weight: "bold", fill: rgb("#7F1D1D"))[$underline(I)_"tot" = 8,00∠−1,2°$ A])
]

#grid(columns: (1fr, 1fr), gutter: 0.3cm, panel-V, panel-I)
