#import "conf.typ" as conf: statement, definition, remark, example, proposition, note, setup, theorem, namedproposition, problem, lemma, corollary, proofcorollary
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#set document(
  title: [Control barrier functions on manifolds and SOS-based methods for 
          synthesizing them]
)

#show: setup
#show math.equation.where(block: false): box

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

  This (paper? Project) introduces the theory of geometric control theory, as well as the
  extension of the control barrier function framework to this setting.

  #lorem(100)

  Norsk versjon.
]

#pagebreak()
#set page(numbering: "1 of 1")

#page(margin: (
  top: 20em,
))[
  = Introduction <sec-introduction>

  The theory of Control Barrier Functions for control systems is a well-known framework
  for ensuring the safety of some (usually nonlinear) system. Its applications are wide
  and far-reaching thanks to the relatively simple nature of the theory, and the inherent
  usefulness of ensuring the safety of a control system. 

  Meanwhile, the sertting of Geometric Control Theory presents a more sophisticated mathematical
  model for a nonlinear control system, where the geometry of the state and input spaces
  is accounted for in a proper, rigorous way. This sees applications in, for instance, robotics
  and aerospace engineering, where the state space is most naturally considered as a manifold
  (or possibly a Lie group).

  @bundles generalizes Control Barrier Functions to the geometric case, and provides basic
  tools for generating such functions. On the other hand, @semialgebraic leverages tools from 
  optimization and real algebraic geometry to strengthen formal properties of these, as well
  as providing algorithms for synthesis of Control Barrier Functions. In this thesis, the aim
  is to cover the preliminary knowledge required to understand both these perspectives, explain
  the theory, and provide comparisons along the way. We also (hopefully) include a simulated 
  example.
]

#set heading(numbering: "1.") 

= Notation <sec-notation>

We denote subset inclusion by $subset$, even if the inclusion may not be strict. If the 
inclusion is in fact strict, we shall be explicit about saying so. We let $k[x_1, ..., x_n]$ 
denote the ring of polynomials over a field $k$ (basically always $k = RR$).

#pagebreak()

#set math.equation(numbering: "(1.1)")

= Preliminaries <sec-prelims>

== Differential geometry

This section is intended for quickly covering the notation, definitions and some of the most
fundamental results  that this thesis depends on. We will mainly follow
@leesmooth and @leeriem, and we do not cover the basics of point set topology. Hence we assume
that the reader is familiar with the definitions of topological spaces, continuous maps, bases
of topological spaces, Hausdorff spaces, etc.

=== Smooth Manifolds

First we define what it means to be a manifold. 

#definition(
  "Manifold",
  [
    A ($r$-times differentiable) _manifold_ is a topological space $X$ that is Hausdorff and 
    second countable, equipped with a $cal(C)^r$ atlas. That is, a collection 
    ${(U_i, phi_i)}_(i in I)$ of open subsets $U subset X$ that cover $X$, and homeomorphisms
    $phi_i : U_i --> RR^n$ for some $n$ (independent of $i$). These so-called charts are 
    required to have $cal(C)^r$ transition maps:
    for $(U_i, phi_i), (U_j, phi_j)$, the composition 
    $
      phi_i^(-1) (U_i inter U_j) attach(-->, t: phi_i^(-1))
      U_i inter U_j attach(-->, t: phi_j) 
      phi_j^(-1) (U_i inter U_j)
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

Examples (Euclidean space, Sphere, Projective space)

#remark([
  @def_manifold has a small technical flaw: While it is certainly possible to have different
  smooth structures (i.e. atlases) on the same underlying topological space, it is 
  usually desirable to identify atlases that are contained in another atlas, and then 
  require the atlas in @def_manifold to be maximal among such atlases. However, in this
  thesis it will not be of any major importance, so we will usually provide an atlas explcitly
  in cases of ambiguity. For details, see chapter 1 of @leesmooth.
])

Using these definitions we can now talk about what a smooth map $f : M --> RR$ should mean:

#definition([Smooth map into $RR$], [
  A continuous map $f: M --> RR$ is called _smooth at a point_ $p in M$ if there is a chart
  $(U, phi.alt)$ such that $p in U$ and the composition 

  $
    phi (U) attach(-->, t: phi^(-1))
    U attach(-->, t: f|_U) 
    f(U)
  $
  is smooth (note that this is a map of subsets of $RR^n$, and that $phi (U)$ is an open subset 
  of $RR^n$), so that it actually makes sense to talk about smoothness. $f$ is said to be 
  _smooth_ if it is smooth at every point $p in M$. 

])

This definition also extends easily to the case where $f : M --> RR^k$. 

#note([
  We denote the set of smooth maps $f : M --> RR$
  by $C^oo (M)$. Note that since sums of smooth functions and constant multiples of smooth
  functions are smooth, the set $C^oo (M)$ forms an $RR$-vector space. In fact, one can
  show that the product of two smooth functions is smooth, meaning that $C^oo (M)$ can also
  be viewed both as a ring or an associative algebra over $RR$.
])

As we can see, smoothness properties on manifolds always come from taking some charts and then 
considering the map one gets on Euclidean space, where smoothness has its familiar definition.

Hence we arrive at the notion of a smooth map of manifolds:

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

#example("Smooth maps in Euclidean space", [
  We show that smooth maps in Euclidean space are just smooth in the usual sense.
])

=== Tangent and cotangent spaces

Having defined smooth maps on manifold indicates that there should be some notion of taking
derivatives on of, say, a smooth function $f : M --> RR$. In Euclidean space this is easy:
we have the familiar directional derivatives. It is important to note that they come both
in the form of a "local" derivative at $p$, i.e. something like $partial / (partial x_i)|_p$
which gives a scalar value, as well as a "global" derivative $partial / (partial x_i)$ that 
produces a new function from the input.

To extend these notions to manifolds, we must first attach a set of tangent vectors to our 
manifold, to say something about which directions we can take derivatives in. 
This will be done using a 
generalized form of directional derivatives, where we use the Leibniz rule as the main 
property we wish to abstract.

To begin with, we define space of tangent vectors at a point.

#definition("Tangent space at a point", [
  If $M$ is a smooth manifold, the _tangent space at a point_ $p in M$ is the vector space
  of derivations of $C^oo (M)$ at $p$. That is, $T_p M$ constists of $RR$-linear maps 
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
  If $v in T_P M$ and $xi in T^*_P M$, then since $xi$ is a linear map $T_P M --> RR$, we may
  evaluate it on $v$. This is usually denoted $chevron v, xi chevron.r = xi(v)$.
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
  Let $U subset RR^n$ and $V subset RR^m$ be open subsets of Euclidean spaces, and let 
  $F : U --> V$ be a smooth map. If we pick some $p in U$, the differential becomes a map
  $d F_p : RR^n --> RR^m$ which acts on ...

  Need to finish this later.. :(
])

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
manifold (With dimension twice that of the original manifold). For details on this, 
see chapter 3 of @leesmooth.

This finally allows us to define the global differential of a map. In fact, it is very simple:
we define the map by the differential $d F_p$ at each of the tangent spaces $T_p M$, and
consider that as a map 
$
  d F : T M --> T N.
$

Finally, it is useful to further discuss some basic properties of maps between manifolds.
In particular, we consider two interesting types of maps: When we want to map some "larger"
manifold into a smaller one, we have a _submersion_, and when we want to place the smaller
manifold inside the larger one, we have an _embedding_. More precisely, we have the following
definitions:

#definition("Submersion", [
  A smooth map $F : M --> N$ is called a _submersion_ if at each point $p in M$, the linear
  map $d F_p : T_p M --> T_F(p) N$ is a surjective map.
])

#definition("Embedding", [
  A smooth map $F : S --> M$ is called an _embedding_ if it is a homeomorphism onto its image
  and at each point $p in M$, the linear map $d F_p : T_p M --> T_F(p) M$ is an injective map.
])

If we want to speak about surjectivity only at specific points, then there is a closely related 
notion:

#definition("Regular point, regular value", [
  Let $F : M --> N$ be a smooth map of manifolds, then a point $p in M$ is called a 
  _regular point_ if $d F_p : T_p M --> T_F(p) N$ is surjective. A point $c in N$ is 
  called a _regular value_ if every point of $F^(-1) (c)$ is a regular point.
])

We notice that a submersion is simply a smooth map where every point is a regular point.

#definition("codimension", [
  If $F : S --> M$ as an embedding of smooth manifolds, then the _codimension_ of $S$ in $M$
  is defined as $"codim"(S, M) = dim(M) - dim(S)$.
])

In other words, the codimension is a relative version of dimension for embedded manifolds.

=== Integral curves and flows

Now that we've set up an appropriate notion of smoothness and derivatives of maps between 
smooth manifolds, we can begin to approach the idea of a differential equation defined
on a manifold.

The basic idea is to figure out how to solve an equation like 
$
  dot(x) = F(x)
$<eqn>
on a general manifold. In the equation above, $F$ is a vector field, which we usually think
of as a smooth function $F : RR^n --> RR^m$. However, for a general manifold we need a slightly
more sophisticated definition.

#definition("Vector field", [
  Let $M$ be a smooth manifold. A _vector field_ on $M$ is a _smooth section_ of the tangent
  bundle $T M$. That is, a vector bundle is a smooth map $X : M --> T M$ that satisfies
  $pi_(T M) compose X = id_(M)$. 
])

To relate the above definition to out familiar understanding of vector fields, we think of
a vector field as smoothly associating a tangent vector at each point in the manifold.
In the case of Euclidean space, the tangent bundle is trivial, which means that a 
vector field only contains the data of a smooth map $F : U --> RR^n$, however for 
a general manifold this cannot be assumed.

A vector field can be multiplied by a smooth function $f in C^oo (M)$ by the formula 
$f dot X (p) = f(p) X(p)$, where $X(p)$ is a derivation $D : C^oo (M) --> RR$, so the 
multiplication makes sense (the collection of derivations is an $RR$-vector space). If we
denote the set of vector fields on a manifold $M$ by $frak(X)(M)$, this means that we get
a so-called module over the ring $C^oo (M)$.

In order to solve @eqn on a manifold we need to somewhat adjust our idea of what a solution is.
We think of (local) solutions by their trajectories, which is a concept that immediately extends
to manifolds. Later on we also consider flows, which are a sort of global solution to the 
equation. 

Hence we consider the following question: Given a vector field $X$ and a point $p in M$, 
can we find a curve that starts at $p$ and has tangent vectors matching $X$? This leads
to the following definition:

#definition("Integral curve", [
  Let $X$ be a vector field on a smooth manifold $M$. An _integral curve_ is a smooth curve
  $gamma : I --> M$ (where $I$ denotes some interval in $RR$), such that the derivative
  $gamma ' (t) := d gamma_t (d / (d t)) in T_(gamma (t)) M$ is equal to $X$ at every point,
  that is 
  $
    gamma ' (t) = X(gamma(t)) quad forall space t in J
  $
])

#example("Integral curves of circle vector field", [
  From @leesmooth.
])

The existence theorem for ODEs gives us uniqueness and existence of integral curves for any  
smooth vector
field (see @leesmooth, chapter 9). However, these are only guaranteed to exist locally,
i.e. on some small interval $(-epsilon, epsilon)$. For a good notion of "global" solutions,
we need to introduce the concept of _flows_.

This requires some motivation: Assume the setting above, and suppose that for all $p in M$
the unique integral curve $gamma^p$ starting at $p$ is defined for all of $RR$. Then, for each
$t in RR$, we can define a map $gamma_t : M --> M$ by sending $p in M$ to the point 
$gamma^p (t)$. In other words, we take the point $p$ and "slide it along the integral curves
of $X$". In fact, this gives a _group action_(needs reference) on $M$. This motivates the
following definition.

#definition("Global flow", [
  A _global flow_ is a continuous left $RR$-action on $M$, that is, a continuous map
  $theta : RR times M --> M$ such that for all $s, t in RR$ and $p in M$, the following holds:
  $
    theta(t, theta(s, p)) = theta(t + s, p) \
    theta(0, p) = p
  $
])

The flow is called _smooth_ if the map $theta_t : M --> M$ sending $p$ to $theta(t, p)$ is a 
smooth map. It is not too hard to show that any flow $theta$ gives a vector field $V$ that
generates the flow as described above. More precisely,

#proposition([
  Let $theta : RR times M --> M$ be a smooth global flow. Define a vector field $V$ by
  $V(p) = theta^p '(0)$ (the tangent vector to $theta^p$ at $t = 0$). Then this assignment 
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
  whose infinitesimal generator is $V$. It has a few important properties (which we will
  include if needed).
], [
  See @leesmooth, Proposition 9.12.
])

The flow obtained in the above theorem is usually called the _flow generated by $V$_. It will
be thought of as the "solution" to the differential equation $dot(x) = F(X)$.

There is an important theorem on positive invariance of closed subsets of a manifold, which is
often referred to as Nagumo's theorem. To state it for our setting, we first need to set up
a definition:

#definition("Exterior normal vector", [
  Let $F subset M$ be a closed subset of a smooth manifold, and let $p in F$. A vector 
  $xi in T_p^* M$ is an _exterior normal vector_ to $C$ at $p$ if there exists 
  $f in C^oo (M)$ with 
  $
    d f_p = xi
  $
  and $f(q) <= f(p)$ for all $q$ in a neighbourhood of $p$ contained in $F$. We denote
  the set of these vectors by $N_F (p) subset T_p^* M$, and call it the _normal cone_.
])

[Would be good to provide some simple motivation]

Now we can state the theorem as follows:

#theorem("Nagumo-Bony-Brezis", [
  Let $F subset M$ be a closed subset of a smooth manifold and let $X$ be a vector field on $M$.
  Then $F$ is forward invariant iff. $chevron xi, X(m) chevron.r >= 0$  for all $m in F$ and
  $xi in N_F (m)$.
], [
  Might not be particularly relevant...
])

The theorem should be thought of as stating that as long as the dynamics ($X$) point into 
$F$ at every point in $F$ ($chevron xi, X(m) chevron.r <= 0$), then the set is forward
invariant. It has a useful corollary in Euclidean space, which we will use later.

#corollary([
  Let $X$ be a smooth vector field on $RR^n$, and let $g : RR^n --> RR$ be a smooth map.
  If zero is a regular value for $g$, then write $M = g^(-1) (RR_(>=0))$. We have that $M$ 
  is forward invariant for $X$ 
  if $chevron X(p), nabla g(p) chevron.r <= 0$ for every $p in M$.
], label: <cor-nagumo>)

Note that here the inner product notation is literally just the inner product in Euclidean 
space.

=== Fibered manifolds and bundles

Bundles are objects that can be thought of as one manifold sitting "on top of" another. 
They are important because there is a natural bundle associated to each manifold: the 
(co-)tangent bundle.

There are a few similar notions of bundles, which vary in their degree of "structuredness".
We will begin with _fibered manifolds_, which are a fairly rough notion of a bundle.

Note that the authors of @bundles simply refer to this as a 'bundle'.

#definition("Fibered manifold", [
  A _fibered manifold_ is a surjective submersion $pi: E --> B$ of manifolds. The manifold
  $E$ is called the _total space_, and $B$ is called the _base space_. For a point $b in B$,
  the submanifold $pi^(-1) (b) subset E$, also denoted $E|_b$ is called the _fiber at $b$_.
])

Let us be precise here: The data of a fibered manifold consists of the two manifolds $E$ and
$B$, as well as the surjective submersion $pi$.

There is also a more "structured" notion, where the fibers $E|_b$ have the structure of a 
vector space for each $b in B$. This is known as a _vector bundle_. More precisely,

#definition("Vector bundle", [
  A (real, smooth) _vector bundle_ is a smooth, surjection $pi : E --> B$ of manifolds, with the 
  following properties:

  #set enum(numbering: "i)")
  + For each $p in B$, we have the structure of a real, k-dimensional vector space on the fiber 
    $E|_p$ ($k$ is called the _rank_ at $p$);
  + For each $p in B$, there exists a neighborhood $U$ of $p$ and a homeomorphism 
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

The tangent and cotangent bundles are examples of vector bundles.

We will generally be assuming the vector bundles to be smooth without stating so.

Finally, it is always interesting to discuss the sections of a bundle:

#definition("Section", [
  A _section_ of a vector bundle $pi : E --> B$ is a smooth map $s : B --> E$ such that 
  $pi compose s = id_B$. The same definition also applies to a fibered manifold.
])

Notice that a section of the tangent bundle is precisely a vector field. Later we will obtain
controllers for our systems by taking sections of the so-called "input bundle".

We usually denote the set of (smooth) sections of a vector bundle by $Gamma(E)$. 
As with the vector fields, sections can be multiplied by arbitrary smooth functions as follows:
if $f in C^oo (B), s in Gamma(E)$, the product is $(f dot s) (p) = f(p) dot s(p)$, since 
the fiber $E_p$ (where $s(p)$ lands) is an $RR$-vector space.

(Might also introduce basic operations on vector bundles).

=== Riemannian geometry and connections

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
  $M$ is a positive definite symnmetric bilinear form $g : T_p M times T_p M --> RR$ for each
  $p in M$, that varies smoothly in $p$. A smooth manifold together 
  with a Riemannian metric $g$, denoted $(M, g)$ or just $M$ is called a _Riemannian manifold_.
])

The riemannian metric can also be globally defined as a smooth map $g : T M plus.o T M --> RR$ 
that restricts to a positive definite symmetric bilinear form on each fiber. The condition
of being a positive definite symmetric bilinear form is just another way of saying it is an 
inner product.

What follows next is a very important theorem. It states that (fortunately) any smooth manifold
admits a Riemannian metric.

#theorem("Existence of a Riemannian metric", [
  Let $M$ be any smooth manifold. Then there exists a Riemannian metric $g$ on $M$.
], [
  Proposition 2.4 in @leeriem. Unfortunately the proof is given as an exercise...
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
    nabla : frak(X) times Gamma(E) --> Gamma(E),
  $
  usually written $(X, Y) |-> nabla_X Y$, satisfying the following properties:
  #set enum(numbering: "i)")
  + $nabla_X Y$ is a $C^oo (M)$-linear map in $X$, in other words, for $f_1, f_2 in C^oo (M)$ and
    $X_1, X_2 in frak(X)(M)$, we have
    $
      nabla_(f X_1 + g X_2) Y = f_1 nabla_X_1 Y + f_2 nabla_X_2 Y.
    $
  + $nabla_X Y$ is linear over $RR$ in $Y$: for $a_1, a_2 in RR$ and $Y_1, Y_2 in Gamma(E)$, 
    we have
    $
      nabla_X (a_1 Y_1 + a_2 Y_2) = a_1 nabla_X Y_1 + a_2 nabla_X Y_2.
    $
  + $nabla$ satisfies the following product rule for $f in C^oo (M), Y in Gamma(E)$:
    $
      nabla_x (f E) = f nabla_X (Y) + (X f) Y.
    $
])

The symbol $nabla$ is also called the _covariant derivative of $Y$ in the direction of $X$_.
Some authors also refer to this as a _Koszul connection_.

In the special case where $pi$ is just $pi : T M --> M$, we obtain what is known as an 
_affine connection_. These connections will be our main interest, as they allow us to take the
derivative of a vector field along another vector field.

#example("The Euclidean connection", [
  As usual, the case of $RR$^n provides both an illustrating example as well as a template for
  constructing connections in more general cases.

  Suppose we have two vector fields $X, Y$, viewed as functions $RR^n --> RR^n$. We can 
  imagine creating a new vector field by, for every point in $RR^n$, taking the directional
  derivatives of $Y$'s components in the direction provided by $X$ at that point. Concretely, 
  this means that for $p in RR^n$, you take

  $
    overline(nabla)_X Y (p) = lr(d / (d t) |)_(t=0) Y (p + t X (p)) = 
      sum_i X_i (p) lr((partial Y) / (partial x_i)|)_p.
  $
  
  Thinking of vector fields as derivations, we obtain the slightly more abstract version
  of this. Given a vector field $Y in frak(X)(RR^n)$,
  and a vector $v in T_p RR^n = RR^n$, we define the _Euclidean derivative of $Y$ in the
  direction of $V$_ by the formula

  $
    overline(nabla)_v Y = v(Y^1) lr(partial / (partial x_1)|)_p + ... + 
      v(Y^n) lr(partial / (partial x_n)|)_p,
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

A fundamental and very important theorem is that all Riemannian manifolds admit an affine 
connection.

#theorem("Fundamental theorem of differential geometry", [
  If $M$ is a smooth manifold, then the tangent bundle $T M --> M$ admits a connection $nabla$.
], [
  @leeriem, proposition 4.12.
])

== Semialgebraic optimization theory

For our optimization theory perspective, we need to introduce some notions from real algebraic
geometry.

#definition("semialgebraic set", [
  A _simple semialgebraic set_ is a subset $C subset RR^n$ of the form
  $
    C = {x in RR^n | f_1 (x) >= 0, ..., f_n (x) >= 0},
  $
  where $f_i in RR[x_1, ..., x_n]$ are polynomials.

  A _semialgebraic set_ is defined to be a finite union of simple semialgebraic sets.
])

It is fairly easy to see that we can equivalently define semialgebraic sets to be of the form
$
  C = inter.big_(i = 1)^s inter.big_(j = 1)^r_i {x in RR^n | b_(i j) (x) *_(i j) 0},
$
where $*_(i j)$ means either $=$ or $<$.

EXAMPLE ANNULUS

We often care about sum of squares polynomials for some reason. Here they are:

#definition("Sum of squares", [
  A polynomial $f in RR[x_1, ..., x_n]$ is called a _sum of squares_ if it can be written as
  $
    f = sum_(i = 0)^N g_i^2.
  $
  We usually write this as $f in "SOS"$.
])

#problem("SOS feasibility problem", [
  Suppose we have polynomials for all $i = 1, ... N, j = 1, ... M$ polynomials 
  $eta_(i j) in RR[x_1, ..., x_n]$, and $phi_i in RR[x_1, ..., x_n]$. The 
  _SOS feasibility problem_ consists of finding polynomials $alpha_j$ such that

  $
    (sum_(j = 1)^M alpha_j eta_(i j) + phi_i) in "SOS"
  $

  for all $i$.
], label: <SOS-feasibility>)

#definition("Power monoid", [
  If $H subset RR[x_1, ..., x_n]$ is some set of polynomials, we define the _power monoid_ 
  generated by $H$ to be
  $
    M[H] = {product_(i = 1)^s h_i^r_i | h_i in H},
  $
  where the $r_i$ are positive integers.
])

#definition("Cone", [
  The _cone_ $Gamma[q_1, ..., q_k]$ associated with polynomials $q_1, ..., q_k$ is equal to 
  the set of polynomials $f$ with 

  $
    f = p_0 + sum_(i = 1)^N p_i beta_i,
  $

  where $p_0, ..., p_N in "SOS"$, and $beta_1, ..., beta_N in M[q_1, ..., q_k]$ are products of 
  powers of the $q_i$'s.
])

#definition("Ideal generated by polynomials", [
  The _ideal generated by the polynomials_ $f_1, ..., f_N in RR[x_1, ..., x_n]$ is denoted
  $I[f_1, ..., f_n]$ and is defined by 

  $
    I[f_1, ..., f_n] := { sum_(i = 1)^N g_i f_i | g_i in RR[x_1, ..., x_n] }.
  $
])

Readers familiar with basic abstract algebra will recognize this as nothing but a special case 
of the ideal of a ring generated by a family of elements.

Now an important theorem that lies at the heart of (semi)-algebraic geometry, the
_Positivstellensatz_. This theorem gives equivalent conditions for the existence of solutions
to a set of polynomials equalities and inequalities.

#theorem("Positivstellensatz", [
  Consider collections of polynomials $f_1, ..., f_r$, $g_1, ..., g_m$, $h_1, ..., h_k$. Then
  the set 

  $
    {x in RR^n | forall j, k, l, space f_j (x) >= 0, g_k(x) = 0, h_l (x) != 0}
  $

  is empty iff. there are polynomials $f in Gamma[f_1, ..., f_r]$, $g in I[g_1, ..., g_m]$, 
  $h in M[h_1, .., h_s]$, satisfying

  $
    f + g + h^2 = 0.
  $
], [
  As of right now we refer to @real_alg_geo...
])

Since we want $f in Gamma[f_1, ..., f_r]$, $g in I[g_1, ..., g_m]$, $h in M[h_1, .., h_s]$,
we may rewrite these polynomials. First write $f = p_0 + sum_(i = 1)^N p_i beta_i$ with 
$p_i in "SOS"$, and $beta_i in M[f_1, ..., f_r]$. Noting that an SOS polynomial times 
a square is still an SOS polynomial, we may absorb any powers of $f_j$ in the $b_i$ that are
$>= 2$,
hence justifying the statement $f = sum_(S subset {1, ..., r}) alpha_S product_(i in S) f_i$
with $alpha_S in "SOS"$. Write $g = sum_(i = 1)^m eta_i g_i$, and 
$h = product_(l = 1)^k h_k^(a_k)$. Splitting off the $alpha_(emptyset)$ term and rearranging,
we then get the following expression. We have also replaced the $eta_i$ by $-eta_i$.

#problem("PSatz-SOS", [
  Solutions to the above equation are found by solving the following optimization problem in the 
  variables $alpha_S$ and $eta_i$:

  $
    (sum_(i = 1)^m eta_i g_i - sum_(S subset {1, ..., r}) alpha_S product_(i in S) f_i - 
    product_(l = 1)^k h_k^(2 a_k)) in "SOS"
  $
], label: <Psatz-SOS>)

Note that this is an instance of @SOS-feasibility, the SOS feasibility problem.

Finally we also state Farkas' lemma. Note the vector notation $x >= 0$; it means that the 
components of the vector are all $>= 0$.

#lemma([
  Let $A in RR^(m times n)$ and $b in RR^m$. Then exactly one of the following is true:
  #set enum(numbering: "i).") 
  + There exists $x in RR^n$ with $A x <= b$.
  + There exists $y in RR^m$ with $A^T y = 0$, $b^T y < 0$, and $y >= 0$.
  #set enum(numbering: "1).") 
], [])

== Control Barrier Functions in the classical setting

Control barrier functions are a concept from control theory created to ensure the safety of 
a (linear or nonlinear) control system. We will introduce the basic notions before we 
generalize them.

For this section we will consider a system 

$
  dot(x) = Phi(x, u),
$<eq_nonlin_system>

where $Phi : RR^n times RR^m --> RR^n$ is locally Lipschitz. Suppose we have some 
(usually stabilizing) controller $k : RR^n --> RR^m$. Then the state feedback $u = k(x)$ 
makes the system stable. Suppose $S subset RR^n$ is a subset of states that we declare
to be the _safe set_. In order to ensure that our controller $k$ is actually safe, we need 
to guarantee that any solution trajectories never leave $S$. Hence, consider a function 
$h : RR^n --> RR$ and the set 
$
  C = {x in RR^n | h(x) >= 0}.
$
We would like $C$ to be a subset of $S$, and to be able to find a controller $k$ that 
renders $C$ forward invariant. In that case, $C$ is a certified safe operating region. A
sufficient condition to ensure that this happens, is that $h$ is a _control barrier function_.

#definition("Control barrier function", [
  A continuously differentiable function $h: RR^n --> RR$ is a _control barrier function_ (CBF)
  for the system @eq_nonlin_system if there is a function 
  #footnote[$Kappa^oo$ is the set of continuous functions $alpha : RR --> RR$ that are strictly
  increasing and satisfy $alpha(0) = 0$, and 
  $lim_(r -> plus.minus oo) alpha(r) = plus.minus oo$.] $alpha in Kappa^oo$ such that for all
  $x in C$ (as defined above),

  $
    sup_(u in RR^m) (partial h) / (partial x) Phi(x, u) > -alpha(h(x)).
  $
])

As we suggested above, $h$ being a control barrier function means that we can find a controller
$k$ that will render $C$ forward invariant.

#proposition([
  Let $h : RR^n --> RR$ be a CBF. Then the set 
  $
    C = {x in RR^n | h(x) >= 0}
  $
  is positive invariant under some input $u = k(x)$.
], [
  ??
])

The question then becomes: How does one find the safe input $u = k(x)$ given a control barrier
function $h$? For a completely general system, no method is known. However, if the system is
control-affine, i.e. of the form $Phi(x, u) = f(x) + G(x)u$, with $f : RR^n --> RR^n$ and
$G : RR^n --> RR^(n times m)$, then the input can be found by solving a quadratic program.

#namedproposition("CBF-QP", [
  Let $k_d$ be some stabilizing controller, $h$ a CBF. Then the controller 

  $
    k_(Q P) = arg min_(u in RR^n) norm(u - k_d (x))^2, \
    "s.t." (partial h) / (partial x) f(x) + (partial h) / (partial x) G(x) u >= -alpha(h(x))
  $

  renders $C$ forward invariant.
], [
  I have no idea how to prove it...
], label: <prop-CBF-QP>)

#pagebreak()

= Theory <sec-theory>

Some introduction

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
    diagram(cell-size: 15mm, $
      U edge(Phi, ->) edge("d", pi, ->) & T M edge("dl", pi_(T M), ->, label-side: #left) \
      M 
    $)
  )
])

Given a nonlinear control system as above we write the _equations of motion_ as 

$
  dot(p) = Phi(u_p),
$<eqn-eqns-of-motion>

Where $u_p$ belongs to the fiber $U_p$ over $p in M$. The fiber $U_p$ represents the 
space of possible inputs at a given point $p$ in the state space. In many cases this will
just be a vector space, and the bundle $pi : U --> M$ a vector bundle. However, note that
a priori this bundle is nontrivial. Hence we cannot necessarily separate the input and the 
state.

To make this model more concrete, we consider a few examples.

#example("Car", [
  Take example 1.29 from @control_geometric_viewpoint.
])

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

Next we define the notion of control barrier functions on nonlinear goemetric control systems.

We consider a set $cal(C)$ defined by some smooth function $h in C^oo (M)$,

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
    It is in one of the references of @bundles.
  ]
)

Next we define what it means for such a set to actually be a safe set. As in the Euclidean case,
this is written in terms of forward invariance with respect to the dynamics.

#definition("Forward invariance", [
  Let $X$ be a vector field of $M$, i.e. a section of the tangent bundle. A set 
  $cal(C) subset M$ is _forward invariant_ for $X$ if the flow $phi_t (p_0)$ from any 
  $p_0 in cal(C)$ remains in the set $cal(C)$ for all times $t$ in the maximal existence 
  interval $I_(>= 0) (p_0)$.
])

First we state some sufficient conditions for a set $cal(C)$ defined as above to be forward 
invariant. It is essentially (I think?) an analog to the famous Nagumo's theorem in 
Euclidean space.

#proposition([
  Let $X$ be a locally Lipschitz (oops! Haven't defined what this means yet!) vector field on
  a manifold $M$, and let $cal(C) = { p in M | h(p) >= 0}$ as above. Then $cal(C)$ is forward
  invariant if either:
  #set enum(numbering: "i)")
  + Zero is a regular value of $h$, and 
   $chevron d h_p, X_p chevron.r = d h_p (X_p) >= 0$ for all 
   $p in partial cal(C)$; 
  + There is a locally Lipschitz $alpha in Kappa_oo$ and an open set $cal(D) supset cal(C)$
    for which $d h_p (X_p) >= - alpha(h(p))$ for all $p in cal(D)$.
], [

  i): To start, apply @cor-nagumo to the closed subset $F = h^(-1) (RR_(>= 0))$, so that $F$
  is forward-invariant iff. $chevron xi, X_p chevron.r >= 0$ for all $xi$ in the normal cone.
  The normal cone of $F$ is just $d h_p$ (why??????), so we see that if $V$ is an open 
  subset of $RR^n$ and
  $d h_p (X_p) >= 0$
  in $V$, then we can find $epsilon > 0$ for which
  $phi_t (x) in M inter V$ for all $t in [0, epsilon)$. One way to see this is as follows:
  Let $delta > 0$ satisfy $B_delta (x_0) subset V$, then since 
  $lim_(t -> oo) norm(phi_t (x_0) - x_0) = 0$ (it must, but continuity), we may find some 
  small $epsilon > 0$ with $norm(phi_t (x_0) - x_0) < epsilon$. Since $B_delta (x_0) subset V$,
  we get the desired $epsilon$.

  Now we use this to prove the result. Since any integral curve of $X$ starting in and leaving
  $cal(C)$ must cross $partial cal(C)$, it is sufficient to prove that for any 
  $p_0 in partial cal(C)$, there is an $epsilon > 0$ for which $phi_t (p_0) in cal(C)$ for all
  $t in [0, epsilon)$. Fix any $p_0 in partial cal(C)$; then $h(p_0) = 0$. Since zero is a
  regular value of $h$, there is a chart $(V, phi = (x^i))$ of $M$ for which $phi(p_0) = 0$
  and $cal(C) inter V = {(x^1, ..., x^n) in V | x^n >= 0}$, in other words a chart
  where the last coordinate $x^n$ shares the same sign (locally) as $h$.

  To see that this is the case requires a small amount of work. First, we can always pick 
  a chart $(U, phi)$ with $phi(p_0) = 0$. Fix such a chart, and write 
  $hat(h) := h compose phi^(-1)$ for the composition $RR^n --> RR$. 
  Let us note that $d hat(h)_0 != 0$, since $h$ is a submersion, so $d h_p != 0$ and $phi$ is a 
  diffeomorphism, so it certainly has $d phi != 0$. Thus some partial is nonzero, say
  $(partial hat(h)) / (partial y^n) |_0 != 0$. Now define 
  $
    Psi(y^1, ..., y^n) = (y^1, ..., y^(n - 1), hat(h) (y)).
  $
  The Jacobian at $0$ must be a triangular matrix of the form 
  $
    J_Psi = mat(
      1, 0, ..., (partial hat(h)) / (partial y_1)|_0, ;
      0, 1, ..., (partial hat(h)) / (partial y_2)|_0, ;
      dots.v, dots.v, dots.down, dots.v ;
      0, 0, ..., (partial hat(h)) / (partial y_n)|_0;
    ).
  $
  This matrix is triangular, with the last diagonal entry being nonzero. Hence it is 
  invertible, and by the inverse function theorem from calculus, $Psi$ is a diffeomorphism
  from a neighbourhood $V in.rev p_0$ of $0$ onto a neighbourhood of $0$. Hence, set 
  $psi = Psi compose phi$ on $V$. This is a new chart for $M$, and by construction
  $x^n = hat(h) compose (Psi^n) = h compose (phi^(-1))^n compose phi^n = h$. Hence on $V$,
  $cal(C) inter V = {h >= 0} = {x^n >= 0}$.

  Hence, let $overline(h) = h compose psi^(-1)$ and 
  $overline(X) = d psi_p (X_(psi^(-1)(p)))$ be 
  local representations of $h$ and $X$ (the local representation of $X$ is nothing but the
  pushforward of the vector field). We compute 

  $
    d h_p (X_p) &= d(overline(h) compose psi)_p (X_p) \
      &= d overline(h)_(psi(p)) (d psi_p (X_p)) \
      &= d overline(h)_x (overline(X)_x) \
      &= sum_(i = 1)^n (partial overline(h)) / (partial x^i) overline(X)^i (x) \
      &= overline(X)^n (x).
  $

  Hence the condition $d h_p (X_p) >= 0$ for all $p in partial cal(C)$ implies that 
  $
    overline(X)^n (x) >= 0
  $
  which somehow means that we get the desired result from the corollary 
  (needs some sharpening...)

  $p in psi(partial cal(C)) inter psi(V)$. We conclude that there exists $epsilon > 0$
  for which $phi_t (p_0) in cal(C)$ for all $t in [0, epsilon)$ by Nagumo. This in turn
  implies that $cal(C)$ is forward invariant for $X$.
], label: <thm-forward-invariance>)

Now let $Sigma$ be a nonlinear control system. For any controller $kappa$, the closed-loop
system $Phi compose kappa$ is a vector field on $M$. Thus, id we can design a controller 
which satisfies either of the conditions of @thm-forward-invariance, then $cal(C)$ will be
an invariant set for the closed-loop system. This is the motivation for the following, 
geometric definition of a CBF.

#definition("Control Barrier Function", [
  A function $f in C^oo (M)$ defining a safe set $cal(C) = f^(-1) (RR_(>= 0))$ is a 
  _control barrier function_ (CBF) for a nonlinear system $Sigma$ with input bundle 
  $pi : U --> M$ and dynamics $Phi : U --> T M$ if there is a locally
  Lipschitz $alpha in Kappa_oo$ for which 

  $
    sup_(u_p in U_p) d h_p Phi (u_p) > -alpha(h(p)) quad forall p in cal(C).
  $

  If the inequality holds on an open set $cal(D) supset cal(C)$, we say that $h$ is a 
  CBF for $cal(D)$. 
], label: <def-CBF>)

It is not immediately obvious why this should give a controller satisfying the conditions of
@thm-forward-invariance, but it is in fact the case:

#proposition([
  Given a CBF $h$ as in @def-CBF, there exists for all $p in cal(D)$ an input $u_p$ satisfying
  either condition (i) or (ii) of @thm-forward-invariance.
], [
  Guess we need to think...
])

== Control-affine systems and safety filters

As in the Euclidean case, general nonlinear systems are usually far too unweildy to work with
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
  is nothing but a vector field on $M$. Also, the equations of motions are naturally written
  as 

  $
    dot(x) = Phi(x) = x,
  $
  according to @eqn-eqns-of-motion.
])

For a general affine nonlinear system, the affine structure of $Phi$ implies that there is
a unique $f in frak(X)(M)$ and a vector bundle map $G : U --> T M$ such that 
$
  Phi_p (u_p) = f_p + G_p (u_p).
$
Hence we obtain a valid generalization of the control-affine system as we saw it in Euclidean 
space.

Now let us consider the procedure of creating a safe input from a possible unsafe one, given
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
  is a CBF for $Sigma$ on $cal(D) supset cal(C)$, and $alpha in Kappa_oo$, then for each
  $p in cal(D)$, the unique solution to the CBF-QP @problem-CBF-QP is given by:

  OOps: Need to define Riemannian gradient!!
  Also need to define adjoint!!!
  $
    kappa_("QP")(p) = kappa(p) + lambda_"QP" (a(p), b(p)) G_p^* nabla h_p,
  $
  where $G_p^*$ is the adjoint of $G_p$, $nabla h$ is the Riemannian gradient of $h$, 
  and $lambda_"QP", a, b$ are defined by:

  $
    lambda_"QP" (a, b) = cases(0 & b = 0, max(0, -a/b) quad & b != 0)
  $

  for $(a, b) in RR^2$, and

  $
    a(p) &= alpha(h(p)) + 
      chevron nabla h_p, f_p chevron.r + chevron nabla h_p, G_p kappa(p) chevron.r \
    b(p) &= norm(G_p^* nabla h_p)^2
  $
], [
  We start by noting that the constraint in @problem-CBF-QP can be written in terms of the 
  Riemannian gradient as 
  $
    chevron nabla h_p, f_p chevron.r_M + chevron nabla h_p, G_p u_p chevron.r_M 
    >= -alpha(h(p)).
  $<eqn-constraint-riem-gradient>
  With this formulation in mind, we split into three cases:

  (i): $b(p) = 0$. Here $G_p^* nabla h_p = 0$, and the CBF condition 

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
    chevron nabla h_p, f_p chevron.r_M + chevron nabla h_p, G_p u_p chevron.r_M 
    >= -alpha(h(p)).
  $

  By adding and subtracting $nabla h_p, G_p kappa(p)$, we can rewrite this as
  $
    chevron nabla h_p, G_p (u_p - kappa(p)) chevron.r_M >= -a(p) \
    <==> chevron nabla G_p^* nabla h_p, u_p - kappa(p) chevron.r_U >= -a(p).
  $
  Since $-a(p) > 0$, we can square both sides to get 
  $
    chevron nabla G_p^* nabla h_p, u_p - kappa(p) chevron.r_U^2 >= a(p)^2.
  $
  By the Cauchy-Schwarz-Bunyakovski inequality, we have 
  $
    a(p)^2 <= chevron nabla G_p^* nabla h_p, u_p - kappa(p) chevron.r_U^2 
    <= norm(G_p^* nabla h_p)_U^2 norm(u_p - kappa(p))_U^2,
  $
  so dividing through by $norm(G_p^* nabla h_p)_U^2$ gives the bound
  $
    norm(u_p - kappa(p))_U^2 >= a(p)^2 / norm(G_p^* nabla h_p)_U^2,
  $
  which we can see is a lower bound on the objective function. This lower bound is 
  clearly constant in $u_p$, and valid over the whole feasible set at $p$. If we substitute
  the proposed solution (which in this case becomes) 
  $hat(u)_p = kappa(p) - a(p)/b(p)G_p^* nabla h_p$, we see that $hat(u)_p$ is both feasible
  and attains the lower bound, so it must be an optimal solution. Indeed, we can verify this 
  explicitly. Note that in this case, $b(p) = norm(G_p^* nabla h_p)_U^2$. 
  The solution is feasible, since
  $
    &chevron G_p^* nabla h_p, hat(u)_p - kappa(p) chevron.r_U \
    = &chevron G_p^* nabla h_p, -a(p)/b(p)G_p^* nabla h_p chevron.r_U \
    = &-a(p)/b(p)norm(G_p^* nabla h_p)_U^2 \
    = &-a(p). 
  $
  Moreover, this solution achieves the lower bound:
  $
    &norm(hat(u)_p - kappa(p))_U^2 \
    = &norm(-a(p)/b(p) G_p^* nabla h_p)_U^2 \
    = &a(p)^2 norm(G_p^* nabla h_p)_U^2 / b(p)^2 \
    = &a(p)^2 1 / norm(G_p^* nabla h_p)_U^2.
  $
  Finally, uniqueness of the solution follows from the strict convexity of the cost function
  and the convexity of the constraint. 
])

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
  Locally Lipschitz. On the set ${ b > 0 }$, we write $lambda(a, b) = max(0, g)$ with
  $g(a, b) = -a / b$. Then we can compute that 
  $
    nabla g = (- 1 / b, a / b^2).
  $
  Now define an open set $K_(epsilon, M) = {b > epsilon, abs(a) < m}$. This is convex, and the
  collection of all these covers ${ b > 0 }$. Moreover, on $K_(epsilon, M)$ we can 
  bound the gradient of $g$ by
  $
    norm(nabla g) = sqrt(1 / b^2 + a^2 / b^4) < sqrt(epsilon^(-2) + M^2 epsilon^(-4)) = L.
  $ 
  Now since $K_(epsilon, M)$ is convex, we may apply the mean value theorem to obtain
  $
    abs(g(x) - g(y)) <= abs(nabla g((1 - c) x + c y)) norm(x - y) <= L norm(x - y),
  $
  for some $c in RR$. This shows that $g$ is locally Lipschitz, and since $max$ is known
  to be locally Lipschitz, we conclude that $lambda_"QP"$ is locally Lipschitz on the 
  desired subset of $RR^2$.
  Now note that since $h$ is a CBF on $cal(D)$, $b(p) = 0$ implies $G_p = 0$, which
  then implies by the CBF
  inequality in @def-CBF, $chevron nabla h_p, f_p chevron.r > - alpha(h(p))$, so
  $a(p) > 0$. On the other hand, if $a(p) <= 0$, we get $b(p) > 0$. Indeed, if $b(p) = 0$,
  then
  $
    alpha(h(p)) + chevron nabla h_p, f_p chevron.r_M <= 0,
  $
  but also
  $
    chevron nabla h_p, f_p chevron.r_M > -alpha(h(p)),
  $
  which is clearly a contradiction. Hence $b(p) > 0$. This shows that $(a(p), b(p)) in P$ for
  all $p in cal(D)$. Now $a$ and $b$ are locally Lipschitz since they only consist of 
  standard operations, the composition $lambda_"QP"(a(p), b(p))$ is also locally Lipschitz.
  Moreover, combining these into $kappa_"QP"$ also involves nothing but standard vector
  bundle operations, hence this is locally Lipschitz. This means that $Phi compose kappa_"QP"$
  is a locally Lipschitz vector field on $cal(D)$. The constrain in the CBF-QP ensures that
  the conditions of (ii) in @thm-forward-invariance are met, and hence $cal(C)$ is forward
  invariant.
], label: <cor-nonsmooth-solution>)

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

Although it is non-obvious, this function is in fact analytic on the set 
$cal(P) = {(a, b) in RR^2 | a > 0 or b > 0}$ (reference!). In particular, it is smooth
on this subset.

The next corollary says that the Half-Sontag function can guarantee safety as in 
@cor-nonsmooth-solution, but with the addition of also preserving the smoothness of some
desired controller $kappa$.

#proofcorollary([
  Let $Sigma$ be a control-affine system and $h$ a CBF for $Sigma$ on an open neighbourhood
  $cal(D) supset cal(C)$ with a smooth $alpha in cal(K)_oo$. For any smooth 
  $kappa in Gamma(U)$, the map $kappa_"HS" : cal(D) --> U$, given by 
  $
    kappa_"HS" (p) = kappa(p) + lambda_"HS" (a(p), b(p)) G_p^* nabla h_p,
  $
  is smooth and satisfies $d h_p Phi(kappa_"HS" (p)) >= -alpha(h(p))$ for all $p in cal(D)$.
  Further, there is a globally-defined smooth controller $tilde(kappa)_"HS" in Gamma(U)$ for
  which $tilde(kappa)_"HS" (p) = kappa_"HS" (p)$ on a neighbourhood of $cal(C)$ contained in
  $cal(D)$.
], [
  This proof is found in the references of @bundles.
])

== CBFs for Geometric Mechanical Systems

In this section, we aim to develop a method for synthesizing control barrier functions based
only on the configuration constraints. This will be done in the setting of Simple Mechanical
Control Systems (SMCSs) (which, in spite of the name, are not simple at all...).

We will start by introducing the framework of SMCSs. This framework generalizes the familiar
Euler-Lagrange equations in $RR^n$ to the Riemannian setting.

#definition("Simple Mechanical Control System", [
  A _simple mechanical control system_ (SMCS) is a tuple $Sigma = (Q, g, V, cal(F))$ 
  consisting of the following data: An $n$-dimensional manifold $Q$ (called the 
  _configuration manifold_), a Riemannian metric $g$ (the _kinetic energy metric_), 
  a function $V in C^oo(Q)$ (the _potential function_), and a rank $m$ codistribution
  $cal(F)$ (the _input codistribution_).
])

This definition is a special case of the nonlinear system from @def-nonlinear-control-system,
where the bundle $pi : U --> M$ is just $T Q --> Q$. (Actually, this needs some closer
inspection. How are these connected?)

#definition("Control Force", [
  A _control force_ for an SMCS $Sigma$ is a map $F : T Q --> cal(F)$ for which 
  $pi_(T^*Q) compose F = pi_(T Q)$.
])

[Levi-Civita connection...]

#definition("(Un)actuated distribution", [
  Let $Sigma$ be an SMCS. The _unactuated distribution_ $U Q$ of $Sigma$ is the coannihilator
  of the input distribution. Explicitly, 
  $
    U_q Q = {v_q in T_q Q | chevron F_q ; v_q chevron.r = 0 quad forall F_q in cal(F)_q}.
  $
  The _actuated distribution_ $A Q$ is its $g$-orthogonal complement, so 
  $A_q Q = U_q Q^perp$.
])

By construction, at each configuration $q in Q$, the tangent space $T_q Q$ splits as the direct


= Results <sec-results>

= Conclusion

We use @semialgebraic and @bundles.

= Bibliography

#bibliography("bibliography.bib")
