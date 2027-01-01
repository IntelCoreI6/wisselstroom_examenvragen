#set page(width: 9.6cm, height: 5.8cm, margin: 0.35cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8.6pt, fill: rgb("#0F172A"))

#let ink = rgb("#0F172A")
#let kul = rgb("#004070")
#let teal = rgb("#0F766E")

#let wire(x0, y0, x1, y1, lw: 1.2pt) = {
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: lw + ink,
    curve.move((x0, y0)),
    curve.line((x1, y1)),
  ))
}

#let dot(x, y, r: 0.075cm) = {
  place(top + left, dx: x - r, dy: y - r, circle(radius: r, fill: ink))
}

#let vsource(cx, cy, label) = {
  let rad = 0.42cm
  place(top + left, dx: cx - rad, dy: cy - rad, circle(radius: rad, fill: white, stroke: 1.25pt + kul))
  // Minus (left) and Plus (right)
  place(top + left, dx: cx - 0.27cm, dy: cy - 0.16cm, text(size: 8.5pt, weight: "bold", fill: kul)[$-$])
  place(top + left, dx: cx + 0.08cm, dy: cy - 0.16cm, text(size: 8.5pt, weight: "bold", fill: kul)[$+$])
  // Label above source
  place(top + left, dx: cx - 0.36cm, dy: cy - 0.80cm, text(size: 8.4pt, weight: "bold", fill: kul)[#label])
}

#let zbox(cx, cy, label) = {
  let bw = 0.42cm
  let bh = 0.92cm
  place(top + left, dx: cx - bw/2, dy: cy - bh/2, rect(width: bw, height: bh, fill: white, stroke: 1.25pt + teal))
  place(top + left, dx: cx + bw/2 + 0.12cm, dy: cy - 0.18cm, text(size: 8.6pt, weight: "bold", fill: teal)[#label])
}

// Horizontal coordinates
#let xN  = 1.0cm   // Neutral bus (left)
#let xS  = 2.6cm   // Source centers
#let xL1 = 5.4cm   // Vertical loads a-b and b-c
#let xL2 = 7.6cm   // Vertical load a-c (right)

// Vertical coordinates
#let yA = 1.1cm    // Line a (top)
#let yB = 2.6cm    // Line b (middle)
#let yC = 4.1cm    // Line c (bottom)

#box(width: 8.9cm, height: 5.1cm)[
  // Neutral bus (left)
  #wire(xN, yA, xN, yC)
  #dot(xN, yB)
  #place(top + left, dx: xN - 0.42cm, dy: yB - 0.18cm, text(size: 8.4pt, weight: "bold", fill: rgb("#475569"))[$n$])

  // Line a (top)
  #wire(xN, yA, xL2, yA)
  // Line b (middle)
  #wire(xN, yB, xL1, yB)
  // Line c (bottom)
  #wire(xN, yC, xL2, yC)

  // Node dots on load side
  #dot(xL1, yA)
  #dot(xL1, yB)
  #dot(xL1, yC)

  // Node labels
  #place(top + left, dx: 4.15cm, dy: yA - 0.38cm, text(size: 7.8pt, weight: "semibold", fill: rgb("#475569"))[$a$])
  #place(top + left, dx: 4.15cm, dy: yB - 0.38cm, text(size: 7.8pt, weight: "semibold", fill: rgb("#475569"))[$b$])
  #place(top + left, dx: 4.15cm, dy: yC - 0.38cm, text(size: 7.8pt, weight: "semibold", fill: rgb("#475569"))[$c$])

  // Voltage sources (ster / Y)
  #vsource(xS, yA, [$underline(V)_("an")$])
  #vsource(xS, yB, [$underline(V)_("bn")$])
  #vsource(xS, yC, [$underline(V)_("cn")$])

  // Delta load impedances (Z_p between a-b, b-c, a-c)
  #wire(xL1, yA, xL1, yC)
  #wire(xL2, yA, xL2, yC)
  #zbox(xL1, (yA + yB) / 2, [$underline(Z)_p$])
  #zbox(xL1, (yB + yC) / 2, [$underline(Z)_p$])
  #zbox(xL2, (yA + yC) / 2, [$underline(Z)_p$])

  // Subtle captions under source and load
  #place(top + left, dx: 1.55cm, dy: 4.62cm, text(size: 7.5pt, fill: rgb("#64748B"))[Sterbron (Y)])
  #place(top + left, dx: 5.55cm, dy: 4.62cm, text(size: 7.5pt, fill: rgb("#64748B"))[Driehoeksbelasting ($Delta$)])
]
