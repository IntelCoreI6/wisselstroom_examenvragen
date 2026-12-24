#set page(width: 11.7cm, height: 5.4cm, margin: 0.3cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 8pt, fill: rgb("#0F172A"))

#let ox = 1.05cm
#let oy = 2.65cm   // y = 0 axis
#let sx = 0.35cm   // 1 ms -> 0.35 cm (0..25 ms = 8.75 cm)
#let sy = 0.75cm   // 1 unit -> 0.75 cm (-2..+2 = 3.0 cm)

#box(width: 10.6cm, height: 4.8cm)[
  // X-axis (t in ms, 0..25)
  #place(top + left, dx: ox, dy: oy, line(length: 9.1cm, stroke: 1pt + rgb("#0F172A")))
  #place(top + left, dx: ox + 9.02cm, dy: oy - 0.08cm, polygon(fill: rgb("#0F172A"), (0.18cm, 0.08cm), (0cm, 0cm), (0cm, 0.16cm)))
  #place(top + left, dx: ox + 9.25cm, dy: oy - 0.14cm, text(size: 8pt, weight: "semibold")[$t$ (ms)])

  // Y-axis (-2.3..+2.5)
  #place(top + left, dx: ox, dy: oy - 2.35 * sy, line(angle: 90deg, length: 4.6 * sy, stroke: 1pt + rgb("#0F172A")))
  #place(top + left, dx: ox - 0.08cm, dy: oy - 2.48 * sy, polygon(fill: rgb("#0F172A"), (0.08cm, 0cm), (0cm, 0.18cm), (0.16cm, 0.18cm)))
  #place(top + left, dx: ox - 0.90cm, dy: oy - 2.65 * sy, text(size: 7.6pt, weight: "semibold")[$v$ (V), $i$ (A)])

  // X ticks & numbers (0, 5, 10, 15, 20, 25 ms)
  #for t in (0, 5, 10, 15, 20, 25) {
    let x = ox + t * sx
    if t > 0 {
      place(top + left, dx: x, dy: oy - 0.08cm, line(angle: 90deg, length: 0.16cm, stroke: 0.8pt + rgb("#0F172A")))
    }
    place(top + left, dx: x - 0.25cm, dy: oy + 0.12cm, align(center, box(width: 0.5cm)[#text(size: 7.4pt)[#t]]))
  }

  // Y ticks & numbers (-2, -1, 1, 2)
  #for yv in (-2, -1, 1, 2) {
    let y = oy - yv * sy
    place(top + left, dx: ox - 0.08cm, dy: y, line(length: 0.16cm, stroke: 0.8pt + rgb("#0F172A")))
    place(top + left, dx: ox - 0.58cm, dy: y - 0.14cm, align(right, box(width: 0.42cm)[#text(size: 7.4pt)[#yv]]))
  }

  // Sine wave helper (T = 20 ms)
  #let draw-wave(amp, shift-ms, color, lw) = {
    let pts = ()
    let steps = 160
    for k in range(steps + 1) {
      let t = 25.0 * k / steps
      let theta = 2.0 * calc.pi * (t - shift-ms) / 20.0
      let yv = amp * calc.sin(theta)
      pts.push((ox + t * sx, oy - yv * sy))
    }
    place(top + left, dx: 0cm, dy: 0cm, curve(
      stroke: lw + color,
      curve.move(pts.at(0)),
      ..pts.slice(1).map(p => curve.line(p)),
    ))
  }

  // v(t): blue, shift = 0 ms, amp = 2 V
  #draw-wave(2.0, 0.0, rgb("#004070"), 1.6pt)
  // i(t): red, shift = 2.5 ms (lags 45°), amp = 1.2 A
  #draw-wave(1.2, 2.5, rgb("#B91C1C"), 1.5pt)

  // Simple curve labels
  #place(top + left, dx: ox + 4.3 * sx, dy: oy - 2.38 * sy, text(size: 7.8pt, weight: "bold", fill: rgb("#004070"))[$v(t)$])
  #place(top + left, dx: ox + 7.2 * sx, dy: oy - 1.58 * sy, text(size: 7.8pt, weight: "bold", fill: rgb("#B91C1C"))[$i(t)$])
]
