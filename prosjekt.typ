#import "conf.typ" as conf: statement, definition, remark, example, proposition, note, setup, theorem, namedproposition, problem, lemma, corollary, proofcorollary, evaluated
#import "@preview/cetz:0.5.3"
#import "images/vector-fields.typ" : fig_vector_fields
#set document(
  title: [Geometric mechanics and control barrier functions]
)
#set text(size: 11pt)

#show: setup
#show math.equation.where(block: false): box

#show heading.where(level: 1): it => {
  counter(math.equation).update(0)
  it
}

#show heading.where(level: 1): it => {
  counter("statement").update(0)
  it
}

#align(center + horizon,
    title()
)

#show heading: set text(
  size: 1em,
  weight: "semibold",
)
#show heading: smallcaps

#show link: set text(font: "DejaVu Sans Mono", size: 0.85em)

#pagebreak()
#outline()
#pagebreak()

#page(margin: (
  top: 20em,
  x: 14em,
))[
  = Abstract <sec-abstract>

  This project thesis aims to serve as an introduction to the theory of geometric control,
  in particular a modern differential-geometric reformulation of the theory of Control 
  Barrier Functions (CBFs). We also introduce basic notions from geometric mechanics.

  Denne prosjektoppgaven har som mål å introdusere feltet geometrisk kontrollteori, 
  i form av en moderne differensialgeometrisk reformulering av den klassiske 
  Control Barrier Function (CBF)-teorien. Som en del av oppgaven vil også fundamentale
  begreper fra geometrisk mekanikk bli introdusert.
]

#pagebreak()
#counter(page).update(1)
#set page(numbering: "1 of 1")

#page(margin: (
  top: 20em,
))[
  = Introduction <sec-introduction>

  The theory of Control Barrier Functions for control systems is a well-known framework
  for ensuring the safety of some (usually nonlinear) system. Its applications are wide
  and far-reaching thanks to the relatively simple nature of the theory, and the inherent
  usefulness of ensuring the safety of a control system. 

  Meanwhile, the setting of Geometric Control Theory presents a more sophisticated mathematical
  model for a nonlinear control system, where the geometry of the state and input spaces
  is accounted for in a proper, rigorous way. This sees applications in, for instance, robotics
  and aerospace engineering, where the state space is most naturally considered as a manifold
  (or possibly a Lie group). @bundles generalizes Control Barrier Functions to the geometric 
  case, and provides a backstepping method for generating CBFs for mechanical systems. 

  This thesis is organized as follows: We start by introducing fundamental notions from
  differential geometry. In the interest of not writing a textbook, we shall be very brief 
  in these explanations. Following this, we will (very briefly) introduce the classical
  Euclidean theory of control barrier functions. The last section ties together all the
  preceding theory, generalizing the CBF theory from @sec-classical-cbf in the 
  language of @sec-prelims. The thesis ends with a simulated 
  example: We consider an underactuated satellite, derive computable expressions for the 
  equations of motion, and simulate these numerically using Python.

  Finally, a word on motivation: To many people this framework may seem like a 
  complete mess of abstract and unnecessary nonsense. Indeed, when doing practical simulations
  the equations often reduce to more tractable and familiar Euclidean equations, as we will
  see later on. The motivation for the more abstract framework we present is twofold. First,
  complicated equations such as the equations of motion are often simpler to write in our
  setting. Much more importantly, however, this abstract setting can lead to genuinely new 
  discoveries. As an example, consider a cat dropped from an upside down position. It is
  well-known that cats always land on all fours, and indeed repeating this experiment at home
  verifies this fact. This is not possible in the usual Euler-Lagrange Euclidean framework, 
  since only external forces and torques can change the orientation of the object. The 
  phenomenon is only visible when one accounts for the geometry of the body. The change
  arises due to the so-called _holonomy_ of the connection. Unfortunately we cannot discuss 
  this in any detail in this thesis, but the interested reader may have a look at chapter
  9 of @gauge_theory_of_the_falling_cat, although it is very technical. 
]

#set heading(numbering: "1.") 

= Notation and conventions <sec-notation>

We denote subset inclusion by $subset$, even if the inclusion may not be strict. If the 
inclusion is in fact strict, we shall be explicit about saying so. When we say _smooth_, 
this will usually have the standard meaning of $C^oo$. However, most of the theory in this
thesis can also be adapted to a $C^k$-setting without much issue.

If $A supset B$ is a subset, we will denote the set difference by either $A backslash B$ or
$A - B$, both meaning ${a in A | a in.not B}$.

All our manifolds will be real, which also means that unless explicitly stated otherwise,
any vector spaces will be taken over $RR$.

$cal(C)$ will denote a safe set, while $cal(D)$ will be an open neighbourhood around it.

#pagebreak()

#set math.equation(numbering: "(1.1)")

= Preliminaries of differential geometry <sec-prelims>

This section intends to cover the notation, definitions and some of the most
fundamental results that this thesis depends on. We will mainly follow
@leesmooth and @leeriem, and we do not cover the basics of point set topology. Hence we assume
that the reader is familiar with the definitions of topological spaces, continuous maps, bases
of topological spaces, Hausdorff spaces, etc. We must also assume a very small amount of 
abstract algebra from the reader: We have to talk about groups, homomorphisms and 
group actions, moreover we will occasionally encounter _rings_ and _modules_. However,
no deep knowledge beyond the definitions will be required, so the reader can easily
look these terms up whenever they occur. Ere long, these abstract notions shall become
concrete geometric objects!

In the interest of somewhat limiting the length of this thesis, there will mostly be 
definitions and constructions, without too many actual computations or results. 

== Smooth Manifolds

The most basic and central notion of differential geometry is that of a manifold.

#definition(
  "Manifold",
  [
    A ($r$-times differentiable) _manifold_ is a topological space $X$ that is Hausdorff and 
    second countable, equipped with a $cal(C)^r$ atlas. That is, a collection 
    ${(U_i, phi_i)}_(i in I)$ of open subsets $U subset X$ that cover $X$, and continuous maps
    $phi_i : U_i --> RR^n$ for some $n$ (independent of $i$) that are homeomorphic onto their 
    images. These so-called _charts_ are required to have $cal(C)^r$ transition maps:
    for $(U_i, phi_i), (U_j, phi_j)$, the composition 
    $
      phi_i (U_i inter U_j) attach(-->, t: phi_i^(-1))
      U_i inter U_j attach(-->, t: phi_j) 
      phi_j (U_i inter U_j)
    $
    is $r$ times differentiable as a map of open subsets of $RR^n$. The value $n$ is called the
    _dimension_ of the manifold.
  ],
  label: <def_manifold>
)

Manifolds are thought of as objects that locally look like $RR^n$, but may have a different 
structure globally. Thanks to this we can transfer tools of calculus from $RR^n$ to manifolds,
however this requires us to lay down some more groundwork first.

Note that most of the time we will be assuming our manifolds to be $C^oo$. This is typically
referred to as a smooth manifold.

#example("The circle", [
  Consider as a first example the 1-sphere (circle), which we will define as 
  $S^1 = {x in RR^2 | norm(x)_2 = 1}$, equipped with the subspace topology from $RR^2$. 
  Let $U_1 = S^1 backslash {(0, 1)}, U_2 = S^1 backslash {(0, -1)}$ be two subsets of
  $S^1$. Clearly these give an open cover. Now define homeomorphisms $phi_i : U_i --> RR$ by
  _stereographic projection_ #footnote([It is defined as $phi_1 (x, y) = x / (1 - y)$, 
  and $phi_2 (x, y) = x / (1 + y)$. One can show that this is a homeomorphism and that
  the transition maps are smooth.]). Then the $(U_i, phi_i)$ give charts for $S^1$, which
  makes it into a smooth manifold.

  We see that this manifold is 1-dimensional, even though it lives in $RR^2$. That is because 
  it has no "thickness", or because it is locally described by a single coordinate.
], label: <ex-circle-mfld>)

#example("Euclidean space", [
  A tautological example is $RR^n$ with the single chart $(RR^n, id_(RR^n))$.
])

#example("Projective space", [
  The $n$-th real projective space is the topological space consisting of lines through the
  origin. More precisely, it is described by a quotient of $RR^(n+1) backslash {0}$
  where two points $x, y$
  are identified if $(x_0, .., x_n) = lambda(y_0, ..., y_n)$ for some $0 != lambda in RR$.
  We denote the class of a point $x$ by $[x_0:...:x_n]$. The correct way to view this is
  as the line in $RR^(n + 1)$ that goes through the origin and the point $x$. Denote this
  space by $RR P^n$.

  We give $RR P^n$ the quotient topology from $RR^(n + 1)$ and pick a cover as follows. Set
  $U_i = {[x_0 : ... : x_n] in RR P^n | x_i != 0}$. This is an open subset, and since any
  line $[x_0 : ... : x_n]$ must have at least one nonzero coordinate, these give a cover of
  $RR P^n$. The assignment $phi_i : U_i --> RR^n$ given by 
  $phi_i ([x_0 : ... : x_n]) = (x_0 / x_i, ..., hat(x_i / x_i), ... , x_n / x_i)$
  (where we exclude the coordinate $x_i / x_i$)
  provides a homeomorphism 
  $U_i tilde.equiv RR^n$ so that the transition maps are smooth and hence we get charts
  for $RR P^n$.

  This example is a classical one, and is heavily studied in other areas of mathematics due
  to its rich geometric structure.
])

Using these definitions we can now talk about what a smooth map $f : M --> RR$ should mean.
Intuitively, we want to check smoothness on charts where we can just consider Euclidean maps.

#definition([Smooth map into $RR$], [
  A continuous map $f: M --> RR$ is called _smooth at a point_ $p in M$ if there is a chart
  $(U, phi.alt)$ such that $p in U$ and the composition 

  $
    phi (U) attach(-->, t: phi^(-1))
    U attach(-->, t: f|_U) 
    f(U)
  $
  is smooth (note that this is a map of subsets of $RR^n$, and that $phi (U)$ is an open subset 
  of $RR^n$, so that it actually makes sense to talk about smoothness). $f$ is said to be 
  _smooth_ if it is smooth at every point $p in M$. 
])

#remark([
  It is a classical exercise to show that the notion of smoothness at a point is independent
  of the choice of chart containing that point. This is not obvious from the definition.
])

This definition also extends easily to the case where $f : M --> RR^k$. 

#note([
  We denote the set of smooth maps $f : M --> RR$
  by $C^oo (M)$. Note that since sums of smooth functions and constant multiples of smooth
  functions are smooth, the set $C^oo (M)$ forms an $RR$-vector space. In fact, one can
  show that the product of two smooth functions is smooth, meaning that $C^oo (M)$ can also
  be viewed as both a ring and an associative algebra over $RR$.
])

As we can see, smoothness properties on manifolds come from taking some charts and then 
considering the map one gets on Euclidean space, where smoothness has its familiar definition.

Hence we arrive at the notion of a smooth map of manifolds.

#definition("Smooth map of manifolds", [
  Suppose $M, N$ are smooth manifolds. Then a function $F: M --> N$ is called _smooth at a
  point_ $p in M$ if there exist charts $(U, phi)$ with $p in U$ and $(V, psi)$ containing 
  $F(p)$ such that $F(U) subset V$ and the composite 

  $
    phi (U) attach(-->, t: phi^(-1))
    U attach(-->, t: F|_U) 
    V attach(-->, t: psi)
    psi(V)
  $

  is a smooth map in Euclidean space. $F$ is called _smooth_ if it is smooth for all $p in M$.
])

Notice that we did not assume anything about continuity in the definition above, 
and so a priori a smooth map could be discontinuous. However,
it is an easy exercise to show that smoothness implies continuity, as one should expect.

It is also easy to see that for open subsets $U, V subset RR^n$, this just recovers the 
usual definition of smoothness.

When working with control theory, it is often useful to have a notion of Lipschitz
continuity. As it turns out, this is not possible on a smooth manifold without further
structure. However, as manifolds are locally Euclidean, we can transfer the notion of local
Lipschitz continuity to a smooth manifold with almost no effort.

#definition("Local Lipschitz continuity", [
  A map $f : M --> N$ of smooth manifolds is _locally Lipschitz_ if it is continuous, and
  for every $p in M$ there are charts $(U, phi)$ containing $p$ and $(V, psi)$ containing
  $f(p)$ with $f(U) subset V$, and the composition
  $
    psi compose f compose phi^(-1) : RR^n --> RR^m
  $
  a locally Lipschitz continuous map.
])

== Tangent and cotangent spaces

Having defined smooth maps on manifolds indicates that there should be some notion of taking
derivatives of, say, a smooth function $f : M --> RR$. In Euclidean space this is easy:
we have the familiar directional derivatives. It is important to note that they come both
in the form of a "local" derivative at $p$, i.e. something like $partial / (partial x_i)|_p$
which gives a scalar value, as well as a "global" derivative $partial / (partial x_i)$ that 
produces a new function from the input.

To extend these notions to manifolds, we must first attach a set of tangent vectors to our 
manifold, to say something about which directions we can take derivatives in. 
This will be done using a 
generalized form of directional derivatives, where we use the Leibniz rule as the main 
property we wish to abstract.

To begin with, we define the space of tangent vectors at a point.

#definition("Tangent space at a point", [
  If $M$ is a smooth manifold, the _tangent space at a point_ $p in M$ is the vector space
  of derivations of $C^oo (M)$ at $p$. That is, $T_p M$ consists of $RR$-linear maps 
  $D: C^oo (M) --> RR$ that satisfy the product rule

  $
    D(f g) = f(p) D(g) + g(p) D(f)
  $

  for all $f, g in C^oo (M)$.
])

The dual vector space $T^*_p M := (T_p M)^*$ is called the cotangent space. In general we
will mostly be doing operations on the tangent space (which has the benefit of being
more intuitively understandable), however sometimes cotangent spaces will also appear.

#note([
  Importantly, there is a natural way to combine a cotangent vector with a tangent vector. 
  If $v in T_p M$ and $xi in T^*_p M$, then since $xi$ is a linear map $T_p M --> RR$, we may
  evaluate it on $v$. 
  Many authors denote this by $chevron xi; v chevron.r = xi(v)$. We will avoid this for the
  most part, but in a few instances this way of writing can provide a "notational hint". 
])

#example("Tangent vectors in Euclidean space", [
  The definition of the tangent space may seem strange and unintuitive at first. However,
  if one agrees that an open subset $U$ of some Euclidean space $RR^n$ should have a tangent 
  space that is just a copy of $RR^n$ itself 
  (since in an open set we can take directional derivatives in any direction we want), 
  then one may notice that the assignment
  $
    v in RR^n arrow.bar D_v
  $
  where $(D_v f) (x) := d / (d t) f(x + t v)|_(t = 0) = v dot gradient f $ is the familiar
  directional derivative (which is easily seen to be a derivation of $C^oo (U)$),
  is in fact a vector space isomorphism. Hence the directional derivatives recover
  the standard $RR^n$ tangent spaces in the Euclidean case.
])

#figure(
  image(
    "images/Image_Tangent-plane.svg",
    width: 50%,
  ), 
  caption: [
    The tangent space of $S^2$ at a point.
    #link("https://commons.wikimedia.org/wiki/File:Image_Tangent-plane.svg", 
      [Alexwright at English Wikipedia], 
    ) Public domain, via Wikimedia Commons
  ],
)

It is usually not so easy to compute tangent spaces directly from the definition, but they 
are also usually well-behaved: For example, the tangent space $T_p S^n$ of the $n$-sphere
is, as one should expect, always isomorphic to $RR^n$. 

In general, the dimension of the tangent space is always equal to the dimension of the 
manifold.

Now that we have tangent spaces at each of the points of our manifolds, we can say what
it means to take the derivative (or differential) at a point of some smooth map of manifolds.

#definition("Differential at a point", [
  Let $F: M --> N$ be a smooth map of manifolds. For each $p in M$, we define a map
  $
    d F_p : T_p M --> T_(F(p)) N,
  $
  called the _differential at $p$_, as follows: Given $v in T_p M$, we let $d F_p (v)$
  be the derivation at $F(p)$ that acts on $f in C^oo (N)$ by the rule
  $
    d F_p (v) (f) = v(f compose F).
  $
])
It can be shown that this does in fact give a derivation. The construction is meant to be
analogous to the Jacobian in our familiar Euclidean setting. Indeed, the next example
shows that the differential agrees with the Jacobian matrix in this setting:

#example("Differentials agree with Jacobian", [
  Let $F : RR^n --> RR^m$ be a smooth map. If we pick some $p in RR^n$, the differential 
  becomes a map $d F_p : T_p RR^n --> T_F(p) RR^m$. Now the standard basis ${e_1, ..., e_n}$
  of $RR^n$ corresponds exactly to the basis
  $
    {evaluated(partial / (partial x_1))_p, ..., evaluated(partial / (partial x_n))_p}
  $ of 
  $T_p RR^n tilde.equiv RR^n$. We investigate the map on basis vectors. We have 
  $
    d F_p (evaluated(partial / (partial x_i))_p) (f) = 
    evaluated((partial f compose F) / (partial x_i))_p
    = sum_(j = 1)^m evaluated((partial F_j) / (partial x_i))_p 
    evaluated((partial f) / (partial y_j))_F(p),
  $
  which clearly means that when we represent $d F_p$ as a matrix we get
  $
    #let ddx(i, j) = {[$(partial F_#i) / (partial x_#j)$]}
    d F_p = mat(
      ddx(1, 1), ddx(1, 2), ..., ddx(1, n); 
      ddx(2, 1), ddx(2, 2), ..., ddx(2, n);
      dots.v, dots.v, ..., dots.v;
      ddx(m, 1), ddx(m, 2), ..., ddx(m, n);
    ),
  $
  which we of course recognize as nothing but the Jacobian matrix.
])

The chain rule can be stated very elegantly in terms of differentials.

#namedproposition("Chain rule", [
  Let $F : M --> N$, $G : N --> O$ be smooth maps of manifolds. If $p in M$, then 
  $
    d(G compose F)_p = d G_F(p) compose d F_p.
  $
], [
  Proposition 3.6 in @leesmooth.
], label: <prop-chain-rule>)

In order to take global derivatives we need to stitch together the tangent spaces into one
total tangent space. This gives the so-called _tangent bundle_.

#definition("Tangent bundle", [
  If $M$ is a smooth manifold, then the _tangent bundle_ is (as a set)

  $
    T M = product.co_(p in M) T_p M,
  $

  the disjoint union of the tangent spaces at each point. 
])

Likewise we get the cotangent bundle $T^* M = product.co_(p in M) T^*_p M$.

These spaces also come with a natural topology and atlas, which makes them into a smooth 
manifold (with dimension twice that of the original manifold). For details on this, 
see chapter 3 of @leesmooth.

This finally allows us to define the global differential of a map. In fact, it is very simple:
we define the map by the differential $d F_p$ at each of the tangent spaces $T_p M$, and
consider that as a map 
$
  d F : T M --> T N.
$

There are two important classes of maps between manifolds: immersions and submersions.
An immersion is usually a case where a manifold sits inside some other manifold, whereas
a submersion is usually a mapping of some larger manifold onto a smaller one.

#definition("Immersion, submersion", [
  A smooth map $F : M --> N$ is called a _submersion_ if at each point $p in M$, the linear
  map $d F_p : T_p M --> T_F(p) N$ is a surjective map. If the differential is instead
  everywhere an injective map, we call $F$ an _immersion_.
])

When the map $F : M --> N$ is an immersion and also a homeomorphism onto its image, 
$F : M --> N$ is a very
well-behaved map. In fact, it is so well-behaved that it has a name.

#definition("Embedding", [
  A smooth map $F : S --> M$ is called an _embedding_ if it is a homeomorphism onto its image
  and at each point $p in S$, the linear map $d F_p : T_p S --> T_F(p) M$ is an injective map.
  In other words, an embedding is an immersion that is homeomorphic onto its image.
])

#figure(
  image(
    "images/1280px-Klein_bottle.svg.png",
    height: 40%,
  ), 
  caption: [
    A Klein bottle is a manifold that can be immersed into $RR^3$, but not 
    embedded. The culprit is the fact that any mapping of the Klein bottle into 
    $RR^3$ must self-intersect. However, it does embed into $RR^4$. 
    #link("https://commons.wikimedia.org/wiki/File:Klein_bottle.svg", [Tttrung]), 
    #link("http://creativecommons.org/licenses/by-sa/3.0/", [CC BY-SA 3.0]), 
    via Wikimedia Commons.
  ]
)

If we want to speak about surjectivity of the differential only at specific 
points, then there is a notion closely related to being a submersion.

#definition("Regular point, regular value", [
  Let $F : M --> N$ be a smooth map of manifolds, then a point $p in M$ is called a 
  _regular point_ if $d F_p : T_p M --> T_F(p) N$ is surjective. A point $c in N$ is 
  called a _regular value_ if every point of $F^(-1) (c)$ is a regular point.
])

We notice that a submersion is simply a smooth map where every point is a regular point.
There is also a name for points where the differential is _not_ surjective.

#definition("Critical point", [
  Let $F : M --> N$ be a smooth map of manifolds, then a point $p in M$ is called a 
  _critical point_ if $d F_p : T_p M --> T_F(p) N$ is _not_ surjective, i.e. is not full 
  rank. In particular, if $F : M --> RR$, a critical point is just a point where the 
  differential becomes the zero map.
])

Finally we touch upon the definition of codimension.

#definition("Codimension", [
  If $F : S --> M$ is an embedding of smooth manifolds, then the _codimension_ of $S$ in $M$
  is defined as $"codim"(S, M) = dim(M) - dim(S)$.
])

In other words, the codimension is a relative version of dimension for embedded manifolds.

== Integral curves and flows

Now that we've set up an appropriate notion of smoothness and derivatives of maps between 
smooth manifolds, we can begin to approach the idea of a differential equation defined
on a manifold.

The basic idea is to figure out how to solve an equation like 

$
  dot(x) = F(x)
$<eqn-basic-diff-eq>

on a general manifold. In the equation above, $F$ is a vector field, which we usually think
of as a smooth function $F : RR^n --> RR^m$. However, for a general manifold we need a slightly
more sophisticated definition. We view a vector field as something that smoothly assigns
a tangent vector to each point of the manifold $M$.

#definition("Vector field", [
  Let $M$ be a smooth manifold. A _smooth vector field_ on $M$ is a 
  _smooth section_ of the tangent
  bundle $T M$. That is, a vector field is a smooth map $X : M --> T M$ that satisfies
  $pi_(T M) compose X = id_(M)$. 
])

We will denote the evaluation of a vector field $X$ at a point $p in M$ by $X_p$.
This notation makes it easier to distinguish between evaluation of $X$ at a point $p in M$, 
and evaluation of $X_p$ at an element $f in C^oo (M)$. 

To relate the above definition to our familiar understanding of vector fields, recall that the 
tangent bundle in Euclidean space is trivial, which means that a 
vector field is a smooth map $F : U --> U times RR^n$ where the first component is just the 
identity, and hence it can be seen as a smooth map $F : U --> RR^n$, as we are used to. 
However, not every manifold has a trivial bundle (as an example, $S^2$ has a nontrivial tangent 
bundle by the 
#link("https://en.wikipedia.org/wiki/Hairy_ball_theorem", [_hairy ball theorem_])). 

A vector field can be multiplied by a smooth function $f in C^oo (M)$ by the formula 
$(f dot X)_p = f(p) X_p$, where $X_p$ is a derivation $D : C^oo (M) --> RR$, so the 
multiplication makes sense (the set of derivations is an $RR$-vector space). If we
denote the set of vector fields on a manifold $M$ by $frak(X)(M)$, this means that we get
a so-called module over the ring $C^oo (M)$.

Vector fields also have an interpretation as derivations of smooth functions into $RR$. Given
a vector field $X in frak(X)(M)$ and a smooth function $f : M --> RR$, define a 
new smooth function $X(f) : M --> RR$ as follows. For $p in M$, let $X(f)(p) = X_p (f) in RR$.
In other words, a vector field (which at a point is a derivation $C^oo(M) --> RR$) can 
be seen globally as a derivation $C^oo (M) --> C^oo (M)$ by "collecting" all the point
derivatives into a new function.

Given a diffeomorphism, there is a very natural way to "pull back" a vector field on $M$.

#definition("Pullback of vector fields", [
  Let $F : M --> N$ be a diffeomorphism, and $X in frak(X)(N)$. The _pullback_
  of $X$, denoted $F^* X$ is a vector field on $M$ defined by 
  $(F^* X)_q = (d F_q)^(-1) X_(F(q))$ for $q in M$.
])

Taking sections of the cotangent bundle $T^* M$, we get a _covector field_. There is
a natural pairing $chevron omega ; X chevron.r = omega(X)$ for a covector field $omega$ and
a vector field $X$, defined at $p in M$ by $chevron omega ; X chevron.r_p = omega_p (X_p)$. In
other words $chevron omega ; X chevron.r in C^oo (M)$.

For applications to control theory, it is often important to have a notion of local Lipschitz
continuity. As it turns out, this is easy to extend from the Euclidean case.

#definition("Locally Lipschitz vector field", [
  Let $M$ be a smooth manifold, $X : M --> T M$ a vector field, not necessarily smooth. 
  Then $X$ is said to be _locally Lipschitz_ if in every chart $(U, phi)$, the coordinate 
  representation $tilde(X) : phi(U) --> RR^n$ is locally Lipschitz. Here $tilde(X)$ is defined
  for $x in phi(U)$ as $d phi_(phi^(-1)(x)) (X_(phi^(-1)(x)))$.
])

Now that we have discussed vector fields, let us return to @eqn-basic-diff-eq. We will adjust 
our idea of what a solution is: Rather than viewing solutions as functions, we will think
of solutions in terms of their trajectories, a concept that makes sense even on a manifold.
Later on we also consider flows, which are a sort of global solution to the 
equation. 

Hence we consider the following question: Given a vector field $X$ and a point $p in M$, 
can we find a curve that starts at $p$ and has tangent vectors matching $X$? This leads
to the following definition:

#definition("Integral curve", [
  Let $X$ be a vector field on a smooth manifold $M$. An _integral curve_ is a smooth curve
  $gamma : I --> M$ (where $I$ denotes some interval in $RR$), such that at any $t_0 in I$, 
  the derivative
  $gamma'(t_0) := d gamma_t_0 (evaluated(d / (d t))_t_0) in T_(gamma (t_0)) M$ is equal to 
  $X$ at $gamma(t_0)$, i.e. 
  $
    gamma'(t_0) = X_gamma(t_0) quad forall space t_0 in I
  $
])

#example("Integral curves of circle vector field", [
  Let us compute some integral curves for the vector field 
  $F = -y partial / (partial x) + x partial / (partial y)$. It rotates around and around, and
  can be identified with the map $F : RR^2 backslash {0} --> RR^2$ given by 
  $F(x, y) = vec(-y, x)$. To find solutions, let $gamma : I --> RR^2 backslash {0}$ be a curve
  with $gamma'(t) = vec(gamma_1 '(t), gamma_2 '(t))$ its derivative (the notation is justified
  thanks to the identification of the global differential with the Jacobian in the Euclidean
  case). Then $gamma_1 '(t) = -gamma_2(t)$, and $gamma_2 '(t) = gamma_1(t)$. Choose 
  $gamma(0) = vec(r, 0)$ as the starting point of the curve, then we can easily see 
  (by standard calculus) that the solution is $gamma(t) = r(cos t, sin t)$. This is illustrated
  in the figure below.
])

#figure(
  image(
    "images/Rotational_vector_field.svg",
    width: 50%,
  ),
  caption: [The circular vector field on $RR^2 backslash {0}$. The blue arrows indicate
  integral curves for different values of $r$. 
  #link("https://commons.wikimedia.org/wiki/File:Rotational_vector_field.svg", 
  [Guy vandegrift]), CC0, via Wikimedia Commons.]
)

Using curves, we can obtain a useful way to compute the differential.

#proposition([
  Let $M$ be a smooth manifold, $f in C^oo (M)$. Then if $gamma : I --> M$ is some curve 
  starting at $p in M$ with velocity $v = gamma'(0) in T_p M$, we have 
  $
    d f_p (v) = evaluated(d(f(gamma(t))) / (d t))_(t=0).
  $
], [
  This follows from the chain rule (@prop-chain-rule). Indeed,
  $
    evaluated(d(f(gamma(t)))/(d t))_(t = 0) 
    &= d(f compose gamma)_0(evaluated(d / (d t))_(t = 0)) \ 
    &= d f_gamma(0) (d gamma_0 (evaluated(d / (d t))_(t = 0))) \ 
    &= d f_gamma(0) (gamma'(0)) \ 
    &= d f_p (v).
  $
], label: <prop-differential-curve>)

The usefulness of this proposition is that since $f compose gamma$ is a map $RR --> RR$, 
we can compute the derivative using standard techniques.

The Picard-Lindelöf theorem gives us uniqueness and existence of integral curves for any  
smooth vector
field (see @leesmooth, chapter 9). However, these are only guaranteed to exist locally,
i.e. on some small interval $(-epsilon, epsilon)$. For a good notion of "global" solutions,
we need to introduce the concept of _flows_.

This requires some motivation: Assume the setting above, and suppose that for all $p in M$
the unique integral curve $gamma^p$ starting at $p$ is defined for all of $RR$. Then, for each
$t in RR$, we can define a map $gamma_t : M --> M$ by sending $p in M$ to the point 
$gamma^p (t)$ (here we assume that $p$ is chosen so that $gamma^p (t)$ exists). 
In other words, we take the point $p$ and "slide it along the integral curves
of $X$". In fact, this gives a _group action_ on $M$. This motivates the
following definition.

#definition("Global flow", [
  A _global flow_ is a continuous left $RR$-action on $M$, that is, a continuous map
  $theta : RR times M --> M$ such that for all $s, t in RR$ and $p in M$, the following holds:
  $
    theta(t, theta(s, p)) = theta(t + s, p) \
    theta(0, p) = p
  $
])

We often denote the map $theta(t, dash) : M --> M$ by $theta_t$, and the map 
$theta(dash, p) : I --> M$ by $theta^p$.

The flow is called _smooth_ if the map $theta_t$ is a 
smooth map. It is not too hard to show that any smooth global flow $theta$ gives a vector field 
$V$ that generates the flow. More precisely,

#proposition([
  Let $theta : RR times M --> M$ be a smooth global flow. Define a vector field $V$ by
  $V_p = theta^p '(0)$ (the tangent vector to $theta^p$ at $t = 0$). Then this assignment 
  gives a (smooth) vector field $V$, and each curve $theta^p$ is an integral curve of $V$.
  The vector field $V$ is called the _infinitesimal generator_ of $theta$.
], [
  See @leesmooth, Proposition 9.7.
])

However, the converse is only partially true: A vector field $X$ gives only a flow defined 
on some maximal _flow domain_, that is, an open subset $cal(D) subset RR times M$ such that 
for all $p in M$, the set $cal(D)^p = { t in RR | (t, p) in cal(D) }$ is an open interval
containing $0$. Then the converse, called the _Fundamental Theorem of Flows_, says the
following:

#theorem("Fundamental Theorem of Flows", [
  Let $V$ be a vector field on $M$. Then there is a unique maximal flow $theta : cal(D) --> M$
  whose infinitesimal generator is $V$.
], [
  See @leesmooth, Proposition 9.12.
])

The flow obtained in the above theorem is usually called the _flow generated by $V$_. It will
be thought of as the "solution" to the differential equation $dot(x) = F(x)$.

/*
There is an important theorem on positive invariance of closed subsets of a manifold, which is
often referred to as Nagumo's theorem. To state it for our setting, we first need to set up
a definition:

#definition("Exterior normal vector", [
  Let $F subset M$ be a closed subset of a smooth manifold, and let $p in F$. A vector 
  $xi in T_p^* M$ is an _exterior normal vector_ to $M$ at $p$ if there exists 
  $f in C^oo (M)$ with 
  $
    d f_p = xi
  $
  and $f(q) <= f(p)$ for all $q$ in a neighbourhood of $p$ contained in $F$. We denote
  the set of these vectors by $C_F (p) subset T_p^* M$, and call it the _normal cone_ at $p$.
  Collecting all these into a bundle we get the normal cone $C_F$.
])

#remark([
  If $N subset M$ is an embedded submanifold, then this definition has a nice 
  interpretation. Since $T_p N subset T_p M$, we may form the quotient bundle 
  $(T M slash T N)_p = T_p M slash T_p N tilde.equiv (T_p N)^perp$. This is known as the 
  normal bundle. Its dual at $p$ is $(T_p M slash T_p N)^* = "Ann"(T_p N) subset T_p^* M$ is 
  the annihilator of $T_p^* M$, this is just saying that a linear map $phi : T_p M --> RR$ 
  lifts to a map $T_p M slash T_p N --> RR$ iff. $phi(v) = 0$ for every $v in T_p N$. 
  $"Ann"(T N)$ is known as the _conormal bundle_, and it can be identified with the
  set (bundle) $C_N$, i.e. the normal cone.
])

Now we can state the theorem as follows.

#theorem("Nagumo-Bony-Brezis", [
  Let $F subset M$ be a closed subset of a smooth manifold and let $X$ be a vector field on $M$.
  Then $F$ is forward invariant iff. $xi(X_m) = chevron xi; X_m chevron.r >= 0$  for all 
  $m in F$ and $xi in C_F (m)$.
], [
  We NEED a reference for this...
])

The theorem should be thought of as stating that as long as the dynamics ($X$) point into 
$F$ at every point in $F$ (i.e. $chevron xi; X_m chevron.r <= 0$), then the set is forward
invariant. It has a useful corollary in Euclidean space, which we will use later.
*/


== Lie groups and Lie algebras <subsec-lie-groups>

Lie groups arise as examples of manifolds that are particularly easy to work with, and 
naturally occur when one is doing mechanics. The reason is that the _pose_ of a system
is described as a vector (the position), and an orthogonal matrix (the orientation). This
can certainly be viewed as an element in Euclidean space, but it is much more natural to view 
it as a _Lie group_: A group that is also a manifold. Also, in Lie groups 
velocities exist as tangent vectors at points, which is a very natural way to view it.

We'll recall that a group is a set with a binary operation that is unital, associative and
invertible.

#definition("Topological group, Lie group", [
  A group $G$ with a topology such that multiplication map 
  $(dash) dot (dash) : G times G --> G$ and inversion map $(dash)^(-1) : G --> G$ are 
  continuous is called a _topological group_. If, moreover, $G$ has a smooth structure
  with the same maps being smooth as well as continuous, $G$ is called a _Lie group_.
])

A _homomorphism_ of Lie groups is nothing but a group homomorphism that is also smooth. It is
called an _isomorphism_ if it is both an isomorphism of groups, and a diffeomorphism.
A subgroup $H subset G$ is called
a _Lie subgroup_ if the inclusion $iota : H arrow.hook G$ is an immersion. If $iota$ is also an
embedding, then we call $H$ a _regular Lie subgroup_. Most Lie subgroups we encounter will be
regular.

#example("Well-known Lie groups", [
  Some well-known examples of Lie groups include:
  - The real numbers $RR$ under addition.
  - The general linear group $"GL"(RR, n)$ of $n times n$-matrices with nonzero determinant.
  - The orthogonal and special orthogonal groups $O(n)$ and $"SO"(n)$. $O(n)$ is the subgroup
    of $"GL"(RR, n)$ of matrices $R$ such that $R^T R = R R^T = I$. $"SO"(n)$ is the subgroup
    of matrices $R in O(n)$ with $det(R) = 1$.
  - The Euclidean and special Euclidean groups $E(n)$ and $"SE"(n)$. $E(n)$ is the group
    of isometries of $RR^n$, and $"SE"(n)$ is the subgroup of isometries that are 
    orientation-preserving. This is the group we will most often work with, since elements 
    of $"SE"(3)$ can be thought of as 
    poses for a 3D rigid body with 6 degrees of freedom. We can describe
    it explicitly:
    $
      "SE"(3) = { lr(mat(R, r; 0_(1 times 3), 1) quad |) quad R in "SO"(3), r in RR^3}.
    $
])

The most important class of examples for us are the subgroups of $"GL"(RR, n)$. We refer 
to these as the _matrix Lie groups_.

The vector space $frak("so")(n)$ of skew-symmetric matrices plays
an important role for $"SO"(n)$: Any matrix $A in "SO"(n)$ can be written as $exp(R) = A$
for a skew-symmetric matrix $R in frak("so")(n)$, where $exp$ denotes the usual matrix
exponential defined by a power series. Similarly, the vector space 
$
 frak("se")(3) = { lr(mat(S, r; 0_(1 times 3), 0) quad |) quad S in frak("so")(3), r in RR^3 }
$
plays the same role for $"SE"(3)$.

These are special cases of the _Lie algebra_ associated to a Lie group.

#definition("Lie algebra", [
  A _Lie algebra_ $V$ is an $RR$-vector space together with a bilinear map 
  $[dot, dot] : V times V --> V$ called the _bracket_ satisfying
  - (anti-commutativity) $[xi, eta] = -[eta, xi]$,
  - (Jacobi identity) $[xi, [eta, zeta]] + [eta, [zeta, xi]] + [zeta, [xi, eta]] = 0$.
])

We claimed that $frak("so")(n)$ and $frak("se")(3)$ were Lie algebras. 
What is the bracket? It is the  _matrix commutator_ $[A, B] = A B - B A$. We will also
mention another example that will become very useful later.

#example("Lie algebra of vector fields", [
  The vector space $frak(X)(M)$ of vector fields on a smooth manifold $M$ forms a Lie algebra
  via the Lie bracket

  $
    [X, Y] (f) = X(Y(f)) - Y(X(f)),
  $
  where $X, Y in frak(X)(M), f in C^oo (M)$. Here we are viewing our vector fields as 
  derivations: in other words, $X(f)$ is a function $M --> RR$ whose value at a point
  $p$ is the directional derivative of $f$ at $p$.
], label: <ex-lie-alg-vector-field>)

A _homomorphism of Lie algebras_ is a linear map $rho : V --> U$ that preserves the 
bracket, i.e.
$rho([xi, eta]_V) = [rho(xi), rho(eta)]_U$. A _Lie subalgebra_ $U$ of $V$ is a vector
subspace $U subset V$ that is a Lie algebra with respect to the Lie bracket from $V$. In 
practice this means a vector subspace that is closed under taking Lie brackets in $V$.

There is a useful Lie algebra homomorphism $hat((dot)) : RR^3 --> frak("so")(3)$, defined by 
sending a vector 
$
  v = vec(v_1, v_2, v_3)
$
to the skew-symmetric matrix 
$
  hat(v) = mat(0, -v_3, v_2; v_3, 0, -v_1; -v_2, v_1, 0)
$
This is a bijection, with the inverse denoted by $(dot)^or : frak("so")(3) --> RR^3$.
In fact, this is our first example of a _Lie algebra isomorphism_.
This is easily shown once we equip $RR^3$ with the Lie bracket $[v, w] = v times w$.

We will abuse the notation and also define maps 
$hat((dot)) : RR^3 plus.o RR^3 --> frak("se")(3)$ by sending the pair 
$(u, v) in RR^3 plus.o RR^3$ to the matrix 
$
  mat(hat(u), v; 0, 0),
$
and likewise denote the inverse map by 
$(dot)^or : frak("se")(3) --> RR^3 plus.o RR^3$. We will frequently use these isomorphisms to
jump between $frak("so")(3)$ or $frak("se")(3)$ and $RR^3$ or $RR^3 plus.o RR^3$.

#definition("Adjoint", [
  Let $V$ be a Lie algebra, $xi in V$. Define a linear map 
  $
    "ad"_xi : V --> V
  $
  by $"ad"_xi (eta) = [xi, eta]$. This is called the _adjoint_ of $xi$.
])

For example, on $frak("so")(3) tilde.equiv RR^3$ the adjoint is given by 
$"ad"_y (x) = hat(y) x$. We will also sometimes find a use for the dual map 
$"ad"_xi^* : V^* --> V^*$, defined by $"ad"_xi^*(alpha)(eta) = alpha([xi, eta])$ for any
$alpha in V^*, xi, eta in V$.

Any Lie group has an associated Lie algebra, which we will now investigate. For this section
we let $G$ denote some Lie group. For $g in G$, we define the _left translation map_ by 
$
  L_g : &G --> G \
  &h |-> g dot h
$

This is clearly a diffeomorphism. Hence the differential 
$(d L_g)_e : T_e G --> T_g G$ is an isomorphism of vector spaces, and this induces a global
isomorphism of bundles $T G tilde.equiv G times T_e G$, or in other words any Lie group
has a globally trivial tangent bundle.

A vector field $X in frak(X)(G)$ is called _left-invariant_ if for any $g, h in G$, 
we have $(d L_g)_h (X_h) = X_(g h)$. Left-invariant vector fields are identified by 
their value at the identity via $X_g = (d L_g)_e (X_e)$. If $xi in T_e G$ is some element, it is
useful to let $xi^L$ denote the vector field $g |-> (d L_g)_e (xi)$.

Recall from @ex-lie-alg-vector-field that the vector space $frak(X)(G)$ could be given a 
Lie algebra structure. In fact, the left-invariant vector fields form a Lie subalgebra
of $frak(X)(G)$. We denote it by $cal(L)(G)$. Moreover, there is an isomorphism
$
  T_e G attach(t: tilde, arrow.long) cal(L)(G) \
  x |-> x^L
$
with inverse $X |-> X_e$.

#definition("Lie algebra of a Lie group", [
  The _Lie algebra of $G$_ is the tangent space $T_e G$ at the identity element, with the
  Lie bracket $[xi, eta] = [xi^L, eta^L]_e$. We usually denote this by $frak(g)$, as 
  above.
])

Clearly we have a Lie algebra isomorphism $cal(L)(G) tilde.equiv frak(g)$.

It is sometimes possible to compute the Lie algebra explicitly. For instance, as we have 
suggested, the Lie algebra of $"SO"(3)$ is $frak("so")(3)$, the space of skew-symmetric 
$3 times 3$-matrices, and the Lie algebra of $"SE"(3)$ is $frak("se")(3)$.

#definition("Adjoint, again", [
  Let $G$ be a Lie group, and define the _conjugation map_ by $I_g : G --> G$ via
  $I_g (h) = g h g^(-1)$. This is a group isomorphism that fixes $e in G$, and hence
  $(d I_g)_e$ is a Lie algebra automorphism $T_e G --> T_e G$. Since $frak(g) = T_e G$, this 
  gives a Lie algebra automorphism of $frak(g)$, also referred to as the _adjoint_, and 
  denoted $"Ad"_g$. 
])

The notation is easy to confuse, but unfortunately standard. In an attempt to illustrate
the difference between big Ad and little ad, we recall that for $frak("so")(3)$, the
little ad was given by $"ad"_y (x) = hat(y)x = y times x$. The big Ad is given by 
$"Ad"_R (hat(y)) = hat(R y)$, for $R in "SO"(3)$ and $y in RR^3$.
The same notation gives the formula for $"SE"(3)$.

== Fibered manifolds and bundles

Bundles are objects that can be thought of as one manifold sitting "on top of" another. 
They are important because there are natural bundles associated to each manifold: the 
(co-)tangent bundles.

There are a few similar notions of bundles, which vary in their degree of "structuredness".
We will begin with _fibered manifolds_, which are a fairly rough notion of a bundle.

Note that the authors of @bundles simply refer to this as a 'bundle'.

#definition("Fibered manifold", [
  A _fibered manifold_ is a surjective submersion $pi: E --> B$ of manifolds. The manifold
  $E$ is called the _total space_, and $B$ is called the _base space_. For a point $b in B$,
  the submanifold $pi^(-1) (b) subset E$, also denoted $E|_b$, is called the _fiber at $b$_.
])

Let us be precise here: The data of a fibered manifold consists of the two manifolds $E$ and
$B$, as well as the surjective submersion $pi$.

There is also a more "structured" notion, where the fibers $E|_b$ have the structure of a 
vector space for each $b in B$. This is known as a _vector bundle_. More precisely,

#definition("Vector bundle", [
  A (real, smooth) _vector bundle_ is a smooth, surjective submersion $pi : E --> B$ 
  of manifolds, with the 
  following properties:

  #set enum(numbering: "i)")
  + For each $p in B$, we have the structure of a real, $k$-dimensional vector space on the fiber 
    $E|_p$ ($k$ is called the _rank_ at $p$);
  + For each $p in B$, there exists a neighbourhood $U$ of $p$ and a diffeomorphism 
    $Phi : pi^(-1) (U) --> U times RR^k$ for some $k in NN$ 
    (this is called a _local trivialization_ at $p$), such that:
    - $pi_U compose Phi = pi$, where $pi_U : U times RR^k --> U$ is the projection;
    - for each $q in U$, the map $Phi|_q : E|_q --> {q} times RR^k$ is a vector space 
      isomorphism (as $E|_q tilde.equiv RR^k$).
])

It can be shown that any vector bundle $pi : E --> B$ is a surjective submersion, so a vector
bundle is a special case of a fibered manifold. One can also show that the rank is locally
constant, so if the manifold $B$ is connected, then the rank is constant. This will usually
be the case.

The tangent and cotangent bundles are examples of vector bundles. In general, when we say
_bundle_ from now on we will always refer to a smooth fibered manifold, and when we say 
_vector bundle_ we refer to a smooth vector bundle.

Finally, it is always interesting to discuss the sections of a bundle.

#definition("Section", [
  A _section_ of a bundle $pi : E --> B$ is a smooth map $s : B --> E$ such that 
  $pi compose s = id_B$. 
])

Notice that a section of the tangent bundle is precisely a vector field. Later we will obtain
controllers for our systems by taking sections of the so-called "input bundle".

We usually denote the set of (smooth) sections of a vector bundle by $Gamma(E)$. 
As with the vector fields, sections can be multiplied by arbitrary smooth functions as follows:
if $f in C^oo (B), s in Gamma(E)$, the product is $(f dot s) (p) = f(p) dot s(p)$, since 
the fiber $E_p$ (where $s(p)$ lands) is an $RR$-vector space.

#figure(
  image(
    "images/Vector_bundle_with_section.png",
    width: 50%,
  ),
  caption: [A vector bundle $E$ with a section $s$ evaluated at different points.
    #link("https://commons.wikimedia.org/wiki/File:Vector_bundle_with_section.png", [Tazerenix]), #link("https://creativecommons.org/licenses/by-sa/4.0", [CC BY-SA 4.0]), via Wikimedia Commons.]
)

Vector bundles can be seen as abstractions of vector spaces. Let us rapidly review some
constructions we can easily extend from linear algebra:

- Given a bundle $E --> B$, we can take a subbundle $D subset E$ by taking subspaces at each
  fiber.
- Given a bundle $E --> B$, we can get a _dual bundle_ $E^*$ by taking the dual vector space at
  each fiber.

== Riemannian geometry and connections

While smooth manifolds are useful for representing geometric objects, they lack an important 
piece of data: The ability to measure lengths and angles. In the classical Euclidean setting
this is achieved using an inner product: the length of a vector $v$ is given by 
$norm(v) = sqrt(chevron v \, v chevron.r)$, and the angle between two vectors $u, v$ by 
$cos theta = (chevron u, v chevron.r) / (norm(u) norm(v))$. This is resolved by assigning
a (soon to be defined) _Riemannian metric_ to the manifold, which acts as an inner product
for the tangent space. Let us now define this rigorously.

This section will for the most part follow @leeriem.

#definition("Riemannian manifold", [
  Let $M$ be a smooth manifold, and let $T M$ be the tangent bundle. A _Riemannian metric_ on
  $M$ is a positive definite symmetric bilinear form $g : T_p M times T_p M --> RR$ for each
  $p in M$, that varies smoothly in $p$. A smooth manifold together 
  with a Riemannian metric $g$, denoted $(M, g)$ or just $M$ is called a _Riemannian manifold_.
  If we replace the positive-definiteness condition with the _non-degeneracy condition_ 
  (meaning there is no nonzero $u in T_p M$ such that $g(u, v) = 0$ for all $v in T_p M$),
  then we call $M$ a _pseudo-Riemannian manifold_.
])

The Riemannian metric can also be globally defined as a smooth map $g : T M plus.o T M --> RR$ 
that restricts to a positive definite symmetric bilinear form on each fiber. The condition
of being a positive definite symmetric bilinear form is just another way of saying it is an 
inner product.

#figure(
  image(
    "images/Tangent_plane_to_sphere_with_vectors.svg",
    width: 50%,
  ), 
  caption: [
    A Riemannian metric allows us to take inner products on the tangent spaces of
    our manifolds. 
    #link("https://commons.wikimedia.org/wiki/File:Tangent_plane_to_sphere_with_vectors.svg", [Mathwriter2718]), 
    CC0, via Wikimedia Commons.
  ]
)

What follows next is a very important theorem. It states that any smooth manifold
admits a Riemannian metric.

#theorem("Existence of a Riemannian metric", [
  Let $M$ be any smooth manifold. Then there exists a Riemannian metric $g$ on $M$.
], [
  Proposition 2.4 in @leeriem.
])

Here is a basic construction on a Riemannian manifold. Let $p in M$, and consider the
map $T_p M --> T_p^* M$ defined by $v |-> g(v, dash)$. Proving that this is an isomorphism
is an easy exercise in linear algebra, so we skip it. The map $T_p M --> T_p^* M$ is usually
denoted $flat$, with the inverse $T_p^* M --> T_p M$ denoted $sharp$. These symbols
have given rise to the quirky name _musical isomorphisms_.

With a Riemannian metric we can also obtain a notion of the gradient of a function.

#definition("Riemannian gradient", [
  Let $(M, g)$ be a Riemannian manifold, and let $h : M --> RR$ be a smooth map.
  The _Riemannian gradient_ of
  $h$ is defined to be the unique vector field $"grad" h in frak(X)(M)$ such that
  $
    g("grad" h (q), v) = d h_q (v)
  $
  for all $v in T_q M$. Equivalently, $"grad" h = (d h)^sharp$.
])

While Riemannian metrics are great and allow us to do lots of interesting geometry, they
are unfortunately still not enough. In order to even further enrich our manifolds we need to
introduce the concept of a _connection_. A connection can be thought of as a structure that 
connects nearby tangent spaces, allowing for comparisons between tangent vectors at 
different points. Let us make this precise.

We first define connections for general vector bundles. Connections in the tangent bundle then
follow as a special case.

#definition("Connection", [
  Let $pi : E --> M$ be a vector bundle, and let $Gamma (E)$ denote the space of smooth sections
  of $E$. A _connection in $E$_ is a map 

  $
    nabla : frak(X)(M) times Gamma(E) --> Gamma(E),
  $
  usually written $(X, Y) |-> nabla_X Y$, satisfying the following properties:
  #set enum(numbering: "i)")
  + $nabla_X Y$ is a $C^oo (M)$-linear map in $X$, in other words, for $f_1, f_2 in C^oo (M)$ and
    $X_1, X_2 in frak(X)(M)$, we have
    $
      nabla_(f_1 X_1 + f_2 X_2) Y = f_1 nabla_X_1 Y + f_2 nabla_X_2 Y.
    $
  + $nabla_X Y$ is linear over $RR$ in $Y$: for $a_1, a_2 in RR$ and $Y_1, Y_2 in Gamma(E)$, 
    we have
    $
      nabla_X (a_1 Y_1 + a_2 Y_2) = a_1 nabla_X Y_1 + a_2 nabla_X Y_2.
    $
  + $nabla$ satisfies the following product rule for $f in C^oo (M), Y in Gamma(E)$:
    $
      nabla_X (f Y) = f nabla_X (Y) + (X f) Y.
    $
])

The symbol $nabla$ is also called the _covariant derivative of $Y$ in the direction of $X$_.
Some authors also refer to this as a _Koszul connection_.

In the special case where $pi$ is just $pi : T M --> M$, we obtain what is known as an 
_affine connection_. These connections will be our main interest, as they allow us to take the
derivative of a vector field along another vector field.

#example("The Euclidean connection", [
  As usual, the case of $RR^n$ provides both an illustrative example as well as a template for
  constructing connections in more general cases.

  Suppose we have two vector fields $X, Y$, viewed as functions $RR^n --> RR^n$. We can 
  imagine creating a new vector field by, for every point $p$ in $RR^n$, taking the directional
  derivatives of $Y$'s components in the direction provided by $X$ at that point. Concretely, 
  this means that for $p in RR^n$, one takes

  $
    overline(nabla)_X Y (p) = lr(d / (d t) |)_(t=0) Y (p + t X (p)) = 
      sum_i X_i (p) lr((partial Y) / (partial x_i)|)_p.
  $
  
  Thinking of vector fields as derivations, we obtain the slightly more abstract version
  of this. Given a vector field $Y = sum Y_i partial / (partial x_i) in frak(X)(RR^n)$,
  and a vector $v in T_p RR^n = RR^n$, we define the _Euclidean derivative of $Y$ in the
  direction of $v$_ by the formula

  $
    overline(nabla)_v Y = v(Y_1) lr(partial / (partial x_1)|)_p + ... + 
      v(Y_n) lr(partial / (partial x_n)|)_p,
  $

  where for each $i$, $v(Y_i)$ is the result of applying the vector $v$ to the function $Y_i$:

  $
    v(Y_i) = v_1 (partial Y_i (p)) / (partial x_1) + ... + 
      v_n (partial Y_i (p)) / (partial x_n).
  $

  If then $X$ is another vector field on $RR^n$, we obtain a new vector field 
  $
    overline(nabla)_X Y = X(Y_1) partial / (partial x_1) + ... + X(Y_n) partial / (partial x_n).
  $
])

A fundamental and very important theorem is that all smooth manifolds admit an affine 
connection.

#theorem("Fundamental theorem of differential geometry", [
  If $M$ is a smooth manifold, then the tangent bundle $T M --> M$ admits a connection $nabla$.
], [
  @leeriem, proposition 4.12.
])

While it is useful to have a connection on the tangent bundle, it is unfortunately not 
unique. However, it turns out that the presence of a Riemannian metric ensures that
we can find a unique connection which is _symmetric_ and _metric_. We now define
what these terms mean.

#definition("Metric connection", [
  Let $(M, g)$ be a Riemannian manifold. A connection $nabla$ on $T M$ is said to be _metric_
  (or _compatible with $g$_) if it satisfies the following identity for any vector fields 
  $X, Y, Z in frak(X)(M)$:
  $
    nabla_X g(Y, Z) = g(nabla_X Y, Z) + g(Y, nabla_X Z).
  $
])

#definition("Symmetric connection", [
  Let $(M, g)$ be a Riemannian manifold. A connection $nabla$ on $T M$ is said to be _symmetric_
  if for any $X, Y in frak(X)(M)$,
  $
    nabla_X Y - nabla_Y X = [X, Y].
  $
])

These conditions are actually sufficient to produce a unique connection on $(M, g)$.

#theorem("Fundamental theorem of Riemannian Geometry", [
  Let $(M, g)$ be a Riemannian manifold. Then there is a unique connection $nabla$ on $T M$
  that is symmetric and compatible with $g$. This is called the _Levi-Civita connection_ of 
  $g$.
], [
  See @leeriem, Theorem 5.10.
], label: <thm-Levi-civita>)

Here is an important property of metric connections.

#theorem("Property of metric connections", [
  If $(M, g)$ is a Riemannian manifold and $nabla$ a metric connection on $T M$, then 
  $
    d/(d t) g(X, Y) = g(D_t X, Y) + g(X, D_t Y).
  $
], [
  See @leeriem, proposition 5.5.
], label: <thm-metric-connection-property>)

We can also consider connections and metrics on Lie groups. In general we will require some
more structure than before.

#definition("Left-invariant metric", [
  Let $G$ be a Lie group with a Riemannian metric $g$. The metric is called _left-invariant_ 
  if $L_h^* g = g$ for any $h in G$. Explicitly, this means that for any $h, j in G$ and 
  $x, y in T_j G$,
  $
    g_j (x, y) = g_(h j) ((d L_h)_j (x), (d L_h)_j (y)).
  $
])

We shall note that any inner product $chevron dot, dot chevron.r$ on the Lie algebra $frak(g)$
uniquely determines a left-invariant metric $g$ on $G$ via left translation, i.e. by setting
$
  g_h (v, w) = chevron (d L_(h^(-1)))_h v, (d L_(h^(-1)))_h w chevron.r
$
for $h in G$ and $v, w in T_h G$.

#definition("Left-invariant connection", [
  An affine connection $nabla$ on a Lie group $G$ is _left-invariant_ if 
  $
    L_g^* (nabla_X Y) = nabla_(L_g^* X) L_g^* Y
  $
  for all $X, Y in frak(X)(G)$. 
])

Like with metrics, connections can be created from structure on the Lie algebra: Given a 
bilinear map $B : frak(g) times frak(g) --> frak(g)$, there is a unique left-invariant
affine connection $nabla$ satisfying $nabla_(xi^L) eta^L = (B(xi, eta))^L$.

The Levi-Civita connection induced by some inner product $I = chevron dot, dot chevron.r$ on 
$frak(g)$ has an explicit description. To be clear, here the musical isomorphism notation
$I^flat$ denotes the map $frak(g) --> frak(g^*)$ obtained by taking 
$I^flat (xi) = chevron xi, dash chevron.r$. The map $I^sharp$ is the inverse map.

#proposition([
  #set enum(numbering: "i)")
  + Let $nabla$ be a left-invariant affine connection. Then there exists a unique bilinear map
    $B: frak(g) times frak(g) --> frak(g)$ such that for $xi, eta in frak(g)$,
    $
      nabla_(xi^L) eta^L = (B(xi, eta))^L.
    $
  + Let $I$ be an inner product on $frak(g)$, and $g$ the 
    left-invariant metric induced by it. The Levi-Civita connection $nabla^g$ induced 
    by $g$ is left-invariant, and the restriction of $nabla^g$ to a bilinear map 
    $frak(g) times frak(g) --> frak(g)$, denoted $nabla^(frak(g))$ is then
    given by 
    $
      nabla^frak(g)_xi eta = 
      1/2 [xi, eta] - 1/2 I^sharp ("ad"^*_xi I^flat (eta) + "ad"^*_eta I^flat (xi)).
    $
], [
  See @geometric_control_mechanical_systems, Theorem 5.40, parts (ii) and (iii). 
  Note that the notation
  used is a little different.
], label:<prop-closed-form-connection>)

It is possible to take covariant derivatives along curves. Let $gamma : I --> M$ be a curve.
The set (vector space) of _vector fields along $gamma$_, denoted $frak(X)(gamma)$, is 
defined as 
$frak(X)(gamma) = {"smooth maps " V : I --> T M | V(t) in T_gamma(t) M "for all" t in  I}$.
We say that $V in frak(X)(gamma)$ is _extendible_ if there is a vector field $tilde(V)$ 
such that $V(t) = tilde(V)_gamma(t)$. 

#fig_vector_fields

#theorem("Covariant derivative along a curve", [
  Let $nabla$ be a connection in $T M$. For each smooth curve $gamma : I --> M$, the 
  connection determines a unique operator 
  $
    D_t : frak(X)(gamma) --> frak(X)(gamma), 
  $
  with the following properties.
  #set enum(numbering: "i)")
  + $D_t (a V + b W) = a D_t V + b D_t W$ for $a, b in RR$,
  + $D_t (f V) = f' V + f D_t V$, for $f in C^oo (I)$,
  + If $V in frak(X)(gamma)$ is extendible, then for any extension $tilde(V)$ of $V$,
    $
      D_t V(t) = nabla_(gamma'(t)) tilde(V).
    $
], [
  See @leeriem, Theorem 4.24
], label: <thm-curve-derivative>)

For an element $V in frak(X)(gamma)$, we will often write 
$nabla_(gamma'(t)) V = D_t V$ as a shorthand, to indicate that the operator
is induced by $gamma$.

== Tensors and tensor fields

This section serves only to give a brief introduction to tensors. Later on we will encounter
the _covariant derivative of a tensor field_, which is why we need this definition.
A more thorough, but still readable introduction to tensor products can be found 
in @lin_alg_done_right. 

The motivation for a tensor field is something like the mechanical stress in some 
object. Unlike a value represented by a vector field, the stress requires two vectors to
represent it. This is achieved through the use of tensor products and tensor product bundles.

#figure(
  image("images/Tensor_field.png", width: 100%),
  caption: [A scalar field, a vector field and a tensor field. 
  #link("https://commons.wikimedia.org/wiki/File:Tensor_field.png", [BagLuke]),
  CC0, via Wikimedia Commons]
)

The most concise way to define a tensor product is through a so-called "universal property".
We will then give more concrete properties.

#definition("Tensor product", [
  Let $U, V$ be vector spaces. The _tensor product_, denoted $U times.o V$, is a vector space
  together with a bilinear map $ (dash) times.o (dash) : U times V --> U times.o V$ 
  (also denoted $m$) satisfying 
  the following property: For any bilinear map $phi : U times V --> W$ of vector spaces,
  there is a unique linear map $psi : U times.o V --> W$ such that $psi compose m = phi$. 
  This can be illustrated in the following _commutative diagram_:
  
  #align(center, 
    image("diagrams/2.svg")
  )
])

There are many useful properties of tensor products. We'll start by noting that
the tensor product always exists and is unique up to unique isomorphism 
(see @lin_alg_done_right, chapter 9D). 

If $(u, v) in U times V$ is an element, we denote the image in $U times.o V$ by $u times.o v$.
A very useful fact is that any vector in $U times.o V$ can be written as a sum 
$sum_i u_i times.o v_i$. These are usually called _elementary tensors_. Using this we can
often reduce proofs to only considering elementary tensors. If there are bases 
${e_1, ..., e_n}$ and ${f_1, ..., f_m}$ of the vector spaces $U$ and $V$, a basis for 
$U times.o V$ is given by ${e_i times.o f_j}_(i = 0, ..., n, j = 0, ..., m)$. This 
immediately also implies that the dimension of the tensor product is 
$dim U times.o V = (dim U)(dim V)$. 

Some other useful properties:

- (Associativity) $U times.o (V times.o W) tilde.equiv (U times.o V) times.o W$
- (Commutativity) $U times.o V tilde.equiv V times.o U$

If we have linear maps $f : U --> V$ and $g : W --> Z$, we get a unique map 
$f times.o g : U times.o W --> V times.o Z$, which is defined on elementary tensors by
$(f times.o g)(u times.o v) = f(u) times.o g(v)$.

This basically means that we can think of the tensor product as some algebraic operation that
is commutative, associative, and bilinear. Finally, let us denote the _$n$-th tensor power_
by $underbrace(V times.o ... times.o V, n "times") = V^(times.o n)$. 

A vector bundle is just a bunch of vector spaces stitched together in a smooth way. It makes
sense that we should be able to take the tensor product fiberwise and obtain a new
bundle.

#definition("Tensor product bundle", [
  Let $pi : E --> B$ and $pi' : E' --> B$ be two vector bundles over the same base $B$.
  The _tensor product bundle_ is a new vector bundle $E times.o E' --> B$ such that the
  fibers are $(E times.o E')_p = E_p times.o E'_p$.
])

For our purposes, it is sufficient to view the tensor product bundle as 
$product.co_(p in B) E_p times.o E'_p$. This is actually correct on the level of sets, and
makes the discussion clearer. We naturally also have the tensor power bundle $E^(times.o n)$.

This finally allows us to discuss tensor fields. 

#definition("Tensor field", [
  An _$(i, j)$-tensor field_ is a section $s$ of the bundle 
  $(T M)^(times.o i) times.o (T^* M)^(times.o j)$. In other words, it is a smooth assignment
  of each $p in B$ to a point $s(p) in (T_p M)^(times.o i) times.o (T_p^* M)^(times.o j)$.
])

From now on we denote the bundle $(T M)^(times.o i) times.o (T^* M)^(times.o j)$ by
$T^((i, j)) T M$. 

In order to make tensor fields easier to work with, we must make some essential 
identifications. First, vector bundle maps $A : T Q --> T Q$ correspond to
$C^oo (M)$-bilinear forms $frak(X)(Q) times Omega(Q) --> C^oo (M)$.
To see this, first we note that there are isomorphisms
$
  &V times.o V^* --> "Hom"(V, V) \
  &v times.o alpha stretch(|->, size: #200%) [w |-> alpha(w)v]
$

and 
$
  &V times.o V^* --> {"Bilinear maps " V^* times V --> RR} \
  &v times.o alpha stretch(|->, size: #200%) [(beta, w) |-> beta(v)alpha(w)]
$

Then let $A : T Q --> T Q$, and let $X in frak(X)(Q)$, $omega in Omega(Q)$. Then we can
define $A(omega, X)(p) = A_p (omega_p, X_p)$. If $A_p$ comes from the pair 
$v times.o alpha in T_p M times.o T_p^* M$, then we can write
$
  A_p (omega_p, X_p) = omega_p (v) alpha(X_p) = omega_p (v alpha(X_p)) = omega_p (A_p (X_p)).
$

Stitching these together we get $A : frak(X)(Q) times Omega(Q) --> C^oo (M)$, with the 
identity $A (omega, X) = chevron omega ; A compose X chevron.r$.

The most important
property of tensor fields is that they interact nicely with covariant derivatives.

#definition("Covariant derivative of tensor fields", [
  Any connection $nabla$ on $T M$ defines a unique connection, also denoted $nabla$, on the 
  tensor bundle 
  $T^((i, j)) T M$. The covariant derivative of an $(i, j)$-tensor field $F$ with respect
  to a vector field $X$ is just the covariant derivative $nabla_X (F)$ under this new
  connection.
])

The existence, uniqueness and some characterizing properties of this connection are explained
in @leeriem, proposition 4.15. 

We will note down the necessary properties here, as we shall need them later:

#namedproposition("Properties of covariant derivatives of tensor fields", [
  Let $M$ be a Riemannian manifold, with $nabla$ a connection on $M$. The tensor bundle 
  connection satisfies the following properties:
  
  + In $T^((0, 0)) M = M times RR$, $nabla$ is given by ordinary derivation: 
    $nabla_X (f) = X(f)$ (the sections of $M times RR$ are just the maps in $C^oo (M)$).
  + For the pairing $chevron omega; Y chevron.r = omega(Y)$ between a covector field and a 
    vector field, we have the product rule
    $
      nabla_X chevron omega; Y chevron.r = chevron nabla_X omega; Y chevron.r + chevron omega;
      nabla_X Y chevron.r.
    $
  + For $F in T^((1, 1))T M$, a covector field $omega$ and a vector field $Y$, we have the identity
    $
      nabla_X (F)(omega, Y) = X(F(omega, Y)) - F(nabla_X omega, Y) - F(omega, nabla_X Y).
    $
], [
  @leeriem, proposition 4.15.
], label: <cov-derivative-properties>)

#pagebreak()

= Control Barrier Functions in the classical setting <sec-classical-cbf>

Control barrier functions are a concept from control theory created to ensure the safety of 
a (linear or nonlinear) control system. We will introduce the basic notions before we 
generalize them.

For this section we will consider a system 

$
  dot(x) = Phi(x, u),
$<eqn-nonlin-system>

where $Phi : RR^n times RR^m --> RR^n$ is locally Lipschitz. Suppose we have some 
(usually stabilizing) controller $k : RR^n --> RR^m$. Then the state feedback $u = k(x)$ 
makes the system stable. Suppose $cal(S) subset RR^n$ is a subset of states that we declare
to be the _safe set_. In order to ensure that our controller $k$ is actually safe, we need 
to guarantee that any solution trajectories never leave $cal(S)$. Hence, consider a function 
$h : RR^n --> RR$ and the set 
$
  cal(C) = {x in RR^n | h(x) >= 0}.
$
We would like $cal(C)$ to be a subset of $cal(S)$, and to be able to find a controller $k$ that 
renders $cal(C)$ forward invariant. In that case, $cal(C)$ is a certified safe operating region. A
sufficient condition to ensure that this happens is that $h$ is a _control barrier function_.

#definition("Control barrier function", [
  A continuously differentiable function $h: RR^n --> RR$ is a _control barrier function_ (CBF)
  for the system @eqn-nonlin-system if there is a function 
  #footnote[$cal(K)^e_oo$ is the set of continuous functions $alpha : RR --> RR$ that are 
  strictly
  increasing and satisfy $alpha(0) = 0$, and 
  $lim_(r -> plus.minus oo) alpha(r) = plus.minus oo$.] 
  $alpha in cal(K)^e_oo$ such that for all
  $x in cal(C)$ (as defined above),

  $
    sup_(u in RR^m) (partial h) / (partial x) Phi(x, u) > -alpha(h(x)).
  $
])

As we suggested above, $h$ being a control barrier function means that we can find a controller
$k$ that will render $cal(C)$ forward invariant. This is because we can find a controller 
$u = k(x)$ satisfying the CBF condition

$
  (partial h) / (partial x) Phi(x, k(x)) > -alpha(h(x)),
$<eqn-cbf-condition>

and any such controller will render $cal(C)$ forward invariant. This is what the next proposition 
says.

#proposition([
  Let $h : RR^n --> RR$ be a CBF. Then the set 
  $
    cal(C) = {x in RR^n | h(x) >= 0}
  $
  is positive invariant under any input $u = k(x)$ satisfying the CBF condition 
  @eqn-cbf-condition.
], [
  Theorem 2 in @control_barrier_functions_theory_and_applications.
], label: <prop-euclidean-forward-invariance>)

The question then becomes: How does one find the safe input $u = k(x)$ given a control barrier
function $h$? The idea is simple: modify some given controller $k_d$ in a minimal way so that
the CBF condition is always satisfied. This is not always an easy task, but when the 
dynamics are control-affine, the problem becomes a quadratic program.

#namedproposition("CBF-QP", [
  Suppose the system @eqn-nonlin-system is of the control-affine form 
  $Phi(x, u) = f(x) + G(x)u$, with $f : RR^n --> RR^n$ and
  $G : RR^n --> RR^(n times m)$, and suppose $k_d$ is some stabilizing controller, $h$ a CBF. 
  Then the controller 

  $
    k_("QP") = arg min_(u in RR^n) norm(u - k_d (x))^2, \
    "s.t." (partial h) / (partial x) f(x) + (partial h) / (partial x) G(x) u >= -alpha(h(x))
  $
  
  is locally Lipschitz, and renders $cal(C)$ forward invariant.
], [
  The entire content of the proof is actually showing that the new input $k_"QP"$ is 
  locally Lipschitz, which is done in detail in Theorem 3 of @control_barrier_functions_QP.
  Having established this, the constraint forces the controller to satisfy the CBF
  condition, and hence @prop-euclidean-forward-invariance verifies that the
  set is forward invariant.
], label: <prop-CBF-QP>)

The QP also has a closed-form solution, which we will outline in the next chapter.

#pagebreak()

= Geometric CBF theory <sec-theory>

This section will tie together the preceding two chapters, generalizing the CBF theory
into a differential-geometric language.

Technical note: This chapter usually assumes smoothness ($C^oo$), but in most cases this
can be relaxed to $C^1$ or $C^2$. The smoothness is assumed just for ease of presentation.

== Control systems and control barrier functions

In this section we develop the theory of control barrier functions on manifolds, using
@bundles as our main reference. First we define what we mean by 'nonlinear system' in this
setting.

#definition("Nonlinear control system", [
  A _nonlinear control system_ $Sigma$ consists of a bundle $pi : U --> M$ together with 
  a (smooth) map 
  $Phi : U --> T M$, such that $pi_(T M) compose Phi = pi$. The manifold $U$ is called the
  _input space_ of the control system, the manifold $M$ is called the _state space_, and
  the map $Phi$ is called the _dynamics_ of the control system.

  A _controller_ for $Sigma$ is a section $kappa in Gamma (U)$ of $pi : U --> M$.
], label:<def-nonlinear-control-system>)

#remark([
  For readers familiar with the notion of a _commutative diagram_, the condition 
  $pi_(T M) compose Phi = pi$ can be expressed as the commutativity of the following
  diagram:

  #align(center, 
    image("diagrams/1.svg")
  )
])

Given a nonlinear control system as above we write the _equations of motion_ as 

$
  dot(p) = Phi(u_p),
$<eqn-eqns-of-motion>

where $u_p$ belongs to the fiber $U_p$ over $p in M$. The fiber $U_p$ represents the 
space of possible inputs at a given point $p$ in the state space. In many cases this will
just be a vector space, and the bundle $pi : U --> M$ a vector bundle. However, note that
a priori this bundle is nontrivial. Hence we cannot necessarily separate the input and the 
state.

#example("A classical nonlinear control system", [
  Consider a standard Euclidean nonlinear control system defined by 

  $
    dot(x) = f(x, u),
  $

  where $x in RR^n$ is the state and $u in RR^m$ is the input, and 
  $f : RR^n times RR^m --> RR^n$ is a smooth function. If we set the bundle $pi : U --> M$ to be
  a trivial bundle with $U = RR^n times RR^m$ and $M = RR^n$ (with the standard trivial
  smooth structure), then the tangent bundle also becomes trivial and can be canonically
  identified with $RR^n times RR^n$. Hence we may choose the dynamics to be 

  $
    Phi : RR^n times RR^m --> RR^n times RR^n,
  $ 

  defined by $Phi(x, u) = (x, f(x, u))$. We see that the commutativity condition is satisfied:
  $pi_(T M)$ is nothing but projection onto the first factor, and the same holds for $pi$. 

  A controller reduces to a map $kappa : RR^n --> RR^n times RR^m$ such that the first 
  coordinate is fixed, i.e. a map $kappa: RR^n --> RR^m$, or in simpler terms a control
  input $u(x)$.

  This example shows that our new definition of nonlinear control system recovers the classical
  Euclidean notion, at least as long as the dynamics are smooth.
])

Next we define the notion of control barrier functions on nonlinear geometric control systems.

We consider a set $cal(C)$ defined as the superlevel set of some smooth function 
$h in C^oo (M)$,

$
  cal(C) = {p in M | h(p) >= 0}.
$

The following proposition shows that such sets sit inside the larger manifold $M$ in a nice
way.

#proposition(
  [
    If zero is a regular value of $h$, then $cal(C) subset M$ is a properly embedded, 
    codimension-0 submanifold with boundary $partial cal(C) = h^(-1) (0)$. Moreover,
    the boundary is itself a properly embedded submanifold of $M$ of codimension 1.
  ], [
    See @leesmooth, Proposition 5.47.
  ]
)

Next we define what it means for such a set to actually be a safe set. As in the Euclidean case,
this is written in terms of forward invariance with respect to the dynamics.

#definition("Forward invariance", [
  Let $X$ be a vector field on $M$, i.e. a section of the tangent bundle. A set 
  $cal(C) subset M$ is _forward invariant_ for $X$ if the flow $theta_t (p_0)$ from any 
  $p_0 in cal(C)$ remains in the set $cal(C)$ for all times $t$ in the maximal existence 
  interval $I_(>= 0) (p_0)$.
])

The below proposition can be stated much more generally (it is known as _Nagumo's theorem_),
but for our purposes this simpler version will be sufficient.

#proposition([
  Let $Y$ be a smooth vector field on $RR^n$, and let $g : RR^n --> RR$ be a smooth map.
  If zero is a regular value for $g$, then write $F = g^(-1) (RR_(>=0))$. We have that $F$ 
  is forward invariant for $Y$ 
  if $chevron Y_p, "grad" g(p) chevron.r >= 0$ for every $p in partial F$.
], [
  Example 4.1.29 and Theorem 4.1.28 from @manifolds_tensor_analysis.
], label: <cor-nagumo>)

Note that here the inner product notation is just the inner product in Euclidean 
space. In fact, the result generalizes to locally Lipschitz $Y$.

We will use a lemma derived from this. Since we could not find a reference, we give a full
proof.

#lemma([
  Let $g in C^oo (RR^n)$ have $0$ as a regular value, and write $F = g^(-1) (RR_(>=0))$.
  Let $Y$ be a locally Lipschitz vector field on $RR^n$ with flow $theta_t$, and let 
  $V subset RR^n$ be open with 
  $
    d g_x (Y_x) >= 0 quad forall space x in g^(-1) (0) inter V.
  $
  Then for every $x_0 in F inter V$ there is an $epsilon > 0$ such that 
  $theta_t (x_0) in F inter V$ for all $t in [0, epsilon)$.
], [
  Choose $delta > 0$ such that $overline(B_(2 delta) (x_0)) subset V$. Let 
  $chi : RR^n --> [0,1 ]$ be a smooth bump function which is $1$ on $B_delta (x_0)$ and 
  has $"supp"(chi) subset B_(2 delta)(x_0)$. Define $tilde(Y) = chi Y$, extending by 
  zero outside $V$. Now $tilde(Y)$ is locally Lipschitz, and it satisfies the condition
  in @cor-nagumo since 
  $
    d g_x (tilde(Y)_x) = chi(x) d g_x (Y_x) >= 0,
  $
  and is zero outside $V$. Note that $d g_x (tilde(Y)_x) = chevron tilde(Y)_x, "grad" g(x) chevron.r$.
  Thus $F$ is forward invariant, and by continuity of $t |-> theta_t (x_0)$, there exists 
  $epsilon > 0$ such that $theta_t (x_0) in B_delta (x_0)$ for all $t in [0, epsilon)$. 
  On $B_delta (x_0)$, $tilde(Y) = Y$, so $t |-> theta_t (x_0)$ is an integral curve of 
  $tilde(Y)$ starting at $x_0$. By uniqueness it must agree with the flow of $tilde(Y)$
  at $x_0$, and since the latter remains in $F$, we conclude that the former must
  as well. Thus $theta_t (x_0) in F inter B_delta (x_0) subset F inter V$ for 
  $t in [0, epsilon)$.
], label: <lem-nagumo>)

Using this, we can define some nice sufficient conditions for a set $cal(C)$ defined as above to 
be forward invariant. 

#proposition([
  Let $X$ be a locally Lipschitz vector field on
  a manifold $M$, and let $cal(C) = { p in M | h(p) >= 0}$ as above. Then $cal(C)$ is forward
  invariant if either:
  #set enum(numbering: "i)")
  + Zero is a regular value of $h$, and 
   $chevron d h_p ; X_p chevron.r = d h_p (X_p) >= 0$ for all 
   $p in partial cal(C)$; 
  + There is a locally Lipschitz $alpha in cal(K)^e_oo$ and an open set $cal(D) supset cal(C)$
    for which $d h_p (X_p) >= - alpha(h(p))$ for all $p in cal(D)$.
], [

  i): Since any integral curve of $X$ starting in and leaving
  $cal(C)$ must cross $partial cal(C)$, it is sufficient to prove that for any 
  $p_0 in partial cal(C)$, there is an $epsilon > 0$ for which $theta_t (p_0) in cal(C)$ for all
  $t in [0, epsilon)$.

  Fix any $p_0 in partial cal(C)$; then $h(p_0) = 0$. Since zero is a
  regular value of $h$, there is a chart $(V, phi = (x^i))$ of $M$ for which $phi(p_0) = 0$
  and $cal(C) inter V = {(x^1, ..., x^n) in V | x^n >= 0}$, in other words a chart
  where the last coordinate $x^n$ shares the same sign (locally) as $h$.

  To see that this is the case requires a small amount of work. First, we can always pick 
  a chart $(U, phi)$ with $phi(p_0) = 0$. Fix such a chart, and write 
  $hat(h) := h compose phi^(-1)$ for the composition $RR^n --> RR$. 
  Let us note that $d hat(h)_0 != 0$, since $0$ is a regular value, 
  so $d h_p != 0$ and $phi$ is a 
  diffeomorphism, so $d phi$ is invertible. Thus some partial is nonzero, say
  $(partial hat(h)) / (partial y^n) |_0 != 0$. Now define 
  $
    Psi(y^1, ..., y^n) = (y^1, ..., y^(n - 1), hat(h) (y)).
  $
  The Jacobian at $0$ must be a triangular matrix of the form 
  $
    J_Psi = mat(
      1, 0, ..., 0, ;
      0, 1, ..., 0, ;
      dots.v, dots.v, dots.down, dots.v ;
      evaluated((partial hat(h)) / (partial y_1))_0, 
      evaluated((partial hat(h)) / (partial y_2))_0, ..., 
      evaluated((partial hat(h)) / (partial y_n))_0;
    ).
  $
  This matrix is triangular, with the last diagonal entry being nonzero. Hence it is 
  invertible, and by the inverse function theorem from calculus, $Psi$ is a diffeomorphism
  from a neighbourhood $V in.rev p_0$ of $0$ onto a neighbourhood of $0$. Hence, set 
  $psi = Psi compose phi$ on $V$. This is a new chart for $M$, and by construction
  $x^n compose psi = Psi^n compose phi = hat(h) compose phi = h$. Hence on $V$,
  $psi (cal(C) inter V) = phi(V) inter {h >= 0} = {x^n >= 0}$.

  Hence, let $overline(h) = h compose psi^(-1)$ and 
  $overline(X) = d psi_(psi^(-1) (x)) (X_(psi^(-1)(x)))$ be 
  local representations of $h$ and $X$ (the local representation of $X$ is nothing but the
  pushforward of the vector field). If $x in psi(partial cal(C)) inter psi(cal(V))$, we
  can compute 

  $
    d h_p (X_p) &= d(overline(h) compose psi)_p (X_p) \
      &= d overline(h)_(psi(p)) (d psi_p (X_p)) \
      &= d overline(h)_x (overline(X)_x) \
      &= sum_(i = 1)^n (partial overline(h)) / (partial x^i) overline(X)^i (x) \
      &= evaluated((partial overline(h)) / (partial x))_x overline(X)^n (x).
  $

  Now by the assumption on $d h_p (X_p)$ and @lem-nagumo, we have that there exists an 
  $epsilon > 0$ so that $theta_t (p_0) in cal(C)$ for all $t in [0, epsilon)$. Hence $cal(C)$
  is forward invariant for $X$. 

  Now suppose (ii) holds. Let $theta_t^cal(D)(p_0)$ be the flow of the restriction 
  $X|_cal(D)$ of $X$ to $cal(D)$, and let $I^cal(D)(p_0)$ be its maximal interval of 
  existence. Define $y(t) = h(theta_t^cal(D)(p_0))$, by the chain rule 
  $dot(y)(t) = d h_p (X_p)$ at $p = theta_t^cal(D)(p_0)$. The hypothesis then tells us that 
  $dot(y) >= alpha(y)$, $y(0) = h(p_0) >= 0$. Now apply the comparison lemma (lemma 3.4) in
  @khalil to the system $dot(z) = -alpha(z)$, $z(0) = 0$. It is easy to see that 
  $z(t) >= 0 space forall space t$, and hence $y(t) >= 0$ as well. Hence 
  $h(theta_t^cal(D)(p_0)) >= 0$ for all $t$, and since $p_0$ was arbitrary, we conclude that 
  $theta^cal(D)_t (p_0)$ remains in $cal(C)$ for any $p_0 in cal(C)$. Uniqueness of flows
  then tells us that $theta_t^cal(D)(p_0) = theta_t (p_0)$ for all $t in I_(>= 0)(p_0)$, from
  which we conclude forward invariance of $cal(C)$. 
], label: <thm-forward-invariance>)

Now let $Sigma$ be a nonlinear control system. For any controller $kappa$, the closed-loop
system $Phi compose kappa$ is a vector field on $M$. Thus, if we can design a controller 
which satisfies either of the conditions of @thm-forward-invariance, then $cal(C)$ will be
an invariant set for the closed-loop system. This is the motivation for the following, 
geometric definition of a CBF.

#definition("Control Barrier Function", [
  A function $h in C^oo (M)$ defining a safe set $cal(C) = h^(-1) (RR_(>= 0))$ is a 
  _control barrier function_ (CBF) for a nonlinear system $Sigma$ with input bundle 
  $pi : U --> M$ and dynamics $Phi : U --> T M$ if there is a locally
  Lipschitz $alpha in cal(K)^e_oo$ for which 

  $
    sup_(u_p in U_p) d h_p Phi (u_p) > -alpha(h(p)) quad forall p in cal(C).
  $

  If the inequality holds on an open set $cal(D) supset cal(C)$, we say that $h$ is a 
  CBF for $cal(D)$. 
], label: <def-CBF>)

The definition of CBF gives us inputs $u_p$ satisfying the condition 
$
 d h_p Phi (u_p) > -alpha(h(p))
$ 
for each $p in cal(C)$. This is reminiscent of the condition in @thm-forward-invariance,
and we can actually say more: If $kappa$ is a locally Lipschitz controller on 
$cal(D)$ such that the condition in @def-CBF is satisfied for each $kappa(p)$, then part
(ii) of @thm-forward-invariance applies, and $cal(C)$ is forward invariant. The problem is 
that just by finding $u_p$ that satisfy this condition, we don't automatically get something
that is _locally Lipschitz_. As in the Euclidean case, control-affine systems will 
simplify our systems enough to provide locally Lipschitz controllers.

== Control-affine systems and safety filters <subseq-safety-filters>

As in the Euclidean case, general nonlinear systems are often too unwieldy to work with
in practice. When we restrict the map $Phi$ to be affine on fibers, we obtain the notion of 
a control-affine system.

#definition("Control-affine system", [
  A nonlinear control system $Sigma$ is called _control-affine_ if $pi : U --> M$ is a 
  vector bundle of rank $m$ and for each $p in M$ the restricted map $Phi_p : U_p --> T_p M$ is 
  an affine map. That is, $Phi_p$ can be written as $x |-> L(x) + w$, where $L$ is a linear
  map and $w in T_p M$ a translation vector. If additionally $U$ has a vector bundle metric,
  and $M$ is a Riemannian manifold, then $Sigma$ is said to be a _metric control system_.
])

#example("Integrator", [
  The well-known example of the single integrator arises as a control system $Sigma$ with
  bundle $pi_(T M) : T M --> M$, and dynamics $id_(T M) : T M --> T M$. A controller
  is nothing but a vector field on $M$. Also, the equations of motion are naturally written
  as 

  $
    dot(p) = Phi(u_p) = u_p,
  $
  according to @eqn-eqns-of-motion.
], label: <ex-integrator>)

For a general affine nonlinear system, the affine structure of $Phi$ implies that there is
a unique $f in frak(X)(M)$ and a vector bundle map $G : U --> T M$ such that 
$
  Phi_p (u_p) = f_p + G_p (u_p).
$
Hence we obtain a valid generalization of the control-affine system as we saw it in Euclidean 
space. Notice that $G_p : U_p --> T_p M$ is a linear map, and if the systems are metric
we have an inner product on both of these, meaning we can consider the adjoint $G_p^*$ which
is defined to be (at each $p in M$) the unique linear map such that
$
  chevron v_p, G_p u_p chevron.r_M = chevron G_p^* v_p, u_p chevron.r_U.
$

Now let us consider the procedure of creating a safe input from a possibly unsafe one, given
a valid CBF. We recall from @prop-CBF-QP that this was obtained by solving a quadratic
optimization problem. If we rewrite this in our generalized setting, we obtain the 
following minimization problem:

$
  kappa_("QP") (p) = arg min_(u _p in U_p) norm(u_p - kappa (p))^2 \
  "s.t." d h_p (f_p) + d h_p (G_p u_p) >= -alpha(h(p)).
$<problem-CBF-QP>

Here $kappa in Gamma(U)$ represents some desired controller. In fact it turns out that a
global analytic solution exists for this problem, which we will now describe.

#theorem("Global solution of CBF-QP", [
  Let $Sigma$ be a control system with a desired controller $kappa in Gamma(U)$. If $h$
  is a CBF for $Sigma$ on $cal(D) supset cal(C)$, and $alpha in cal(K)^e_oo$, then for each
  $p in cal(D)$, the unique solution to the CBF-QP @problem-CBF-QP is given by:

  $
    kappa_("QP")(p) = kappa(p) + lambda_"QP" (a(p), b(p)) G_p^* "grad" h_p,
  $
  where $G_p^*$ is the adjoint of $G_p$, $"grad" h$ is the Riemannian gradient of $h$, 
  and $lambda_"QP", a, b$ are defined by:

  $
    lambda_"QP" (a, b) = cases(0 & b = 0, max(0, -a/b) quad & b != 0)
  $

  for $(a, b) in RR^2$, and

  $
    a(p) &= alpha(h(p)) + 
      chevron "grad" h_p, f_p chevron.r + chevron "grad" h_p, G_p kappa(p) chevron.r \
    b(p) &= norm(G_p^* "grad" h_p)^2
  $
], [
  We start by noting that the constraint in @problem-CBF-QP can be written in terms of the 
  Riemannian gradient as 
  $
    chevron "grad" h_p, f_p chevron.r_M + chevron "grad" h_p, G_p u_p chevron.r_M 
    >= -alpha(h(p)).
  $<eqn-constraint-riem-gradient>
  With this formulation in mind, we split into three cases:

  (i): $b(p) = 0$. Here $G_p^* "grad" h_p = 0$, and the CBF condition 

  $
    sup_(u_p in U_p) d h_p Phi(u_p) > -alpha(h(p)) quad forall p in cal(C)
  $

  from @def-CBF reduces to $d h_p f_p > -alpha(h(p))$. This implies that the constraint 
  @eqn-constraint-riem-gradient is satisfied for all $u_p in U_p$. Hence, the optimal solution
  is $hat(u)_p = kappa(p)$, matching the proposed formula for $kappa_"QP"$.
  
  (ii): $b(p) != 0$ and $a(p) >= 0$. The latter condition implies (by just looking at the 
  formula for $a(p)$) that $kappa$ itself satisfies the constraint. Again, the optimal 
  solution is $hat(u)_p = kappa(p)$, which matches the proposed formula since 
  $lambda_"QP"$ evaluates to zero.

  (iii): $b(p) != 0$ and $a(p) < 0$. This is the only case that requires some work. We begin
  by establishing a lower bound on the constraint over the feasible set. We see that 
  $u_p in U_p$ is feasible iff.

  $
    chevron "grad" h_p, f_p chevron.r_M + chevron "grad" h_p, G_p u_p chevron.r_M 
    >= -alpha(h(p)).
  $

  By adding and subtracting $chevron "grad" h_p, G_p kappa(p) chevron.r_M$, we can rewrite this as
  $
    chevron "grad" h_p, G_p (u_p - kappa(p)) chevron.r_M >= -a(p) \
    <==> chevron G_p^* "grad" h_p, u_p - kappa(p) chevron.r_U >= -a(p).
  $
  Since $-a(p) > 0$, we can square both sides to get 
  $
    chevron G_p^* "grad" h_p, u_p - kappa(p) chevron.r_U^2 >= a(p)^2.
  $
  By the Cauchy-Schwarz-Bunyakovski inequality, we have 
  $
    a(p)^2 <= chevron G_p^* "grad" h_p, u_p - kappa(p) chevron.r_U^2 
    <= norm(G_p^* "grad" h_p)_U^2 norm(u_p - kappa(p))_U^2,
  $
  so dividing through by $norm(G_p^* "grad" h_p)_U^2$ gives the bound
  $
    norm(u_p - kappa(p))_U^2 >= a(p)^2 / norm(G_p^* "grad" h_p)_U^2,
  $
  which we can see is a lower bound on the objective function. This lower bound is 
  clearly constant in $u_p$, and valid over the whole feasible set at $p$. If we substitute
  the proposed solution (which in this case becomes) 
  $hat(u)_p = kappa(p) - a(p)/b(p)G_p^* "grad" h_p$, we see that $hat(u)_p$ is both feasible
  and attains the lower bound, so it must be an optimal solution. Indeed, we can verify this 
  explicitly. Note that in this case, $b(p) = norm(G_p^* "grad" h_p)_U^2$. 
  The solution is feasible, since
  $
    &chevron G_p^* "grad" h_p, hat(u)_p - kappa(p) chevron.r_U \
    = &chevron G_p^* "grad" h_p, -a(p)/b(p)G_p^* "grad" h_p chevron.r_U \
    = &-a(p)/b(p)norm(G_p^* "grad" h_p)_U^2 \
    = &-a(p). 
  $
  Moreover, this solution achieves the lower bound:
  $
    &norm(hat(u)_p - kappa(p))_U^2 \
    = &norm(-a(p)/b(p) G_p^* "grad" h_p)_U^2 \
    = &a(p)^2 norm(G_p^* "grad" h_p)_U^2 / b(p)^2 \
    = &a(p)^2 1 / norm(G_p^* "grad" h_p)_U^2.
  $
  Finally, uniqueness of the solution follows from the strict convexity of the cost function
  and the convexity of the constraint. 
], label: <thm-CBF-QP-solution>)

A priori it is not obvious at all that our solution is Lipschitz continuous (as long as 
$kappa$ is), and we also cannot immediately say that $cal(C)$ is forward invariant
when we close the loop. The next corollary proves this.

#proofcorollary([
  Provided $kappa$ and $alpha$ are locally Lipschitz, $kappa_"QP"$ is locally Lipschitz 
  on $cal(D)$ and renders $cal(C)$ forward invariant for the closed-loop system
  $Phi compose kappa_"QP"$ on $cal(D)$.
], [
  We first note that $lambda_"QP"$ is locally Lipschitz on the set 
  $
    P = { (a, b) in RR^2 | b > 0 "or" a > 0, b >= 0 }.
  $
  Indeed, on the set $a > 0, b >= 0$, $-a / b <= 0$ so $lambda_"QP" = 0$. This is trivially
  locally Lipschitz. On the set ${ b > 0 }$, we write $lambda(a, b) = max(0, g)$ with
  $g(a, b) = -a / b$. Then we can compute that 
  $
    "grad" g = (- 1 / b, a / b^2).
  $
  Now define an open set $K_(epsilon, M) = {b > epsilon, abs(a) < M}$. This is convex, and the
  collection of all these covers ${ b > 0 }$. Moreover, on $K_(epsilon, M)$ we can 
  bound the gradient of $g$ by
  $
    norm("grad" g) = sqrt(1 / b^2 + a^2 / b^4) < sqrt(epsilon^(-2) + M^2 epsilon^(-4)) = L.
  $ 
  Now since $K_(epsilon, M)$ is convex, we may apply the mean value theorem to obtain
  $
    abs(g(x) - g(y)) <= abs("grad" g((1 - c) x + c y)) norm(x - y) <= L norm(x - y),
  $
  for some $c in RR$. This shows that $g$ is locally Lipschitz, and since $max$ is known
  to be locally Lipschitz, we conclude that $lambda_"QP"$ is locally Lipschitz on the 
  desired subset of $RR^2$.
  Now note that since $h$ is a CBF on $cal(D)$, $b(p) = 0$ implies $G_p = 0$, which
  then implies by the CBF
  inequality in @def-CBF, $chevron "grad" h_p, f_p chevron.r > - alpha(h(p))$, so
  $a(p) > 0$. On the other hand, if $a(p) <= 0$, we get $b(p) > 0$. Indeed, if $b(p) = 0$,
  then
  $
    alpha(h(p)) + chevron "grad" h_p, f_p chevron.r_M <= 0,
  $
  but also
  $
    chevron "grad" h_p, f_p chevron.r_M > -alpha(h(p)),
  $
  which is clearly a contradiction. Hence $b(p) > 0$. This shows that $(a(p), b(p)) in P$ for
  all $p in cal(D)$. Now since $a$ and $b$ are locally Lipschitz (they only consist of 
  standard operations), the composition $lambda_"QP"(a(p), b(p))$ is also locally Lipschitz.
  Moreover, combining these into $kappa_"QP"$ also involves nothing but standard vector
  bundle operations, hence this is locally Lipschitz. This means that $Phi compose kappa_"QP"$
  is a locally Lipschitz vector field on $cal(D)$. The constraint in the CBF-QP ensures that
  the conditions of (ii) in @thm-forward-invariance are met, and hence $cal(C)$ is forward
  invariant.
], label: <cor-nonsmooth-solution>)

The global solution $kappa_"QP"$ is our first example of a _safety filter_. We give the
precise definition here, generalizing Definition 2 from @smooth_safety_filters.

#definition("Safety filter", [
  Let $Sigma = (pi, U, M, Phi)$ be a control system, let $h$ be a CBF defining $cal(C)$, and
  $cal(D)$ an open neighbourhood of $cal(C)$, with $alpha in cal(K)^e_oo$ from the 
  CBF inequality. A _safety filter_ is an assignment $S : Gamma(U) --> Gamma(U|_cal(D))$, with
  the following properties:
  - $d h_p Phi(S(kappa_d)(p)) >= -alpha(h(p))$ for all $p in cal(D)$,
  - $S(kappa_d)$ is locally Lipschitz whenever $kappa_d$ and $alpha$ are.
  If $S$ preserves smoothness of $kappa_d$, $alpha$, then we call it a _smooth safety filter_.
])

#example("Safety filter", [
  As we can clearly see from @thm-CBF-QP-solution and @cor-nonsmooth-solution, the assignment
  $
    S(kappa_d)(p) = kappa_d (p) + lambda_"QP" (a(p), b(p)) G_p^* "grad" h_p = kappa_"QP" (p)
  $
  is a safety filter.
])

Although it is in many cases sufficient to have local Lipschitz continuity, we may sometimes
require smoothness. Clearly, the function $lambda_"QP"$ is not smooth, and hence the controller
$kappa_"QP"$ is in general not smooth either. However, it is possible to approximate 
$lambda_"QP"$ using smooth functions. 

#definition("Half-Sontag function", [
  The _half-Sontag function_ $lambda_"HS" : RR^2 --> RR$ is defined by
  $
    lambda_"HS" (a, b) = cases(0 & b = 0,
      (-a + sqrt(a^2 + b^2)) / (2b) quad & b != 0
    )
  $
])

Although it is non-obvious, this function is in fact smooth on the set 
$cal(P) = {(a, b) in RR^2 | a > 0 or b > 0}$ (for reference, this is shown in Section A of 
@smooth_safety_filters).

The next corollary says that the half-Sontag function can guarantee safety as in 
@cor-nonsmooth-solution, but with the addition of also preserving the smoothness of some
desired controller $kappa$.

Moreover, in this case the filtered input $S(kappa_d)$ extends to a globally-defined smooth
controller in $Gamma(U)$. In other words, the modified safety filter (where we 
replace $lambda_"QP"$ by $lambda_"HS"$)
$
  S(kappa_d)(p) = kappa_d (p) + lambda_"HS" (a(p), b(p)) G_p^* "grad" h_p
$
is a smooth safety filter.

#proofcorollary([
  Let $Sigma$ be a control-affine system and $h$ a CBF for $Sigma$ on an open neighbourhood
  $cal(D) supset cal(C)$ with a smooth $alpha in cal(K)^e_oo$. For any smooth 
  $kappa in Gamma(U)$, the map $kappa_"HS" : cal(D) --> U$, given by 
  $
    kappa_"HS" (p) = kappa(p) + lambda_"HS" (a(p), b(p)) G_p^* "grad" h_p,
  $
  is smooth and satisfies $d h_p Phi(kappa_"HS" (p)) >= -alpha(h(p))$ for all $p in cal(D)$.
  Further, there is a globally-defined smooth controller $tilde(kappa)_"HS" in Gamma(U)$ for
  which $tilde(kappa)_"HS" (p) = kappa_"HS" (p)$ on a neighbourhood of $cal(C)$ contained in
  $cal(D)$.
], [
  To prove this, we start by noting that the proof of Theorem 2 in @smooth_safety_filters
  can be adapted to this proposition to verify that 
  $d h_p Phi(kappa_"HS" (p)) >= -alpha(h(p))$. Then
  Lemma 10.12 in @leesmooth gives the desired extension $kappa_"HS"$.
], label: <cor-safety-filter>)

== CBFs for Geometric Mechanical Systems

In this section, we aim to develop a method for synthesizing control barrier functions based
only on the configuration constraints. This will be done in the setting of Simple Mechanical
Control Systems (SMCS) (which, in spite of the name, are not simple at all...). As there is 
unfortunately not enough time to give a proper introduction to geometric mechanics, we 
will use the constructions as we need them. This may lead to some choices feeling ad hoc; 
a thorough introduction can be found in @geometric_control_mechanical_systems.

We will start by introducing the framework of SMCSs. This framework generalizes the familiar
Euler-Lagrange equations in $RR^n$ to the Riemannian setting.

#definition("Simple Mechanical Control System", [
  A _simple mechanical control system_ (SMCS) is a tuple $Sigma = (Q, g, V, cal(F))$ 
  consisting of the following data: An $n$-dimensional manifold $Q$ (called the 
  _configuration manifold_), a Riemannian metric $g$ (the _kinetic energy metric_), 
  a function $V in C^oo (Q)$ (the _potential function_), and a rank $m$ codistribution
  $cal(F)$ (the _input codistribution_).
])

#definition("Control Force", [
  A _control force_ for an SMCS $Sigma$ is a map $F : T Q --> cal(F)$ for which 
  $pi_(T^*Q) compose F = pi_(T Q)$.
])

We would like to write down the equations of motion for an SMCS. This requires us to use the
_Levi-Civita connection_ from @thm-Levi-civita, denoted by $nabla$. For a curve 
$q : I --> Q$ in the configuration manifold, $nabla_dot(q) dot(q)$ is the _geometric
acceleration_ of $q$, valued in $T Q$. In terms of $nabla$, the equations of motion are
written as 

$
  nabla_dot(q) dot(q) = -"grad" V_q + (F(dot(q)))^sharp.
$<eqn-SMCS-eqns-of-motion>

Let us explain what this means. $nabla_dot(q) dot(q)$ is shorthand for the covariant derivative
along the curve $q$, i.e. $nabla_dot(q) dot(q) = D_t dot(q)$. Note that since 
$dot(q) : T I tilde.equiv RR times I --> T M$, it is equivalent to a map $I --> T M$, in other 
words an element of $frak(X)(q)$.

Also, $"grad" V_q$ denotes the Riemannian gradient evaluated along $q(t)$, i.e.
$("grad" V_q)(t) = ("grad" V)(q(t))$. The last term, $(F(dot(q)))^sharp$, is evaluated
at $t in I$ by taking $(F_q(t) (dot(q)(t)))^sharp in T Q$. Hence the equality describes a 
smooth map $I --> T M$, and the left-hand side shows that it is in $frak(X)(q)$. 

If the control force $F$ is locally Lipschitz, @eqn-SMCS-eqns-of-motion lifts
to a vector field $X_F in frak(X)(T Q)$, i.e. the vector field $X_F$ exists, and  
solution curves $q$ satisfying @eqn-SMCS-eqns-of-motion are exactly the integral curves
of $X_F$. Hence, for all $v_q in T Q$ there is a unique maximal integral curve 
$dot(q) : I(v_q) --> T Q$ with $dot(q)(0) = v_q$.

It can be shown that @eqn-SMCS-eqns-of-motion determines a control-affine system with state
manifold $T Q$. However, working with this is not so convenient, as it involves computations
on the higher-order tangent bundle $T(T Q)$, since the dynamics in this case are a map
$Phi : T Q --> T (T Q)$. Hence we will continue to work in the Levi-Civita
formalism that we have now set up.

#definition("(Un)actuated distribution", [
  Let $Sigma$ be an SMCS. The _unactuated distribution_ $cal(U) Q$ of $Sigma$ is the coannihilator
  of the input codistribution. Explicitly, 
  $
    cal(U)_q Q = {v_q in T_q Q | chevron F_q ; v_q chevron.r = 0 quad forall F_q in cal(F)_q}.
  $
  The _actuated distribution_ $cal(A) Q$ is its $g$-orthogonal complement, so 
  $cal(A)_q Q = cal(U)_q Q^perp$.
])

We should interpret this as meaning: $cal(U) Q$ consists of all tangent vectors that result in no
change when some input $F_q$ is applied to it, in other words it tells us the directions
in which it is impossible to move given any input.

We should also note: As expected, $cal(A)_q Q$ is related to the input forces: We have
$cal(A)_q Q tilde.equiv sharp(cal(F)_q)$.

By construction, at each configuration $q in Q$, the tangent space $T_q Q$ splits as the direct
sum $T_q Q = cal(A)_q Q plus.o cal(U)_q Q$. Thus, for every $v_q in T_q Q$ there is a unique 
$v_q^cal(A) in cal(A)_q Q$ and $v_q^cal(U) in cal(U)_q Q$ for which $v_q = v_q^cal(A) + v_q^cal(U)$. This splitting induces 
vector bundle maps $pi_cal(A), pi_cal(U) : T Q --> T Q$, which project onto the factors of $T Q$. 
It is useful to understand the interaction between the covariant derivative and these maps.

#lemma([
  Let $(Q, g)$ be a Riemannian manifold and $X, Y in frak(X)(Q)$. For any vector bundle 
  map $A : T Q --> T Q$,
  $
    nabla_X (A compose Y) = A compose nabla_X Y + (nabla_X A) compose Y,
  $<eqn-nabla-1-1-tensor-field>
  where the covariant derivative $nabla_X A$ is computed as a (1, 1)-tensor field.
], [
  Let us recall that $(1, 1)$-tensor fields were identified with $C^oo (Q)$-bilinear maps
  $frak(X)(Q) times Omega(Q) --> RR$, and write $A(X, omega)$ for this pairing.
  Using @cov-derivative-properties we obtain 

  $
    (nabla_X A) (omega, Y) = X(A(omega, Y)) - A(nabla_X omega, Y) - A(omega, nabla_X Y).
  $

  Now we have $A(nabla_X omega, Y) = chevron nabla_X omega; A compose Y chevron.r$
  and $A(omega, nabla_X Y) = chevron omega; A compose nabla_X Y chevron.r$. Moreover,
  by @cov-derivative-properties again we have that 
  $
    X(A(omega, Y)) = nabla_X A(omega, Y) &= nabla_X chevron omega; A compose Y chevron.r \
    &= chevron nabla_X omega; A compose Y chevron.r 
    + chevron omega; nabla_X (A compose Y) chevron.r.
  $
  Using these substitutions, we see that we can reduce the equation to 
  $
    chevron omega; (nabla_X A) compose Y chevron.r 
    = chevron omega; nabla_X (A compose Y) chevron.r 
    - chevron omega; A compose nabla_X Y chevron.r.
  $
  Now if we note that this equation must hold for arbitrary $omega in Omega(Q)$, this directly 
  implies @eqn-nabla-1-1-tensor-field.
], label: <lem-cov-derivative-tensor-field>)

== Backstepping construction

We end this theory section by developing a method for synthesizing a CBF for an SMCS from a 
safety constraint on its configuration manifold $Q$. 

We will lift a configuration safety specification on $Q$ to a CBF on $T Q$ by penalizing 
error to a safe configuration-level vector field on $Q$. We will also develop the method
in a way that avoids computations of the higher-order tangent bundles like $T (T Q)$. The
process is outlined as follows:

#set enum(numbering: "i)")
+ Identify a safety specification $h_0$ on $Q$.
+ Find a smooth, safe velocity field $kappa$ for $h_0$ on $Q$.
+ Use $h_0, kappa$ in backstepping to produce a CBF for $Sigma$

We begin with the simplest task first: Defining what it means to be a safety specification.

#definition("Safety specification", [
  A _configuration safety specification_ on a manifold $Q$ is a function $h_0 in C^oo (Q)$ for
  which zero is a regular value. We denote its superlevel set $h_0^(-1) (RR_(>= 0))$ by
  $cal(C)_0$.
])

We will assume that some safety specification $h_0$ is already given. The first task is to
generate a smooth, safe velocity vector field on $Q$ for the configuration safety specification
$h_0$. To accomplish this, we construct a smooth vector field $kappa in frak(X)(Q)$ for which
$(d h_0)_q kappa_q > -alpha(h_0(q))$, for all $q$ in some open set $cal(D)_0 supset cal(C)_0$ and some
$alpha in cal(K)^e_oo$. Let us recall the single integrator system from @ex-integrator. We start
by showing that designing $kappa$ is reducible to designing a smooth safety filter for 
the single integrator on $Q$.

#lemma([
  Let $h_0$ be a safety specification and $kappa_"HS"^Q in frak(X)(Q)$ be any smooth safety
  filter for the single integrator on $Q$. Then there is an open set $cal(D)_0 supset cal(C)_0$ on
  which 
  $
    kappa_q = kappa_"HS"^Q (q) + delta "grad" h_0|_q
  $
  satisfies $(d h_0)_q kappa_q > -alpha(h_0(q))$ for all $q in cal(D)_0$ and any $delta > 0$.
  Here $alpha$ is again some $cal(K)^e_oo$ function.
], [
  Recall what it means to be a "safety filter": from @cor-safety-filter we see that 
  $kappa_"HS"^Q$ should be a map $frak(X)(Q) times cal(D)_0 --> T Q$. For any 
  $kappa in frak(X)(Q)$ it should satisfy 
  $
    kappa_"HS"^Q (kappa, p) = kappa(p) + lambda_"HS" (a(p), b(p)) G_p^* "grad" h_p.
  $
  However, this requires $h_0$ to be a CBF for the single integrator on $Q$, which we 
  now will prove is the case.

  Fix some smooth $alpha in cal(K)^e_oo$, and let $V supset cal(C)_0$ be an open set for which 
  $V backslash cal(C)_0$ contains no critical points. For any $q in V$, either $h_0 (q) > 0$ or $(d h_0)_q$ is nonzero, since there
  are no critical points. This implies that 

  $
    sup_(v_q in T_q Q) (d h_0)_q (v_q) > -alpha(h_0 (q)),
  $

  since if $h_0 (q) > 0$ we may pick $v_q = 0$, and otherwise $(d h_0)_q$ is nonzero, meaning
  that we can choose the LHS arbitrarily large. Thus $h_0$ is a CBF on the single integrator.
  Then @cor-safety-filter gives a smooth safety filter $kappa_"HS"^Q$ with a non-strict barrier
  inequality on an open set $cal(D)_0 supset cal(C)_0$, namely
  $
    d h_p kappa_"HS"^Q (p) >= -alpha(h(p)).
  $
  Adding $delta "grad" h_0$ to $kappa_"HS"^Q$ makes the inequality strict on $cal(D)_0$. To see this,
  simply note that 

  $
    d h_p (kappa_"HS"^Q (p) + delta "grad" h_0 (q)) = &
    d h_p (kappa_"HS"^Q (p)) + d h_p (delta "grad" h_0 (q)) \ 
    = & d h_p (kappa_"HS"^Q (p)) + delta g("grad" h_0 (q), "grad" h_0 (q)).
  $
  This concludes the proof.
], label: <lem-safety-filter>)

This means that, given any configuration safety specification, we can find a smooth, globally
defined safe vector field that satisfies a strict barrier condition on a neighbourhood of 
$cal(C)_0$. 

Now we will discuss the construction of a CBF for a mechanical system. We will consider
the CBF candidate 

$
  h(v_q) = h_0 (q) - epsilon / 2 norm((v_q - kappa_q)^cal(A))^2
$<eqn-CBF-from-safety-spec>

for $v_q in T_q Q$, where $epsilon > 0$ is a design parameter and $norm(dot)$ is induced
by the kinetic energy metric. We interpret the norm term as penalizing the projection
of error to the safe velocity field $kappa_q$ onto the space of directions in which we 
can actuate: In other words, we penalize errors that could have been resolved given
our actuation conditions. The scalar $epsilon$ tunes how close $h$ is to the constraint
$h_0$ on $Q$; a smaller $epsilon$ yields a function that better approximates the safe 
configuration set, at the cost of potentially higher actuation. 

Now we must show that $h$ is a CBF for $Sigma$. We will use the equations of motion described
in @eqn-SMCS-eqns-of-motion, and write $dot(h) (v_q, F_q)$ in place of 
$d h_v_q Phi (v_q, F_q)$; in other words the CBF condition can be written as
$sup_(F_q in cal(F)_q) dot(h)(v_q, F_q) > -alpha(h(v_q))$. As $dot(h) (v_q, F_q)$ and 
$d h_v_q Phi (v_q, F_q)$ are equivalent, our CBF theory translates immediately.

#lemma([
  Let $Sigma$ be an SMCS and $kappa in frak(X)(Q)$. Consider the CBF candidate $h$ described 
  above. For any $v_q in T_q Q$ and $F_q in cal(F)_q$, we have
  $
    dot(h)(v_q, F_q) = (d h_0)_q (v_q) + epsilon chevron sigma_q^cal(A), nabla_v_q kappa_q
    + "grad" V_q - (nabla_v_q pi_cal(A))(sigma_q) chevron.r - epsilon chevron F_q ; sigma_q^cal(A) chevron.r
  $<eqn-the-goal>
  where $sigma_q = v_q - kappa_q$ and $nabla_v_q pi_cal(A)$ is the covariant derivative of $pi_cal(A)$ as
  a (1, 1)-tensor field.
], [
  Let $dot(q) : I(v_q) --> T Q$ be the unique maximal solution to @eqn-SMCS-eqns-of-motion 
  under a control force $F$ with $F(v_q) = F_q$, such that $dot(q)(0) = v_q$. We have
  by @thm-metric-connection-property and @lem-cov-derivative-tensor-field that 
  $
    d / (d t) 1/2 norm(sigma^cal(A))^2 &= d / (d t) 1/2 chevron sigma^cal(A), sigma^cal(A) chevron.r  \
    &= chevron sigma^cal(A), nabla_dot(q)(sigma^cal(A)) chevron.r  \
    &= chevron sigma^cal(A), (nabla_dot(q)sigma)^cal(A) + (nabla_dot(q) pi_cal(A))(sigma) chevron.r.
  $
  Now apply linearity $(nabla_dot(q) sigma = nabla_dot(q) dot(q) - nabla_dot(q) kappa_q)$ to get
  $
    &= chevron sigma^cal(A), (nabla_dot(q) pi_cal(A))(sigma) - nabla_dot(q)kappa_q chevron.r + 
    chevron sigma^cal(A), nabla_dot(q) dot(q) chevron.r.
  $
  Finally, applying @eqn-SMCS-eqns-of-motion (the equations of motion) gives
  $
    &= chevron sigma^cal(A), (nabla_dot(q) pi_cal(A))(sigma) - nabla_dot(q)kappa_q - "grad" V_q chevron.r - 
    chevron F(dot(q)); sigma^cal(A) chevron.r.
  $
  Since $dot(h)(v_q, F_q) = d / (d t)|_(t = 0) h(dot(q))$, @eqn-the-goal follows by 
  substituting the above into 
  $d / (d t)|_(t = 0) h(dot(q)) = 
  ((d h_0)_q dot(q) - epsilon / 2 d / (d t) norm(sigma^cal(A))^2)|_(t = 0)$.
], label: <lem-lemma-3>)

The next theorem establishes that $h$ is indeed a CBF, provided that the unactuated distribution
is not needed for configuration safety.

#theorem("h is a CBF", [
  Consider an SMCS $Sigma = (Q, g, V, cal(F))$. Let $h_0$ be a configuration safety 
  specification, and let $kappa in frak(X)(Q)$ be a smooth vector field as obtained from 
  @lem-safety-filter. Suppose that $cal(U)_q Q subset ker (d h_0)_q$ for all 
  $q in cal(D)_0$. Then, for all $epsilon > 0$, $h$ from @eqn-CBF-from-safety-spec is a
  CBF for $Sigma$ on $T cal(D)_0 subset T Q$, with the same $alpha in cal(K)^e_oo$ as on 
  @lem-safety-filter.
], [
  We will prove that 
  $
    sup_(F_q in cal(F)_q) dot(h) (v_q, F_q) > -alpha(h(v_q))
  $
  for all $v_q in T cal(D)_0$. 

  Fix some $q in cal(D)_0$ and $v_q in T_q cal(D)_0$. We consider first the case where 
  $(v_q - kappa_q)^(cal(A)) = 0$. Fix any $F_q in cal(F)_q$. As $v_q$ admits a unique 
  decomposition $v_q = v_q^cal(A) + v_q^(cal(U))$, it must satisfy 
  $v_q = kappa_q^cal(A) + v_q^cal(U)$. Now apply @lem-lemma-3. Since the actuated error 
  $sigma^cal(A)$ is zero, the expression reduces to
  $
    dot(h)(v_q, F_q) = (d h_0)_q v_q,
  $
  and since $cal(U)_q Q subset ker (d h_0)_q$, we can see that 
  $
    dot(h)(v_q, F_q) = (d h_0)_q (kappa_q^cal(A) + v_q^cal(U)) = (d h_0)_q kappa^cal(A)_q
    = (d h_0)_q kappa_q,
  $
  where the last equality just follows from writing 
  $kappa_q = kappa_q^cal(A) + kappa_q^cal(U)$. Now by @lem-safety-filter, $kappa_q$ satisfies
  $
    dot(h)(v_q, F_q) = (d h_0)_q kappa_q > -alpha(h_0 (q)).
  $
  Now since $(v_q - kappa_q)^cal(A) = 0$, we have $h_0(v_q) = h_0(q)$. Replacing this in the
  above equation completes the first case.

  Now suppose $(v_q - kappa_q)^cal(A) != 0$. Then there exists $F_q in cal(F)_q$ such that 
  $chevron F_q ; (v_q - kappa_q)^cal(A) chevron.r != 0$. Since @lem-lemma-3 establishes
  that $dot(h)(v_q, F_q)$ is affine in $F_q$, we must have that 
  $
    sup_(F_q in cal(F)_q) dot(h)(v_q, F_q) = + oo.
  $
  Hence we can in either case conclude that 
  $
    dot(h)(v_q, F_q) > -alpha(h_0(v_q))
  $
  for all $v_q in T cal(D)_0$, as we wanted.
], label: <thm-CBF-main>)

Finally, we prove that under the circumstances of @thm-CBF-main, the set $cal(C)_0$ is actually
forward invariant.

#theorem("Forward invariance under CBF control", [
  Consider the setting of @thm-CBF-main. Let $F$ be any locally Lipschitz control force for
  which $dot(h)(v_q, F(v_q)) >= -alpha(h(v_q))$ for all $v_q in T cal(D)_0$. For any safe initial 
  velocity $dot(q)(0) = dot(q)_0$ with $h(dot(q)_0) >= 0$, the trajectory 
  $dot(q) : I(dot(q)_0) --> T Q$ of the closed-loop system satisfies $q(t) in cal(C)_0$ for all
  $t in I_(>= 0)(dot(q)_0)$.
], [
  We'll apply @thm-forward-invariance, with $X = X_F$ as our vector
  field and $M = T Q$ as the state manifold, and $cal(D) = T cal(D)_0$. Now we have proved the
  barrier inequality, so (ii) applies and $h(dot(q_0)) >= 0$ implies that $h(dot(q)(t)) >= 0$
  for all $t in I_(t >= 0)(dot(q))$. Since $h_0(q) >= h(v_q)$ for any $v_q in T Q$ basically
  by definition, we conclude $h_0(q(t)) >= h(dot(q)(t)) >= 0$ for all 
  $t in I_(t >= 0)(dot(q))$.
])

Now we can apply the theory of safety filters that we described in @subseq-safety-filters,
with only minor modifications. To see this, recall that we may write $dot(h)$ as 
$
  dot(h)(v_q, F_q) = (d h_0)_q (v_q) + 
  underbrace((epsilon chevron sigma_q^cal(A), nabla_v_q kappa_q + "grad" V_q - (nabla_v_q pi_cal(A))(sigma_q) chevron.r), =: c(v_q)) 
  - epsilon chevron F_q ; sigma^cal(A) chevron.r,
$
hence $dot(h)$ is affine in $F_q$. Now we can define a metric on the fiber $cal(F)_q$
as follows: 
$
  g_cal(F)(F_q, H_q) = g(F_q^sharp, H_q^sharp),
$
this is known as the _dual metric_ on $cal(F) subset T^* Q$. We can then see that 
$chevron F ; sigma^cal(A) chevron.r = g_cal(F)(F, (sigma^cal(A))^flat)$.

Now suppose we are given some desired control force $F_d$.
With this simpler form, we can consider the optimization problem
$
  F_"QP"(v_q) = "argmin"_(F in cal(F)_q) norm(F - F_d (v_q))^2 "s.t." 
  dot(h)(v_q, F) >= -alpha(h(v_q)).
$
This is completely analogous to the CBF-QP we defined in @subseq-safety-filters, and the 
closed-form solution also carries over exactly, since the proof there only involved the
usage of Cauchy-Schwarz on the fibers. The only difference is that $c$ replaces $f$, 
and $-epsilon (sigma^cal(A))^flat$ replaces $G^* "grad" h$. Thus we get the expression
(and safety filter)
$
  F_"QP" = F_d - epsilon lambda_"QP" (a, b) (sigma^cal(A))^flat,
$<eqn-final-safety-filter>
where $a(v_q) = alpha(h(v_q)) + dot(h)(v_q, F_d (v_q))$, and 
$b(v_q) = epsilon^2 norm(sigma^cal(A))^2_g$.

#pagebreak()

= Simulated example and results <sec-simulation>

== Derivation of simulated equations

We will simulate the equations of motion for an underactuated satellite, following 
@bundles.

Let us start by defining the SMCS associated to the satellite model. In this case we will
choose $Q = "SO"(3)$, representing the orientation of the satellite. 
Now let $R(t)$ be 
some curve in $"SO"(3)$. Then $R(t)^T R(t) = I$, so differentiating and using the product
rule tells us that 
$dot(R)(t)^T R(t) = -R(t)^T dot(R)(t)$, in other words $dot(R)(t)^T R(t)$ is in 
$frak("so")(3)$, and we can denote it by $hat(Omega(t))$. $Omega(t) in RR^3$ is what is 
usually referred to as the _body angular velocity_.

By our discussion in @subsec-lie-groups, we have
$T Q tilde.equiv "SO"(3) times RR^3 tilde.equiv "SO"(3) times frak("so")(3)$. 
The differential of the left translation map $d L_R^(-1) : T_R "SO"(3) --> T_I "SO"(3)$
is (always) an isomorphism, and hence we view elements of $T_R "SO"(3)$ as being of
the form $R hat(Omega)$. This is how Lie groups naturally encode the concept of changing
reference frames.

We'll define an inertia
matrix $J = "diag"(J_perp, J_perp, J_3)$ where the first two elements on the diagonal
are equal. We define the kinetic energy metric at $T_R "SO"(3)$ as (inspired by the usual 
rotational kinetic energy):
$
  g_R (R hat(Omega), R hat(Omega)') = Omega^T J Omega'.
$
Then this gives a Riemannian metric on $"SO"(3)$. 

We consider the satellite to be unaffected by any gravitational field, and hence the 
potential energy function is just $V = 0$. As for the forces, we consider a satellite 
actuated along only the body-fixed $e_1$ and $e_2$-axes. Mathematically this means that 
$cal(F) = "span"{f^1, f^2}$, where the covector fields $f^a$ for $a = 1, 2$ are defined at a 
point 
$R$ by $f^a_R (R hat(Omega)) = Omega_a$ (recall that $f^a_R$ should be a map 
$T_R "SO"(3) --> RR$). The span here should be interpreted fiberwise: At each $R$, 
$cal(F)_R = "span"{f^1_R, f^2_R}$ in the usual linear algebra sense.

It follows that we can write any control force 
$F : T"SO"(3) --> cal(F)$ as 
$F(R hat(Omega)) = tau^1_R (Omega) f^1_R (Omega) + tau^2_R (Omega) f^2_R (Omega)$,
where $tau_(1,2) in C^oo (T"SO"(3))$. In other words, $F(R hat(Omega)) = tau^T Omega$ if 
$
  tau = vec(tau_1, tau_2, 0).
$

Now we write down the equations of motion.

Let $q : I --> "SO"(3)$ denote some path, and write $R(t) = q(t)$. Recall that we would write
$dot(q)(t)$ for 
$
  d q_t (evaluated(d / (d x))_t) in T_q(t)"SO"(3).
$
Then we have that $dot(q)(t) = dot(R)(t) = R(t) hat(Omega(t)) in T_R(t)"SO"(3)$. Now we want
to compute $nabla_dot(q) dot(q)$. To do this, we will show that $dot(q)$ is extendible. 
It is easiest to see if we identify $T_R(t)"SO"(3)$ with $RR^3$. Then the standard basis 
$e_i$ gives a left-invariant vector field $(e_i)^L_(R) = R e_i$. 
Now we can define a vector field along $q$ by 
$
  V(t) = sum_i Omega_i (t) (e_i)^L_R(t),
$
and we see that $V(t) = R(t) Omega(t)$, and passing through $hat((dot))$ again we get 
$dot(q)(t) = V(t)$. Now recall that $nabla_dot(q) dot(q)$ was just shorthand for
$D_t (dot(q))$, where the $D_t$ operator was induced by $q$. Now we use properties
(ii) and (iii) from @thm-curve-derivative to compute 

$
  D_t dot(q) = D_t V &= sum_i D_t (Omega_i e_i^L) \
  &= sum_i dot(Omega)_i e_i^L + Omega_i D_t e_i^L \
  &= sum_i dot(Omega)_i e_i^L + Omega_i nabla_dot(q) e_i^L
$

The connection $nabla_dot(q)$ is the Levi-Civita connection induced by the kinetic energy 
metric, and $dot(q) = Omega^L$. Hence we may apply @prop-closed-form-connection to 
write 
$
  nabla_dot(q) e_i^L = nabla_(Omega^L) e_i^L &= (nabla^frak(g)(Omega, e_i))^L \
  &= 1/2 [Omega, e_i] - 1/2 I^sharp ("ad"^*_Omega I^flat (e_i) + "ad"_(e_i)^* I^flat (Omega)).
$<eqn-kinetic-energy>
The expression looks scary, but we can make simplifications. The bracket is just cross product,
and we had $"ad"_xi (eta) = [xi, eta]$ so that the dual map is just 
$"ad"^*_xi (alpha) = alpha compose "ad"_xi$. The inner product is $I(xi, eta) = xi^T J eta$.
Moreover, the  $sharp$ and $flat$ maps have an 
even simpler interpretation than usual here. On a vector space $V$ and for an inner product 
$I$ we may define $I^flat (u) = I(u, dash)$, $V --> V^*$, and take $I^sharp$ to just be 
the inverse. Hence $I^flat (eta) = J eta$, $I^sharp (alpha) = J^(-1) alpha$, where the 
matrix representations come from the basis / dual basis of $RR^3$. We can also compute 
that 
$
  ("ad"^*_xi alpha) (eta) = alpha([xi, eta]) = alpha^T (xi times eta) = (alpha times xi)^T eta
$
using basis representations. Hence $"ad"^*_xi alpha = alpha times xi$. This lets us simplify
@eqn-kinetic-energy to
$
  1/2 x times e_i - 1/2 J^(-1) (J e_i times Omega + J Omega times e_i).
$
Now multiply in the scalar $Omega_i$, and sum up all the $i$ to get 
$
  nabla_dot(q) dot(q) = dot(Omega) + J^(-1) (J Omega times Omega).
$
Clearly, putting $0$ on the LHS gives the Euler-Lagrange equations with no torque. The right-hand side
is 
$
  -"grad" V_q + (F(dot(q)))^sharp,
$
and $V = 0$, so we are left with $(F(dot(q)))^sharp$, which is (under the identifications
we've made so far) nothing but $J^(-1) tau$. Hence we can cancel the $J$ to arrive at the 
Euler-Lagrange equations
$
  dot(R) = R hat(Omega), quad J dot(Omega) + Omega times J Omega = tau.
$
Let us now describe the actuation geometry in an explicit way.

The unactuated distribution should be the coannihilator of $cal(F)$, and under the
identifications we've made this is just ${Omega : tau^T Omega = 0 forall tau} = "span" e_3$. 
Then
the actuated distribution is $cal(U)^perp = "span"{e_1, e_2}$. The projection maps are given
by $pi_cal(A) = P = "diag"(1, 1, 0)$ and $pi_cal(U) = "diag"(0, 0, 1)$.

Let us now consider the safety specification. We use the same one as in 
@bundles, i.e. 
$
  h_0(R) = e_3^T R e_3 - cos(theta_"safe"),
$
and let $cal(C)_0 = h_0^(-1)(RR_(>=0))$.
Now we go through the backstepping procedure step by step. To begin with we need to find
a smooth safety filter and compute $kappa_q$ from @lem-safety-filter. 
As is noted in @bundles, $cal(C)_0$ is a compact set, and so the form 
$
  kappa_q = delta evaluated("grad" h_0)_q
$
works. By definition of the Riemannian gradient, 
$(evaluated("grad" h_0)_R)^T J Omega = (d h_0)_R (Omega)$.

Now introduce the coordinate $w = R^T e_3$. Then $e_3^T R e_3 = w_3$, and for $R(t)$ we
get 
$
  dot(w) = dot(R)^T e_3 = -hat(Omega)R^T e_3 = -hat(Omega) w = w times Omega,
$
and so
$(d h_0)_R (R hat(Omega)) = dot(w)_3 = (w times Omega)_3 = -w_2 Omega_1 + w_1 Omega_2$.
By looking at the expression for the Riemannian gradient, we can see that 
$
  evaluated("grad" h_0)_R(t) 
  = J^(-1) vec(-w_2 (t), w_1 (t), 0) 
  = 1 / J_perp vec(-w_2 (t), w_1 (t), 0).
$
Hence, we have the expression $kappa_q (R) = delta / J_perp vec(-w_2 (t), w_1 (t), 0)$.
Now we can compute the control barrier function. We define $sigma = Omega - kappa_q(R)$, so
that $sigma^cal(A) = pi_cal(A) sigma = (sigma_1, sigma_2, 0)$. The norm is induced by the kinetic energy
metric, so $norm(sigma^cal(A))^2 = J_perp (sigma_1^2 + sigma_2^2)$, and hence 
$
  h(R, Omega) &= h_0(R) - epsilon / 2 norm(sigma^cal(A))^2 = \
  &= w_3 - cos(theta_"safe") - (epsilon J_perp) / 2 (sigma_1^2 + sigma_2^2).
$
There are explicit expressions for the $sigma_i$:
- $sigma_1 = Omega_1 + (delta w_2) / J_perp$
- $sigma_2 = Omega_2 - (delta w_1) / J_perp$
Computing the derivative of $h$ is now a matter of using the identities  
$dot(w) = w times Omega$, $J dot(Omega) + (Omega times J Omega) = tau$, 
as well as the chain rule. The computation is quite mechanical, so 
we omit it. The final expression for $dot(h)$ is 
$
  dot(h) = (w_1 Omega_2 - w_2 Omega_1) - epsilon J_perp (sigma_1 nu_1 + sigma_2 nu_2) - epsilon
  (sigma_1 tau_1 + sigma_2 tau_2),
$
where 
$
  nu_1 = 1 / J_perp ((J_perp - J_3) Omega_2 Omega_3 + delta (w_3 Omega_1 - w_1 Omega_3)), \
  nu_2 = 1 / J_perp (-(J_perp - J_3) Omega_1 Omega_3 + delta (w_3 Omega_2 - w_2 Omega_3)). \
$

As an aside, we note also that we can choose the $cal(K)^e_oo$ function $alpha$ from 
@lem-safety-filter to be $alpha(r) = gamma r$ for $gamma > 0$. This means that we can now
compute the safety filter in @eqn-final-safety-filter by putting together all of our
computations so far.

Now we explain how to reduce to a fully actuated system on $S^2$, and create a PD controller
for reference tracking. There is a natural
candidate for a map (i.e. variable change) that allows us to achieve this:
$
  R |-> R e_3.
$
This is a reasonable choice since the actuation geometry only allows us to rotate about the
$e_1$ and $e_2$ axes. Indeed, we will show that this map induces an isomorphism 
$
  "SO"(3) slash "SO"(2) tilde.equiv S^2.
$
To show this, recall that our dynamics are given by 
$
  dot(R) = R hat(Omega), \
  J dot(Omega) + Omega times J Omega = tau,
$
and hence consider the replacement 
$
  (R, Omega, tau) |-> (R S, S^T Omega, S^T tau) = (R', Omega', tau').
$
where $S = e^(theta hat(e)_3)$ is an arbitrary rotation in $"SO"(2)$, realized as
a subgroup of $"SO"(3)$ where the $e_3$-axis is fixed. Now we examine the dynamics:
$
 dot(R') = dot(R) S = R hat(Omega) S = R S (S^T hat(Omega) S) = R' hat(S^T Omega).
$
This shows that $dot(R') = R' hat(Omega')$, since 
$S^T hat(Omega) S = hat(S^T Omega)$.

Now we will also show that the differential equation for $Omega$ is invariant. We need
two facts.
1. $S^T J S = J$. This follows from $J = "diag"(J_perp, J_perp, J_3)$.
2. $S^T Omega times S^T Omega'= S^T (Omega times Omega')$.

Then, with $Omega' = S^T Omega$, we get

$
  J dot(Omega') + Omega' times J Omega &= S^T (J dot(Omega)) + S^T Omega times S^T J Omega \
  &= S^T (J dot(Omega) + Omega times J Omega) = S^T tau = tau'.
$

This shows that $(R', Omega', tau')$ solves the same equations as $(R, Omega, tau)$. Moreover,
the actuation conditions are also the same: If 
$
  tau = vec(tau_1, tau_2, 0),
$
then 
$
  S^T tau = vec(*, *, 0),
$
meaning that $tau'$ has the same actuation conditions as $tau$. We conclude that
the map $R |-> R e_3$ descends to an isomorphism 
$
  "SO"(3) slash "SO"(2) tilde.equiv S^2,
$
and by what we just showed the dynamics are equivalent as well. Hence we can simulate the 
differential equations by passing to $z = R e_3$, using a PD controller to obtain a nominal
input, lift this input back to $"SO"(3)$, and apply it to our state. 

Hence, we must describe the reduced dynamics of $z$. We start with 
$
  dot(z) = dot(R) e_3 = R hat(Omega) e_3 = R (Omega times e_3) = R vec(Omega_2, -Omega_1, 0).
$
Now differentiate $dot(z) = R (Omega times e_3)$. We get
$
  dot.double(z) &= dot(R) (Omega times e_3) + R (dot(Omega) times e_3) \
  &= R [Omega times (Omega times e_3) + dot(Omega) times e_3].
$
We will now compute the expression inside the bracket. Using the double cross product rule,
$
  Omega times (Omega times e_3) = Omega Omega_3 - norm(Omega)^2 e_3.
$
Now we have 
$
  dot(Omega) times e_3 = vec(dot(Omega)_2, -dot(Omega)_1, 0),
$
and from $J dot(Omega) = tau - Omega times J Omega$,
where $rho = (J_perp - J_3) / J_perp$,
$
  dot(Omega)_1 = rho Omega_2 Omega_3 + tau_1 / J_perp, \
  dot(Omega)_2 = -rho Omega_1 Omega_3 + tau_2 / J_perp. 
$
Putting these two expressions together, we obtain the following:
$
  dot(Omega) times e_3 = -rho Omega_3 vec(Omega_1, Omega_2, 0) + 
  1 / J_perp vec(tau_2, -tau_1, 0).
$
But we are not quite done yet. We have that 
$
  z times dot(z) = R vec(Omega_1, Omega_2, 0), \
  norm(dot(z))^2 = Omega_1^2 + Omega_2^2.
$
Finally, combining all these expressions with the one in the bracket yields
$
  dot.double(z) = (J_3 Omega_3) / J_perp (z times dot(z)) - norm(dot(z))^2 z + u,
$
with $u = 1 / J_perp R(tau_2, -tau_1, 0)$.

It can be shown that this system is fully actuated, but we will
prove this. We can also find an unsafe nominal PD controller as follows.
Define $omega_d = z_d times dot(z)_d$, so that $dot(omega)_d = z_d times dot(z)_d$.
Moreover, define the projection onto $z$ by $P_z$, i.e. 
$
  P_z (u) = u - (z^T u)z,
$
and introduce the velocity error coordinate $sigma_v = v - omega_d times z$. Here $v = dot(z)$, 
simply.
Now we define the PD controller by 
$
  u_d = k_p P_z (z_d) - k_d sigma_v + dot(omega)_d times z + P_z (omega_d times v) - 
    (J_3 Omega_3) / J_perp (z times v)
$
Instead of formally proving that this makes the system track $z_d$ stably, we instead
use a computed example to illustrate its effectiveness (this thesis has enough proofs as it
is!). 

Below is pseudocode explaining how the control algorithm is implemented, without
any safety filter.

```python
# ---------- initial conditions ----------
R[0]     = eye(3)
Omega[0] = 0

# ---------- feedback (no filter) ----------
def compute_torque(i, R, Om):
    z   = R[:, 2]                              # R e_3
    v   = R @ [Om[1], -Om[0], 0]               # zdot = R (Om x e_3)
    lam = J_3 * Om[2] / J_perp

    a_pd = Proj(z, Zd_all[i])                  # Proj corresponds to P_z
    sigma_v  = v - cross(Wd_all[i], z)
    u_d  = (k_p * a_pd - k_d * sigma_v
            + cross(dWd_all[i], z)
            + Proj(z, cross(Wd_all[i], v))
            - lam * cross(z, v))

    u_b   = R.T @ u_d
    tau_d = [-J_perp * u_b[1],  J_perp * u_b[0]]
    return append(tau_d, 0)

# ---------- simulation loop ----------
for i in range(n_steps - 1):
    Ri, Om = R[i], Omega[i]
    tau = compute_torque(i, Ri, Om)
    Omega[i+1] = Om + Delta * (J_inv @ (tau - cross(Om, J @ Om)))
    R[i+1]     = norm_matrix(Ri + Delta * Ri @ hat(Om))
```

The simulation output can be seen as a sphere plot in @fig-sphere-plot-unfiltered. It 
is clear that the state variable (starting on the north pole of the sphere) tracks 
the reference trajectory (the blue dotted line) excellently.

#figure(
  image("images/sphere-plot-unfiltered.svg", width: 100%),
  caption: [Sphere plot showing how the system evolves over time.]
)<fig-sphere-plot-unfiltered>

The only remaining part is to find an explicit expression for the safety filter 
@eqn-final-safety-filter. This is fairly easy; we need only use expressions we have 
already derived. Recall that the safety filter was given by 
$
  F_"QP" = F_d - epsilon lambda_"QP" (a, b) (sigma^cal(A))^flat,
$
where $a(v_q) = alpha(h(v_q)) + dot(h)(v_q, F_d (v_q))$, and 
$b(v_q) = epsilon^2 norm(sigma^cal(A))^2_g$.
We have in our case 
$
  sigma^cal(A) =: sigma = vec(Omega_1 + mu w_2, Omega_2 - mu w_1).
$
Hence $b = epsilon^2 norm(sigma)^2$.
As for $a$, recall that we chose the $cal(K)^e_oo$ function $alpha(r) = gamma r$ for some
chosen $gamma > 0$. Combine this with the expressions for $h$ and $dot(h)$ to get 

#math.equation(block: true, numbering: none)[
  $
    a = gamma (w_3 - cos(theta_"safe") - (epsilon J_perp) / 2 (sigma_1^2 + sigma_2^2))
    + (w_1 Omega_2 - w_2 Omega_1) - epsilon J_perp (sigma_1 nu_1 + sigma_2 nu_2) 
    - epsilon (sigma_1 tau_1 + sigma_2 tau_2)
  $

]
Hence the full safety filter looks like 

$
  tau = cases(
    tau_d &"if" a >= 0 "or" b = 0,
    tau_d + a / (epsilon norm(sigma)^2) sigma quad &"otherwise"
  )
$

Below is pseudocode for the filtered control algorithm. Only the new parts are highlighted.

#[
  #show raw.line: l => {
    if l.text.contains("# NEW") { l }
    else { text(fill: luma(170), l.text) }
  }

  ```python
  # ---------- initial conditions ----------
  R[0]     = eye(3)
  Omega[0] = 0

  # ---------- feedback ----------
  def compute_torque(i, R, Om):
      w   = R.T[:, 2]                        # NEW: w = R^T e_3
      z   = R[:, 2]                          # z = R e_3
      v   = R @ [Om[1], -Om[0], 0]           # zdot = R (Om x e_3)
      lam = J_3 * Om[2] / J_perp

      # nominal geometric PD on S^2
      a_pd = Proj(z, Zd_all[i])
      sigma_v  = v - cross(Wd_all[i], z)
      u_d  = (k_p * a_pd - k_d * sigma_v
              + cross(dWd_all[i], z)
              + Proj(z, cross(Wd_all[i], v))
              - lam * cross(z, v))

      u_b   = R.T @ u_d
      tau_d = [-J_perp * u_b[1],  J_perp * u_b[0]]

      # ---- safety filter ----
      mu  = delta / J_perp                                         # NEW
      sigma_1 = Om[0] + mu * w[1]                                  # NEW
      sigma_2 = Om[1] - mu * w[0]                                  # NEW
      h   = w[2] - cos(theta_safe) - epsilon * J_perp * 0.5 * (sigma_1**2 + sigma_2**2) # NEW
      nu_1 = rho * Om[1] * Om[2] + mu * (w[2] * Om[0] - w[0] * Om[2]) # NEW
      nu_2 = -rho * Om[0] * Om[2] + mu * (w[2] * Om[1] - w[1] * Om[2]) # NEW
      beta = (w[0] * Om[1] - w[1] * Om[0]) - epsilon * J_perp * (sigma_1 * nu_1 + sigma_2 * nu_2) # NEW
      n   = -epsilon * [sigma_1, sigma_2]                          # NEW
      a_f = beta + dot(n, tau_d) + gamma * h                       # NEW
      b   = dot(n, n)                                              # NEW
      if b <= 1e-12 or a_f >= 0:                                   # NEW
          return append(tau_d, 0)                                  # NEW
      return append(tau_d - a_f / b * n, 0)                        # NEW

  # ---------- simulation loop ----------
  for i in range(n_steps - 1):
      Ri, Om = R[i], Omega[i]
      tau = compute_torque(i, Ri, Om)
      Omega[i+1] = Om + Delta * (J_inv @ (tau - cross(Om, J @ Om)))
      R[i+1]     = norm_matrix(Ri + Delta * Ri @ hat(Om))

  ```
]

We ran the simulation with the same reference signal as in the unfiltered case and 
obtained the results shown in @fig-sphere-plot. As we can see, the input successfully
keeps the state within the safe region.

#figure(
  image(
    "images/sphere-plot.svg", 
    width: 150%
  ),
  caption: [Sphere plot showing the trajectory in the reduced dynamics. The unsafe 
    trajectory is shown as the dotted blue line, while the adjusted trajectory is the 
    red line.]
)<fig-sphere-plot>

It should be noted that there is some deviation between the reference and the signal, even 
when the system is inside the safe region. This could be due to integration errors in the 
explicit Euler method, or suboptimal tuning of the feedback/filter variables.

The performance can be somewhat improved by increasing the gains in the PD controller. With 
increased gains
$k_d = k_p = 4$, @fig-sphere-plot-high-gain shows that the result tracks the reference more 
closely.

#figure(
  image("images/sphere-plot-high-gain.svg", width: 100%),
  caption: [Better tracking at higher PD gains.],
)<fig-sphere-plot-high-gain>

== Numerical parameters and implementation details

The simulation script was written in `Python 3.14.10`, using `numpy` and `jax` for 
matrix math and automatic differentiation.#footnote[
  The full code, as well as the source code for this document, can be found at 
  #link("https://github.com/angrycompany16/Prosjektoppgave")
] The derivatives of the reference signal, as well as
other related signals, are computed using automatic differentiation for increased accuracy
and speed, using `jax`. The simulation loop itself is a simple explicit Euler integration 
scheme, with `n = 10000` steps. The system was simulated from $t = 0$ to $t = 16 pi$ (there
is no particular reason for choosing this value beyond the author's whims). A value
of $theta_"safe" = pi / 3$ was used. As for system and control parameters, they are
listed in @table-parameters.

#figure(
  table(
    columns: 2,
    $J_perp$, $4$,
    $J_3$, $10$,
    $k_p$, $1 "or" 4$,
    $k_d$, $1 "or" 4$,
    $delta$, $1$,
    $epsilon$, $0.1$,
    $gamma$, $1$,
  ),
  caption: [Physical and control parameters from the simulation.]
)<table-parameters>

We also give an explicit description of the input signal. Let 
$
  phi(t) = (2 pi t) / t_"end",
$
and define also
$
  theta(t) = theta_"safe" + 0.2 sin(t).
$
Then the reference is given by 
$
  z_d (t) = vec(sin theta cos phi, sin theta sin phi, cos theta).
$

#pagebreak()

= Conclusion

This thesis has explained the theory of geometric CBFs, starting from basic differential 
geometry and ending with a simulated example. The simulated results agree with the 
theory, in the sense that the backstepping-based safety filter enforces the safety
constraints on the configuration manifold. 

There are a few discrepancies and limitations worth discussing: In particular, the filtered
trajectory deviates somewhat from the reference when the filter is active. This could be 
remedied by increasing the gains in the nominal PD controller.

One of the most important observations we can make is the importance of Lie groups in 
the theory of mechanical and control systems in this context. The Lie groups are simple
enough to provide explicit formulas that are useful for numerical computations, yet 
they still provide a rigorous theoretical framework for kinematics via the groups 
$"SO"(3)$ and $"SE"(3)$. In a sense, Lie groups create a bridge between the abstract
differential-geometric perspective and the computationally practical matrix-ODE perspective 
that engineers usually use. 

#pagebreak()

#bibliography("bibliography.bib")
