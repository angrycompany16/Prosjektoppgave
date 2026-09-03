#import "conf.typ": statement

#set document(
  title: [Project Thesis Institute of Technical Cybernetics - Davipe]
)

#align(center + horizon,
    title()
)

#show heading: set text(
  size: 1em,
  weight: "semibold",
)
#show heading: smallcaps

#pagebreak()
#outline()
#pagebreak()

#page(margin: (
  top: 20em,
  x: 14em,
))[
  = Abstract <sec-abstract>

  This (paper? Project) introduced the theory of geometric control theory, as well as the
  extension of the control barrier function framework to this setting.

  #lorem(100)

  Norsk versjon.
]

#pagebreak()

#page(margin: (
  top: 20em,
))[
  = Introduction <sec-introduction>

  There is a lot of theory in this paper.
]

#set heading(numbering: "1.")

= Preliminaries <sec-prelims>

#statement(
  title: "B theorem", 
  [
    Let $A$ be a.
    Then the complex-valued points of $A$ are in bijection with the set of field automorphisms
    $phi.alt$ of the underlying field $K$.
  ], 
  [
  #lorem(100)

  #lorem(100)
  ]
)

#statement(
  title: "", 
  type: "Corollary",
  ignoreProof: true,
  [
    Turns out that everything is easy! And we don't even need to prove it!
  ], [

  ]
)

== Differential geometry

We explain the theory of manifolds and vector bundles.

=== Topological spaces & Manifolds

Define topological space, manifold etc.

=== Bundles

Define vector bundle, section, etc.

=== Tangent and cotangent spaces

Define tangent / cotangent spaces, etc.

== Semialgebraic optimization theory

== Control Barrier Functions in the classical setting



= Theory <sec-theory>


= Results <sec-results>

Som beskrevet i @sec-theory implementerte vi Sheikh-Yerbuti integralet. Vi beregnet opp til
svært høy nøyaktighet integralet av $x^2$.

= Conclusion

We use @semialgebraic and @bundles.


= Bibliography

#bibliography("bibliography.bib")
