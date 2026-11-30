#import "@preview/cetz:0.4.2"

#set page(width: auto, height: auto, margin: 14pt)
#set text(fill: black, font: "New Computer Modern", size: 11pt)

// ---------- small vector helpers (plain arrays) ----------
#let add(a, b) = a.zip(b).map(((u, v)) => u + v)
#let sub(a, b) = a.zip(b).map(((u, v)) => u - v)
#let mul(a, k) = a.map(u => u * k)
#let unit(a) = mul(a, 1 / calc.sqrt(a.at(0) * a.at(0) + a.at(1) * a.at(1)))

// ---------- the immersed curve ----------
// Interpolation points (traced in pixel coords, y down), then mapped to cm.
// Path: left end -> P -> clockwise around the loop -> P again -> right end.
#let pts = (
  (95, 275), (135, 222), (185, 180), (235, 160), (262, 166), (284, 190),
  (290, 220), (276, 252), (248, 266), (224, 250), (216, 215), (228, 182),
  (255, 162), (300, 149), (345, 147), (395, 163), (430, 215),
).map(((x, y)) => ((x - 95) / 50, (275 - y) / 50))

// Catmull–Rom -> explicit cubic Béziers, so tangents are exact.
#let n = pts.len()
#let segs = range(n - 1).map(i => {
  let p0 = pts.at(calc.max(i - 1, 0))
  let p1 = pts.at(i)
  let p2 = pts.at(i + 1)
  let p3 = pts.at(calc.min(i + 2, n - 1))
  (p1, add(p1, mul(sub(p2, p0), 1 / 6)), sub(p2, mul(sub(p3, p1), 1 / 6)), p2)
})

// Point and velocity on segment i at parameter t.
#let at(i, t) = {
  let (a, b, c, d) = segs.at(i)
  let u = 1 - t
  let p = add(add(mul(a, u * u * u), mul(b, 3 * u * u * t)),
              add(mul(c, 3 * u * t * t), mul(d, t * t * t)))
  let v = add(add(mul(sub(b, a), 3 * u * u), mul(sub(c, b), 6 * u * t)),
              mul(sub(d, c), 3 * t * t))
  (p, v)
}

#let arrow-mark = (end: "straight", scale: 0.75)

#let immersed() = {
  import cetz.draw: *
  merge-path(stroke: black + 0.7pt, {
    for (a, b, c, d) in segs { bezier(a, d, b, c) }
  })
}

#let tangent(i, t, len) = {
  import cetz.draw: *
  let (p, v) = at(i, t)
  line(p, add(p, mul(unit(v), len)), mark: arrow-mark)
}

// ---------- data ----------
// Fig 4.4: a smooth field on the whole plane (tail, head).
#let field = (
  ((0.2, 2.5), (-0.9, 3.9)),   ((1.6, 3.26), (0.7, 4.76)),
  ((3.8, 3.4), (3.06, 5.14)),  ((5.54, 3.06), (5.0, 4.9)),
  ((1.4, 1.86), (0.26, 3.44)), ((5.2, 2.6), (4.46, 4.2)),
  ((6.7, 1.26), (6.3, 3.0)),   ((0.2, 0.4), (-1.0, 1.34)),
  ((2.1, -0.74), (1.06, 0.5)), ((3.8, -0.8), (1.6, 2.2)),
  ((3.2, 2.26), (2.4, 3.6)),   ((5.26, 0.5), (4.6, 2.14)),
)

// Fig 4.5: tangent vectors (segment, t, length).
// The self-crossing P is segment 3 @ t≈0.6975 and segment 12 @ t=0:
// two different tangent vectors at the same point => not extendible.
#let tangents = (
  (0, 0, 2.8),
  (12, 0, 1.4),
  (3, 0.6975, 1.3),
  (9, 0.7, 0.9),
  (7, 0.4, 1.25),
  (15, 0, 0.85),
)

// ---------- figure ----------
#let fig_vector_fields = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  set-style(stroke: black + 0.6pt)

  group({
    immersed()
    for (a, b) in field { line(a, b, mark: arrow-mark) }
    content((2.9, -1.55), [Fig. 4.4:#h(0.5em)Extendible vector field])
  })

  group({
    translate((8.7, 0))
    immersed()
    for (i, t, l) in tangents { tangent(i, t, l) }
    content((3.8, -1.55), [Fig. 4.5:#h(0.5em)Nonextendible vector field])
  })
})
