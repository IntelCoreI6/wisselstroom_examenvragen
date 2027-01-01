#set page(width: 17.65cm, height: 6.0cm, margin: 0.25cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 7.5pt, fill: rgb("#0F172A"))

#let vec-arrow(x0, y0, x1, y1, color: rgb("#004070"), lw: 1.6pt, dash: none) = {
  let dx = (x1 - x0) / 1cm
  let dy = (y1 - y0) / 1cm
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let hl = 0.19
  let hw = 0.075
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

#let step-panel(title, ox: 2.0cm, oy: 2.5cm, w: 5.3cm, content) = {
  box(
    width: w,
    height: 5.3cm,
    fill: rgb("#F8FAFC"),
    stroke: 0.6pt + rgb("#E2E8F0"),
    radius: 3pt,
  )[
    #place(top + left, dx: 0.25cm, dy: 0.18cm, text(size: 7.6pt, weight: "bold", fill: rgb("#004070"))[#title])
    // Axes
    #place(top + left, dx: 0.35cm, dy: oy, line(length: w - 0.7cm, stroke: 0.5pt + rgb("#CBD5E1")))
    #place(top + left, dx: ox, dy: 0.65cm, line(angle: 90deg, length: 4.3cm, stroke: 0.5pt + rgb("#CBD5E1")))
    #content
    #place(top + left, dx: ox - 0.06cm, dy: oy - 0.06cm, circle(radius: 0.06cm, fill: rgb("#0F172A")))
  ]
}

// Common scale inside each panel (115 V -> r = 1.55 cm)
#let r = 1.55cm
#let oy = 2.85cm

#grid(
  columns: (5.1cm, 0.65cm, 5.1cm, 0.65cm, 5.55cm),
  gutter: 0pt,
  align: horizon,

  // ===== STAP 1: De 3 bronfasoren =====
  {
    let ox = 2.15cm
    let van_x = ox + r
    let van_y = oy
    let vbn_x = ox - r * 0.5
    let vbn_y = oy + r * 0.8660
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    step-panel("Stap 1: De 3 sterfasoren", ox: ox, oy: oy, w: 5.1cm)[
      // 120° arcs
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.7pt + rgb("#94A3B8"),
        curve.move((0.48cm, 0cm)),
        curve.cubic((0.48cm, 0.32cm), (0.12cm, 0.54cm), (-0.24cm, 0.416cm)),
      ))
      #place(top + left, dx: ox + 0.14cm, dy: oy + 0.46cm, text(size: 6.2pt, fill: rgb("#64748B"))[$-120 degree$])
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.7pt + rgb("#94A3B8"),
        curve.move((0.48cm, 0cm)),
        curve.cubic((0.48cm, -0.32cm), (0.12cm, -0.54cm), (-0.24cm, -0.416cm)),
      ))
      #place(top + left, dx: ox + 0.12cm, dy: oy - 0.70cm, text(size: 6.2pt, fill: rgb("#64748B"))[$+120 degree$])

      #vec-arrow(ox, oy, vcn_x, vcn_y, color: rgb("#7C3AED"), lw: 1.6pt)
      #vec-arrow(ox, oy, vbn_x, vbn_y, color: rgb("#64748B"), lw: 1.6pt)
      #vec-arrow(ox, oy, van_x, van_y, color: rgb("#004070"), lw: 1.9pt)

      #place(top + left, dx: van_x - 0.38cm, dy: van_y + 0.14cm, text(size: 7.4pt, weight: "bold", fill: rgb("#004070"))[$underline(V)_("an")$])
      #place(top + left, dx: van_x - 0.62cm, dy: van_y + 0.42cm, text(size: 6.3pt, fill: rgb("#004070"))[$115 angle 0 degree$])

      #place(top + left, dx: vbn_x - 0.55cm, dy: vbn_y + 0.08cm, text(size: 7.4pt, weight: "bold", fill: rgb("#475569"))[$underline(V)_("bn")$])
      #place(top + left, dx: vbn_x - 0.90cm, dy: vbn_y + 0.42cm, text(size: 6.3pt, fill: rgb("#64748B"))[$115 angle -120 degree$])

      #place(top + left, dx: vcn_x - 0.52cm, dy: vcn_y - 0.36cm, text(size: 7.4pt, weight: "bold", fill: rgb("#7C3AED"))[$underline(V)_("cn")$])
      #place(top + left, dx: vcn_x - 0.88cm, dy: vcn_y - 0.62cm, text(size: 6.3pt, fill: rgb("#7C3AED"))[$115 angle +120 degree$])
    ]
  },

  // Separator arrow
  box(width: 0.65cm)[#align(center)[#text(size: 13pt, weight: "bold", fill: rgb("#94A3B8"))[$arrow.r$]]],

  // ===== STAP 2: -V_bn tekenen (180° draaien) =====
  {
    let ox = 2.15cm
    let van_x = ox + r
    let van_y = oy
    let vbn_x = ox - r * 0.5
    let vbn_y = oy + r * 0.8660
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    let mvbn_x = ox + r * 0.5
    let mvbn_y = oy - r * 0.8660
    step-panel([Stap 2: $-underline(V)_("bn")$ ($180 degree$ om)], ox: ox, oy: oy, w: 5.1cm)[
      // 180° flip arc from V_bn (-120°) around right side to -V_bn (+60°)
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: (paint: rgb("#0F766E"), thickness: 0.8pt, dash: "dotted"),
        curve.move((-0.31cm, 0.537cm)),
        curve.cubic((0.40cm, 0.85cm), (0.85cm, 0.12cm), (0.31cm, -0.537cm)),
      ))
      #place(top + left, dx: ox + 0.55cm, dy: oy - 0.52cm, text(size: 6.1pt, weight: "semibold", fill: rgb("#0F766E"))[$+180 degree$])

      // Subtle V_cn & V_bn
      #vec-arrow(ox, oy, vcn_x, vcn_y, color: rgb("#C4B5FD"), lw: 1.2pt)
      #vec-arrow(ox, oy, vbn_x, vbn_y, color: rgb("#94A3B8"), lw: 1.3pt, dash: "dashed")
      #vec-arrow(ox, oy, van_x, van_y, color: rgb("#004070"), lw: 1.9pt)
      #vec-arrow(ox, oy, mvbn_x, mvbn_y, color: rgb("#0F766E"), lw: 1.9pt)

      #place(top + left, dx: van_x - 0.38cm, dy: van_y + 0.14cm, text(size: 7.4pt, weight: "bold", fill: rgb("#004070"))[$underline(V)_("an")$])
      #place(top + left, dx: vbn_x - 0.50cm, dy: vbn_y + 0.08cm, text(size: 7.0pt, fill: rgb("#64748B"))[$underline(V)_("bn")$])
      #place(top + left, dx: vcn_x - 0.45cm, dy: vcn_y - 0.32cm, text(size: 6.8pt, fill: rgb("#A78BFA"))[$underline(V)_("cn")$])
      #place(top + left, dx: mvbn_x - 0.25cm, dy: mvbn_y - 0.40cm, text(size: 7.4pt, weight: "bold", fill: rgb("#0F766E"))[$-underline(V)_("bn")$])
      #place(top + left, dx: mvbn_x - 0.12cm, dy: mvbn_y - 0.65cm, text(size: 6.3pt, fill: rgb("#0F766E"))[$+60 degree$])
    ]
  },

  // Separator arrow
  box(width: 0.65cm)[#align(center)[#text(size: 13pt, weight: "bold", fill: rgb("#94A3B8"))[$arrow.r$]]],

  // ===== STAP 3: Kop-staartmethode -> V_ab =====
  {
    let ox = 1.45cm
    let van_x = ox + r
    let van_y = oy
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    let mvbn_x = ox + r * 0.5
    let mvbn_y = oy - r * 0.8660
    let vab_x = ox + r * 1.5
    let vab_y = oy - r * 0.8660
    step-panel([Stap 3: Kop-staart $arrow.r$ $underline(V)_("ab")$], ox: ox, oy: oy, w: 5.55cm)[
      // Subtle reference guides
      #vec-arrow(ox, oy, vcn_x, vcn_y, color: rgb("#DDD6FE"), lw: 1.0pt)
      #seg(mvbn_x, mvbn_y, vab_x, vab_y, color: rgb("#CBD5E1"), lw: 0.8pt, dash: "dashed")

      // Angle arc for +30°
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.9pt + rgb("#B91C1C"),
        curve.move((0.88cm, 0cm)),
        curve.cubic((0.88cm, -0.16cm), (0.83cm, -0.31cm), (0.762cm, -0.44cm)),
      ))
      #place(top + left, dx: ox + 0.94cm, dy: oy - 0.36cm, text(size: 6.5pt, weight: "bold", fill: rgb("#B91C1C"))[$+30 degree$])

      // Head-to-tail: V_an + (-V_bn) = V_ab
      #vec-arrow(ox, oy, van_x, van_y, color: rgb("#004070"), lw: 1.9pt)
      #vec-arrow(van_x, van_y, vab_x, vab_y, color: rgb("#0F766E"), lw: 1.7pt, dash: "dashed")
      #vec-arrow(ox, oy, vab_x, vab_y, color: rgb("#B91C1C"), lw: 2.1pt)

      #place(top + left, dx: van_x - 0.42cm, dy: van_y + 0.14cm, text(size: 7.4pt, weight: "bold", fill: rgb("#004070"))[$underline(V)_("an")$])
      #place(top + left, dx: van_x + 0.46cm, dy: oy - 0.56cm, text(size: 6.8pt, weight: "bold", fill: rgb("#0F766E"))[$-underline(V)_("bn")$])
      #place(top + left, dx: vab_x + 0.08cm, dy: vab_y - 0.27cm, text(size: 7.8pt, weight: "bold", fill: rgb("#B91C1C"))[$underline(V)_("ab")$])
      #place(top + left, dx: vab_x + 0.08cm, dy: vab_y + 0.10cm, text(size: 6.2pt, fill: rgb("#B91C1C"))[$199","19 angle 30 degree$])
      #place(top + left, dx: vcn_x - 0.38cm, dy: vcn_y - 0.30cm, text(size: 6.4pt, fill: rgb("#C4B5FD"))[$underline(V)_("cn")$])

      // Bottom formula
      #place(bottom + center, dy: -0.22cm, text(size: 6.6pt, fill: rgb("#334155"))[$underline(V)_("ab") = underline(V)_("an") - underline(V)_("bn") = underline(V)_("an") + (-underline(V)_("bn"))$])
    ]
  },
)
