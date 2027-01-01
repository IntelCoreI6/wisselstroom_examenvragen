#set page(width: 17.85cm, height: 6.35cm, margin: 0.25cm, fill: white)
#set text(font: ("Segoe UI", "Inter", "Liberation Sans"), size: 7.4pt, fill: rgb("#0F172A"))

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

#let seg(x0, y0, x1, y1, color: rgb("#94A3B8"), lw: 0.85pt, dash: "dashed") = {
  place(top + left, dx: 0cm, dy: 0cm, curve(
    stroke: (paint: color, thickness: lw, dash: dash),
    curve.move((x0, y0)),
    curve.line((x1, y1)),
  ))
}

#let step-panel(title, subtitle, ox: 2.0cm, oy: 2.9cm, w: 5.25cm, content) = {
  box(
    width: w,
    height: 5.75cm,
    fill: rgb("#F8FAFC"),
    stroke: 0.6pt + rgb("#CBD5E1"),
    radius: 3pt,
  )[
    #place(top + left, dx: 0.24cm, dy: 0.16cm, text(size: 7.5pt, weight: "bold", fill: rgb("#004070"))[#title])
    #place(top + left, dx: 0.24cm, dy: 0.50cm, text(size: 6.2pt, fill: rgb("#475569"))[#subtitle])
    // Axes
    #place(top + left, dx: 0.30cm, dy: oy, line(length: w - 0.60cm, stroke: 0.5pt + rgb("#CBD5E1")))
    #place(top + left, dx: ox, dy: 0.92cm, line(angle: 90deg, length: 4.1cm, stroke: 0.5pt + rgb("#CBD5E1")))
    #content
    #place(top + left, dx: ox - 0.06cm, dy: oy - 0.06cm, circle(radius: 0.06cm, fill: rgb("#0F172A")))
  ]
}

// Common scale inside each panel (115 V -> r = 1.48 cm)
#let r = 1.48cm
#let oy = 3.10cm

// Colors
#let c-van  = rgb("#004070")
#let c-vbn  = rgb("#475569")
#let c-vcn  = rgb("#7C3AED")
#let c-mvbn = rgb("#0F766E")
#let c-vab  = rgb("#B91C1C")

#grid(
  columns: (5.20cm, 0.58cm, 5.20cm, 0.58cm, 5.75cm),
  gutter: 0pt,
  align: horizon,

  // ===== STAP 1: De 3 sterfasoren =====
  {
    let ox = 2.25cm
    let van_x = ox + r
    let van_y = oy
    let vbn_x = ox - r * 0.5
    let vbn_y = oy + r * 0.8660
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    step-panel(
      "Stap 1: De 3 sterfasoren",
      [Gelijk lang ($115$ V), $120 degree$ verschoven],
      ox: ox, oy: oy, w: 5.20cm,
    )[
      // 120° arcs
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.75pt + rgb("#94A3B8"),
        curve.move((0.46cm, 0cm)),
        curve.cubic((0.46cm, 0.30cm), (0.12cm, 0.52cm), (-0.23cm, 0.398cm)),
      ))
      #place(top + left, dx: ox + 0.14cm, dy: oy + 0.44cm, text(size: 6.1pt, fill: rgb("#475569"))[$-120 degree$])
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.75pt + rgb("#94A3B8"),
        curve.move((0.46cm, 0cm)),
        curve.cubic((0.46cm, -0.30cm), (0.12cm, -0.52cm), (-0.23cm, -0.398cm)),
      ))
      #place(top + left, dx: ox + 0.12cm, dy: oy - 0.68cm, text(size: 6.1pt, fill: rgb("#475569"))[$+120 degree$])

      // All 3 solid vectors
      #vec-arrow(ox, oy, vcn_x, vcn_y, color: c-vcn, lw: 1.7pt)
      #vec-arrow(ox, oy, vbn_x, vbn_y, color: c-vbn, lw: 1.7pt)
      #vec-arrow(ox, oy, van_x, van_y, color: c-van, lw: 1.9pt)

      // Labels
      #place(top + left, dx: van_x - 0.38cm, dy: van_y + 0.13cm, text(size: 7.3pt, weight: "bold", fill: c-van)[$underline(V)_("an")$])
      #place(top + left, dx: van_x - 0.58cm, dy: van_y + 0.44cm, text(size: 6.1pt, fill: c-van)[$115 angle 0 degree$])

      #place(top + left, dx: vbn_x - 0.50cm, dy: vbn_y + 0.08cm, text(size: 7.3pt, weight: "bold", fill: c-vbn)[$underline(V)_("bn")$])
      #place(top + left, dx: vbn_x - 0.88cm, dy: vbn_y + 0.40cm, text(size: 6.1pt, fill: c-vbn)[$115 angle -120 degree$])

      #place(top + left, dx: vcn_x - 0.48cm, dy: vcn_y - 0.34cm, text(size: 7.3pt, weight: "bold", fill: c-vcn)[$underline(V)_("cn")$])
      #place(top + left, dx: vcn_x - 0.86cm, dy: vcn_y - 0.62cm, text(size: 6.1pt, fill: c-vcn)[$115 angle +120 degree$])
    ]
  },

  // Separator arrow
  box(width: 0.58cm)[#align(center)[#text(size: 13pt, weight: "bold", fill: rgb("#64748B"))[$arrow.r$]]],

  // ===== STAP 2: -V_bn tekenen (alle 3 blijven staan!) =====
  {
    let ox = 2.25cm
    let van_x = ox + r
    let van_y = oy
    let vbn_x = ox - r * 0.5
    let vbn_y = oy + r * 0.8660
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    let mvbn_x = ox + r * 0.5
    let mvbn_y = oy - r * 0.8660
    step-panel(
      [Stap 2: $-underline(V)_("bn")$ tekenen],
      [We zoeken $underline(V)_("an") - underline(V)_("bn")$: draai $underline(V)_("bn")$ $180 degree$ om],
      ox: ox, oy: oy, w: 5.20cm,
    )[
      // 180° flip arc from V_bn (-120°) around right side to -V_bn (+60°)
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: (paint: c-mvbn, thickness: 0.9pt, dash: "dotted"),
        curve.move((-0.30cm, 0.52cm)),
        curve.cubic((0.40cm, 0.82cm), (0.82cm, 0.12cm), (0.30cm, -0.52cm)),
      ))
      #place(top + left, dx: ox + 0.54cm, dy: oy - 0.49cm, text(size: 6.1pt, weight: "bold", fill: c-mvbn)[$+180 degree$])

      // ALL 3 original vectors stay clearly visible!
      #vec-arrow(ox, oy, vcn_x, vcn_y, color: c-vcn, lw: 1.55pt)
      #vec-arrow(ox, oy, vbn_x, vbn_y, color: c-vbn, lw: 1.55pt)
      #vec-arrow(ox, oy, van_x, van_y, color: c-van, lw: 1.9pt)
      // NEW vector: -V_bn
      #vec-arrow(ox, oy, mvbn_x, mvbn_y, color: c-mvbn, lw: 1.95pt)

      // Labels
      #place(top + left, dx: van_x - 0.38cm, dy: van_y + 0.13cm, text(size: 7.3pt, weight: "bold", fill: c-van)[$underline(V)_("an")$])
      #place(top + left, dx: vbn_x - 0.50cm, dy: vbn_y + 0.08cm, text(size: 7.2pt, weight: "bold", fill: c-vbn)[$underline(V)_("bn")$])
      #place(top + left, dx: vbn_x - 0.88cm, dy: vbn_y + 0.40cm, text(size: 6.1pt, fill: c-vbn)[$-120 degree$])
      #place(top + left, dx: vcn_x - 0.48cm, dy: vcn_y - 0.34cm, text(size: 7.2pt, weight: "bold", fill: c-vcn)[$underline(V)_("cn")$])
      #place(top + left, dx: mvbn_x - 0.24cm, dy: mvbn_y - 0.36cm, text(size: 7.3pt, weight: "bold", fill: c-mvbn)[$-underline(V)_("bn")$])
      #place(top + left, dx: mvbn_x - 0.12cm, dy: mvbn_y - 0.65cm, text(size: 6.2pt, weight: "semibold", fill: c-mvbn)[$+60 degree$])
    ]
  },

  // Separator arrow
  box(width: 0.58cm)[#align(center)[#text(size: 13pt, weight: "bold", fill: rgb("#64748B"))[$arrow.r$]]],

  // ===== STAP 3: Kop-staart -> V_ab (ALLE vectoren blijven staan!) =====
  {
    let ox = 1.65cm
    let van_x = ox + r
    let van_y = oy
    let vbn_x = ox - r * 0.5
    let vbn_y = oy + r * 0.8660
    let vcn_x = ox - r * 0.5
    let vcn_y = oy - r * 0.8660
    let mvbn_x = ox + r * 0.5
    let mvbn_y = oy - r * 0.8660
    let vab_x = ox + r * 1.5
    let vab_y = oy - r * 0.8660
    step-panel(
      [Stap 3: Kop-staart $arrow.r$ $underline(V)_("ab")$],
      [Leg $-underline(V)_("bn")$ kop-aan-staart op $underline(V)_("an")$],
      ox: ox, oy: oy, w: 5.75cm,
    )[
      // Parallelogram guide from tip of -V_bn to tip of V_ab (shows parallel shift!)
      #seg(mvbn_x, mvbn_y, vab_x, vab_y, color: rgb("#94A3B8"), lw: 0.8pt, dash: "dashed")

      // Angle arc for +30°
      #place(top + left, dx: ox, dy: oy, curve(
        stroke: 0.95pt + c-vab,
        curve.move((0.86cm, 0cm)),
        curve.cubic((0.86cm, -0.15cm), (0.81cm, -0.30cm), (0.745cm, -0.43cm)),
      ))
      #place(top + left, dx: ox + 0.92cm, dy: oy - 0.36cm, text(size: 6.4pt, weight: "bold", fill: c-vab)[$+30 degree$])

      // ALL 4 previous vectors stay clearly visible!
      #vec-arrow(ox, oy, vcn_x, vcn_y, color: c-vcn, lw: 1.45pt)
      #vec-arrow(ox, oy, vbn_x, vbn_y, color: c-vbn, lw: 1.45pt)
      #vec-arrow(ox, oy, mvbn_x, mvbn_y, color: c-mvbn, lw: 1.6pt)
      #vec-arrow(ox, oy, van_x, van_y, color: c-van, lw: 1.9pt)

      // Shifted copy of -V_bn (head-to-tail at tip of V_an)
      #vec-arrow(van_x, van_y, vab_x, vab_y, color: c-mvbn, lw: 1.75pt, dash: "dashed")

      // Resulting vector V_ab
      #vec-arrow(ox, oy, vab_x, vab_y, color: c-vab, lw: 2.1pt)

      // Labels
      #place(top + left, dx: van_x - 0.38cm, dy: van_y + 0.13cm, text(size: 7.2pt, weight: "bold", fill: c-van)[$underline(V)_("an")$])
      #place(top + left, dx: vbn_x - 0.48cm, dy: vbn_y + 0.08cm, text(size: 7.0pt, weight: "bold", fill: c-vbn)[$underline(V)_("bn")$])
      #place(top + left, dx: vcn_x - 0.46cm, dy: vcn_y - 0.32cm, text(size: 7.0pt, weight: "bold", fill: c-vcn)[$underline(V)_("cn")$])
      #place(top + left, dx: mvbn_x - 0.32cm, dy: mvbn_y - 0.36cm, text(size: 7.0pt, weight: "bold", fill: c-mvbn)[$-underline(V)_("bn")$])
      #place(top + left, dx: van_x + 0.44cm, dy: oy - 0.56cm, text(size: 6.7pt, weight: "bold", fill: c-mvbn)[$-underline(V)_("bn")$])
      #place(top + left, dx: vab_x + 0.09cm, dy: vab_y - 0.28cm, text(size: 7.6pt, weight: "bold", fill: c-vab)[$underline(V)_("ab")$])
      #place(top + left, dx: vab_x + 0.09cm, dy: vab_y + 0.10cm, text(size: 6.1pt, fill: c-vab)[$199","19 angle 30 degree$])

      // Bottom formula
      #place(bottom + center, dy: -0.20cm, text(size: 6.5pt, fill: rgb("#334155"))[$underline(V)_("ab") = underline(V)_("an") - underline(V)_("bn") = underline(V)_("an") + (-underline(V)_("bn"))$])
    ]
  },
)
