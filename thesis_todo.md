# Project thesis: TODO to finish

Priority tags: **[P0]** must fix, or the thesis is wrong or incomplete. **[P1]** should fix. **[P2]** polish.
Refs are to numbered definitions/sections in the current PDF.
Deadline is in December, so check the exact date and triage with the P0s first.

---

## 0. Scope decision (do this first)

- [x] **[P0]** The thesis is supposed to cover two papers ([1] de Sa/Ong/Ames, [7] Clark). Only [1] is covered. Clark appears only in the conclusion ("We use [7] and [1]") and in the bibliography.
  - [x] Decide with the supervisor: write the Clark part (see §11), or formally narrow the scope to [1] with Clark as outlook.
  - [x] Whichever you choose, make the title, abstract, introduction, and conclusion match it.
- [ ] **[P0]** Section 5.5 (simulation) is two lines, but the introduction promises simulation examples. Treat the simulation as a deliverable (see §10).
- [ ] **[P1]** Balance: ~25 pages of preliminaries vs ~6 pages of actual content. Trim §2 where it isn't used later (e.g. projective space, Klein bottle, tensor-product generalities) and spend the pages on §5.

---

## 1. Front matter

- [ ] **[P0]** Title page: the PDF has just the title. Add author, supervisor(s), NTNU / Institutt for teknisk kybernetikk, course code, date. Check the NTNU template requirements.
- [x] **[P0]** Abstract: replace the lorem ipsum (everything after the first 4 lines). State what the thesis does, which papers it reviews, and what the simulation shows.
- [x] **[P0]** "Norsk versjon." is a placeholder. Write the Norwegian sammendrag if required.
- [ ] **[P2]** Preface/acknowledgements (optional). Roman numerals for front matter. The ToC currently lists Abstract at p. 3 and Introduction at p. 1.
- [ ] **[P2]** Title of §3.2 and the ToC: "Euler-Lagrance" → Euler-Lagrange.
- [x] **[P0]** Add an overview of the contents of the paper in the introduction.

---

## 2. Introduction and conclusion

- [x] **[P0]** Introduction doesn't mention [7] (Clark) at all. Add: problem statement, what the thesis does, how it is organized (outline paragraph), what is original (presentation, examples, simulation).
- [ ] **[P1]** Add related work: classical CBFs (Ames et al. 2017 and 2019), Sontag's universal formula, Nagumo/Bony/Brezis. Currently only [1], [2] are cited in the intro.
- [ ] **[P1]** Typos: "sertting", "once accounts" → "one accounts".
- [ ] **[P0]** Conclusion is three lines and has a typo ("uding"). Rewrite:
  - [ ] Summary of results
  - [ ] Limitations
  - [ ] Honest discussion of what the simulation showed
  - [ ] Future work (Clark / semi-algebraic, other manifolds, input constraints)
- [ ] **[P1]** "explained in detail" in the conclusion is only true once the proofs in §5.4 exist (see §9).

---

## 3. Cross-cutting issues

### 3.1 Leftover author notes. Grep for these and resolve every one

- [x] **[P0]** `We NEED a reference for this…` (Thm 2.3.30 proof)
- [x] **[P0]** `Not sure if this is actually correct?..` (Def 2.6.53, eq 39)
- [ ] **[P0]** `This is false!` (Def 3.1.64)
- [ ] **[P0]** `Literally what the fuck` (Thm 3.2.78 proof)
- [x] **[P0]** `I have no idea how to prove it…` (Prop 4.0.81), `Proof: ??` (Prop 4.0.80)
- [ ] **[P0]** `Guess we need to think…` (Prop 5.1.89)
- [ ] **[P0]** `(why??????)`, `oops! Haven't defined…`, `needs some sharpening…` (Prop 5.1.87)
- [x] **[P0]** `[NOTE: We haven't yet justified…]` (Lemma 5.4.101)
- [ ] **[P0]** `TODO: Show that if the rigidbody…` (§3.3), `We need to flesh this out more!`, `Let us simulate this in python.`, `Simulation pretty much done!!`
- [ ] **[P0]** `This needs some more motivation and clarification…` (§3.2), `(what does this mean?)` (Thm 3.2.78)
- [ ] **[P0]** `(reference!)` (half-Sontag analytic on $\mathcal P$), `Some introduction` (§5), `(Might also introduce basic operations on vector bundles)`
- [ ] **[P0]** `We may need to do a little bit of gluing…` (§5.5)
- [ ] **[P1]** `At this point our notation seems to have broken down quite completely. But we trudge on…`, `Some "Straight forward" computations`, `It's not entirely clear why the ♭ map looks like this…`
- [ ] **[P0]** Empty proofs: Thm 3.2.75, Thm 5.4.103, Thm 5.4.104. Missing diagrams: Remark 5.1.83, Def 2.7.56 ("illustrated in the following commutative diagram:" with nothing after it).

### 3.2 Notation clashes (make a notation table in §1 and fix globally)

- [ ] $\Sigma$: orientation matrix (Def 3.1.61) *and* control system (Def 5.1.82)
- [ ] $U$: open sets, input bundle, control set, unactuated distribution $U Q$. $G$: Lie group *and* control map $G_p$. $g$: metric, group element. $I$: interval, inner product on $\mathfrak g$. $d$ used as Riemannian metric in Def 2.6.52 (clashes with differential/distance)
- [ ] $F$: closed subset, smooth map, frame, control force. $R$: rotation *and* Lie algebra element (§2.4)
- [ ] $M$ vs $Q$ for manifolds mixed in §2.7; $h$ vs $f$ in Def 5.1.88; $\mathcal C$ vs $C$ vs $C_0$
- [ ] $\phi$ vs $\varphi$; $C^r$ vs $C^k$; "K∞" typed as Greek Kappa in places
- [ ] Hat/vee: pick one convention (see §5 item on eq 20)
- [ ] Rigid body: "rigidbody" vs "rigid body"; pick one

### 3.3 Numbering

- [x] **[P1]** Theorem/definition counters look wrong. The last number runs continuously across sections (2.2.10, 2.3.21, …, 3.1.61, 5.1.82) instead of resetting per subsection, and §4 gives "4.0.79". Fix the counter reset or go to "Definition 2.3" style. (Probably the `statement`/headcount logic.)
- [ ] **[P1]** Check every `ref` to equations/theorems resolves to the right thing after renumbering.

### 3.4 Figures

- [ ] **[P0]** All current figures are Wikimedia. Add your own: commutative diagrams (fletcher), simulation plots, a figure for the backstepping idea or the safe set on $SO(3)$.
- [ ] **[P2]** Check licence/attribution wording for the CC BY-SA ones.

### 3.5 Bibliography / citations

- [x] **[P0]** Verify every cited theorem/prop number against the edition you have. Check [3] Prop 9.7/9.12, [4] Prop 2.4/4.12/4.15/5.5/Thm 4.24/5.10, [5] Thm 5.40(iii).
- [x] **[P1]** Add: Ames et al. (CBF-QP 2017, CBF theory/applications 2019), Sontag 1989, Nagumo 1942 / Bony 1969 / Brezis 1970 (or a modern reference with a manifold version).
- [ ] **[P1]** [1] is an arXiv preprint. Check whether it has a published version.

### 3.6 Typo sweep (spellcheck pass)

- [ ] explcitly, sterographic, constists, symnmetric, rigdbody, Lagriangian, unweildy, goemetric, pecial, practive, simpe, intepretation, "id we", inqueliaty, sert, constrain→constraint, "on of" (§2.2 intro), "ℝvector space" (Note 2.1.7, Example 2.2.12), "suc", "vector spaces on a smooth manifold" → vector fields (Ex 2.4.35), "T_P M" capital P, "w_p" → ω_p
- [ ] Run a proper spellcheck on the Typst source.

---

## 4. Section 2: math errors and gaps

### 2.1

- [x] **[P0]** Def 2.1.1: the transition map should be $\varphi_i(U_i\cap U_j)\to\varphi_j(U_i\cap U_j)$. Displayed as $\varphi_i^{-1}(\dots)$, which is wrong.
- [x] **[P0]** Ex 2.1.4: chart $\varphi_i$ must *omit* the $i$-th coordinate, $(\tfrac{x_0}{x_i},\dots,\widehat{\tfrac{x_i}{x_i}},\dots,\tfrac{x_n}{x_i})\in\mathbb R^n$. As written it lands in $\mathbb R^{n+1}$.
- [ ] **[P1]** Def 2.1.6 assumes $f$ continuous, Def 2.1.8 doesn't. Make consistent. The remark "a priori a smooth map could be discontinuous" is misleading, since smoothness in charts implies continuity.
- [x] **[P0]** Def 2.1.9: composition is $\varphi(U)\to\psi(V)$, not $\mathbb R^n\to\mathbb R^m$. Add the remark that the notion is chart-independent (smooth transition maps preserve local Lipschitzness).
- [x] **[P0]** Prop 5.1.87 uses "locally Lipschitz vector field", and the bundle/section version (controller $\kappa$, $\alpha$, $\kappa_{QP}$) is never defined. Define locally Lipschitz for vector fields and for sections of vector bundles here.

### 2.2

- [x] **[P0]** Def 2.2.17 (Embedding): "$p\in M$, $dF_p:T_pM\to T_{F(p)}M$" should be $p\in S$, $dF_p:T_pS\to T_{F(p)}M$.
- [x] **[P0]** Example 2.2.12: $T_pM=\{x\in\mathbb R^N\mid\langle x,p\rangle=0\}$ is only true for spheres, not for "a manifold that is a subset of $\mathbb R^N$". Fix the statement.
- [x] **[P0]** Eq (9): indices are wrong. It should be $dF_p(\partial_{x_i}|_p)(f)=\sum_{j=1}^m \frac{\partial F_j}{\partial x_i}\frac{\partial f}{\partial y_j}\big|_{F(p)}$ (sum from 1, $F_j$, $y_j$).
- [ ] **[P2]** Note 2.2.11 pairing notation $\langle v;\xi\rangle$ vs $\langle\xi;v\rangle$ used inconsistently later.

### 2.3

- [x] **[P0]** Def 2.3.21: "a vector bundle is a smooth map $X$…" → "a vector field is". Intro sentence "assigns a tangent vector to each point in the tangent space" → to each point of $M$.
- [x] **[P0]** Def 2.3.22 (pullback of vector fields) is wrong. $X$ must be on $N$ and $(F^*X)_q=(dF_q)^{-1}X_{F(q)}$ requires $F$ a diffeomorphism. As written, $X\in\mathfrak X(M)$ and $(F^*X)_q=X_{F(q)}$ doesn't typecheck. Needed later for $L_g^*$.
- [ ] **[P1]** Def 2.3.25: "smooth flow" should mean $\theta:\mathbb R\times M\to M$ smooth, not "$\theta_t$ smooth". $\theta^p:\mathbb R\to M$, not $I$. Also "(We will include properties if needed)" after Thm 2.3.27: either list them or delete.
- [x] **[P0]** Def 2.3.28: "exterior normal vector to $M$" → to $F$. Rename the closed set (it clashes with maps/frames).
- [x] **[P0]** Remark 2.3.29: "annihilator of $T_p^*M$" → annihilator of $T_pN$. Identification with a normal *cone* needs the boundary case spelled out (one-sided).
- [x] **[P0]** **Thm 2.3.30 sign is wrong.** With exterior normals, invariance iff $\langle\xi,X_m\rangle\le 0$ for all $\xi\in C_F(m)$. The statement says $\ge0$ and the next paragraph says $\le0$. Also needs the hypothesis $X$ locally Lipschitz. Add a reference (or a proof).
- [x] **[P0]** **Cor 2.3.31 sign is wrong.** For $M=\{g\ge0\}$ the condition is $\langle X_p,\nabla g(p)\rangle\ge0$ on $g^{-1}(0)$ (not $\le0$ on all of $M$). Needs $X$ locally Lipschitz.
- [x] **[P1]** Consider dropping Thm 2.3.30/Cor 2.3.31 completely. With the Gronwall argument in §8 below, Prop 5.1.87 doesn't need Nagumo.

### 2.4

- [x] **[P0]** "The subgroup $\mathfrak{so}(n)\subset SO(n)$ of skew-symmetric matrices" is wrong. $\mathfrak{so}(n)$ is a vector subspace of $\mathfrak{gl}(n)$ (the Lie algebra), not a subgroup of $SO(n)$. Same for $\mathfrak{se}(3)$ and "same role".
- [x] **[P0]** Eq (17): $r$ vs $g\in\mathbb R^3$. Eq (18): "$0_{t\times n}$" typo. Lie group "isomorphism if isomorphism as groups" needs smooth inverse (or a note it's automatic).
- [x] **[P0]** Eq (20) hat map doesn't match the cross product. It should be
  $$\hat v=\begin{pmatrix}0&-v_3&v_2\\v_3&0&-v_1\\-v_2&v_1&0\end{pmatrix},\qquad \hat v\,w=v\times w.$$
  Also hat is $\mathbb R^3\to\mathfrak{so}(3)$ and vee is the inverse. The text has both going $\mathfrak{so}(3)\to\mathbb R^3$.
- [x] **[P0]** $\mathfrak{se}(3)$ hat/vee: element written as $\begin{pmatrix}S&v\\0&1\end{pmatrix}$ should have a $0$ in the corner, and maps to $(S^\vee,v)$, not $(\hat S,v)$. State the bracket on $\mathbb R^3\oplus\mathbb R^3$ if you use the identification.
- [x] **[P0]** Def 2.4.36: $\mathrm{ad}_\xi(\eta)=[\eta,\xi]$ is the wrong convention. Standard (and what $\mathrm{ad}^*$, eq 40, and "$\mathrm{ad}_y x=y\times x$" use) is $[\xi,\eta]$. Fix, then re-check eq (40) and (61) signs.
- [x] **[P0]** "$L_g$ is clearly a Lie group automorphism" is false. $L_g(e)=g$. It's a diffeomorphism.
- [x] **[P1]** Def 2.4.38: $\mathrm{Ad}_R(y)=R\hat yR^T$ mixes $y\in\mathbb R^3$ and $\hat y$. Write $\mathrm{Ad}_R\hat y=\widehat{Ry}$.

### 2.5

- [x] **[P0]** Def 2.5.40: should be a smooth surjective *submersion*, and local trivializations should be *diffeomorphisms*.
- [ ] **[P0]** Missing definitions that §5 uses: subbundle, distribution, codistribution, bundle map, dual bundle, pullback bundle, vector bundle metric / adjoint of a bundle map ($G_p^*$). Replace the "(Might also introduce…)" note with these.

### 2.6

- [x] **[P0]** Def 2.6.42: "positive semi-definite (i.e. $g(v,v)=0$ for $v\ne0$)" is wrong. Semi-definite allows $g(v,v)=0$ for some $v\neq0$, and "pseudo-Riemannian" means indefinite non-degenerate, not semi-definite. Fix terminology.
- [ ] **[P1]** Thm 2.6.43: don't leave "unfortunately the proof is given as an exercise". Give the partition-of-unity sketch (3 lines).
- [x] **[P1]** Def 2.6.44: $h$ smooth; $p/q$, $Q/M$ inconsistent.
- [x] **[P0]** Def 2.6.45: $\nabla:\mathfrak X(M)\times\Gamma(E)\to\Gamma(E)$. (26): $\nabla_{f_1X_1+f_2X_2}Y$. (28): $\nabla_X(fY)=f\nabla_XY+(Xf)Y$ (has $\nabla_x(fE)$).
- [ ] **[P1]** Thm 2.6.47 is not called the "Fundamental theorem of differential geometry". Rename (e.g. "Existence of connections"). The surrounding text says "Riemannian manifolds admit" but the statement is for any smooth manifold.
- [ ] **[P1]** Def 2.6.48 (33): write $X\big(g(Y,Z)\big)$.
- [x] **[P0]** Thm 2.6.51 is missing the hypothesis that $\nabla$ is **metric**. Without it, false. It is used in Lemma 5.4.102.
- [x] **[P0]** Def 2.6.52 (36): second argument should be $w$ not $v$, and the quantifiers ($g,h$ vs $x$) don't match. Rename $d$ → $\langle\cdot,\cdot\rangle$ or $g$.
- [ ] **[P0]** Def 2.6.53 eq (39) is garbled. State: if $X,Y$ left-invariant then $\nabla_XY$ is left-invariant. "bilinear **form** $B:\mathfrak g\times\mathfrak g\to\mathfrak g$" should be bilinear **map**.
- [x] **[P0]** Thm 2.6.55 eq (42) should be $D_tV(t)=(\nabla_{\gamma'(t)}\tilde V)_{\gamma(t)}$, not $\nabla_{\tilde V}\tilde V$.
- [ ] **[P1]** Notation $\nabla_{\gamma'(t)}X=D_tX(\gamma(-))$ is sloppy. Define it properly.

### 2.7

- [x] **[P1]** Tensor product: "exists and unique (we don't actually know this)". Cite Axler's construction or say "see [6, Ch. 9]". Basis indices $i=0..n$ → $1..n$.
- [ ] **[P1]** Def 2.7.58: "$p\in B$" → $p\in M$. The $(1,1)$-tensor paragraph mixes $M$/$Q$, uses $\Omega(Q)$ (1-forms, never defined), and writes $A(\omega,X)$ while the domain is $\mathfrak X\times\Omega$. Fix ordering.
- [ ] **[P1]** Def 2.7.59: say what characterizes the induced connection (product rule + commutes with contractions), not just "unique".

---

## 5. Section 3: mechanics

- [ ] **[P1]** Intro: "Higher-dimensional systems are irrelevant for practical purposes". Dubious (configuration manifolds of multi-body systems are high-dim). Reword to "we restrict to bodies in $\mathbb R^3$".
- [ ] **[P0]** Def 3.1.64 (forward kinematic map) is marked false and duplicates the next paragraph. Merge into one correct definition: $\pi_i:Q\hookrightarrow Q_{\rm free}\to SE(3)$ projection onto $i$-th factor. Fix "$SO(r)$" → $SO(3)$ and "$(q_1,\dots,q_i)$" → $(q_1,\dots,q_n)$.
- [ ] **[P1]** Ex 3.1.65: $SO(3)\subset Q_{\rm free}$ is really $SO(3)\times\{0\}$; say so.
- [ ] **[P0]** Ex 3.1.66 (n-link): $r_i$ depends on *all* previous angles, so the stated formula $r_i=l^i\Sigma_i s_{i-1,1}$ is wrong. Write the recursion $r_i=r_{i-1}+\dots$. Typo $s_{j,2}$ → $s_{i,2}$. State that $SO(2)^n\to Q_{\rm free}$ is an immersion/embedding.
- [ ] **[P1]** Def 3.2.67: mass is $\mu(B)$, not $\mu(U)$.
- [ ] **[P1]** Def 3.2.70: "positive definite" fails for degenerate bodies (a point mass, as in your own example, has $I=0$). Say "positive definite if $B$ is not contained in a line".
- [ ] **[P1]** Def 3.2.72: derive $T=\tfrac12\int\|\dot x\|^2d\mu$ and *show* it splits (needs center of mass at origin, Note 3.2.69). Order of "rotational/translational" in the sentence is swapped.
- [ ] **[P0]** Paragraph before Def 3.2.73: $\gamma_i'(0)$ lives in $T_{\pi_i(q_0)}(SO(3)\times\mathbb R^3)$, not $T_{q_0}Q$. Cleaner: $B_i=\pi_i^*(\text{kinetic-energy form on }SE(3))$.
- [ ] **[P0]** Def 3.2.73: you need that $g=\sum B_i$ is actually *positive definite* (Riemannian). State the assumption/argument. Then fix the factor: $L_g(v)=\tfrac12 g(v,v)$, not $g(v,v)$ (inconsistent with $T=\tfrac12B(v,v)$).
- [ ] **[P0]** Thm 3.2.75: write the proof or cite [5] precisely. Also state the version **with potential**, $\nabla_{\dot q}\dot q=-\operatorname{grad}V$, since §5 uses it (101).
- [ ] **[P0]** Def 3.2.76 vs Def 5.3.96: two different SMCS definitions. Show how the Lie group version fits the general one: $Q=G$, $g=$ left-invariant from $I$, $V=0$, $\mathcal F=\operatorname{span}\{f^a_L\}$. This is the "gluing" you flagged in §5.5, so do it here.
- [ ] **[P0]** Thm 3.2.78: (57) is garbled (missing $u_a(t)$ in the sum, "$G^\sharp_I$" vs $I^\sharp$, weird $d^*L$). Explain what "locally integrable controls" means. Write the proof or cite [5] with exact theorem number. The sign convention in (58) is fine given $\mathrm{ad}_\xi\eta=[\xi,\eta]$.
- [ ] **[P0]** §3.3: finish the TODO. Define principal axes, $J_1,J_2,J_3$, and the matrices of $I^\flat,I^\sharp$. Show the computation of (61). It follows from (40):
  $\mathrm{ad}^*_v(Iw)=-v\times Iw$, so $\nabla_vw=\tfrac12v\times w+\tfrac12I^{-1}(v\times Iw+w\times Iv)$.
- [ ] **[P1]** §3.3: say what the inputs are (e.g. $f^a=e_a^*$ reaction wheels / body torques). Note this *is* the SMCS for §5.5.
- [ ] **[P1]** §3.3: explain the numerical method here or in §5.5 (see §10).

---

## 6. Section 4: classical CBFs

- [x] **[P0]** Footnote 2: what you define is the **extended** class $\mathcal K_\infty$ (domain $\mathbb R$). Say so, and use one name throughout.
- [x] **[P0]** Prop 4.0.80 has no proof, and as stated for general $\Phi$ it's not immediate (needs a *locally Lipschitz* feedback $k$; selecting one from an open-valued set-valued map isn't automatic). Options: restrict to control-affine and refer to Thm 5.2.92 + Cor 5.2.93, or cite (Ames et al.).
- [x] **[P0]** Prop 4.0.81 (CBF-QP): "$\arg\min_{u\in\mathbb R^n}$" → $\mathbb R^m$. Restate with hypotheses (control-affine, $h$ CBF, $k_d$ locally Lipschitz). **No need to prove it separately**: prove the manifold version (Thm 5.2.92 + Cor 5.2.93) and say this is the case $M=\mathbb R^n$ with trivial bundle. Remove the "no idea how to prove it".
- [ ] **[P1]** Add 1 paragraph + example (scalar/2D) showing what a CBF does, and why relative degree 2 for mechanical systems is the reason for backstepping in §5.4. As is, the section is 2 pages of definitions without motivation.
- [ ] **[P1]** "Suppose we have a stabilizing controller… state feedback makes system stable" is awkwardly worded. Make clear $k_d$ is the nominal controller.

---

## 7. Section 5.1 to 5.2

- [x] **[P0]** "Some introduction" placeholder. Write the section intro (what is generalized, what is new vs §4).
- [x] **[P0]** Remark 5.1.83: add the commutative diagram.
- [x] **[P1]** Prop 5.1.85: cite Lee [3] Prop 5.47 directly rather than "one of the references of [1]".
- [ ] **[P0]** **Prop 5.1.87 proof is incomplete.**
  - [ ] Only (i) is proven. **(ii) has no proof.** Add it via the comparison lemma: $y(t)=h(\varphi_t(p_0))$ satisfies $\dot y\ge-\alpha(y)$, $y(0)\ge0$. Compare with $\dot z=-\alpha(z)$, $z(0)=0$. Uniqueness ($\alpha$ locally Lipschitz, $\alpha(0)=0$) gives $z\equiv0$, so $y\ge0$. Handle staying in $\mathcal D$.
  - [ ] "Normal cone is $dh_p$ (why??????)": it's $\{-c\,dh_p: c\ge0\}$ on $\partial\mathcal C$ (exterior normals of $\{h\ge0\}$ point opposite to $dh$). This is the sign issue from Thm 2.3.30.
  - [ ] "$\lim_{t\to\infty}\|\varphi_t(x_0)-x_0\|=0$" should be $t\to0$. The $\varepsilon/\delta$ argument is a mess. Rewrite.
  - [ ] Cleaner route for (i): after straightening so $\mathcal C\cap V=\{x^n\ge0\}$, let $y=x^n(t)$. $X$ locally Lipschitz with constant $L$ and $X^n\ge0$ on $\{x^n=0\}$ give $X^n(x',x^n)\ge-L|x^n|$, so $y_-(t)\le y_-(0)e^{Lt}=0$ (Gronwall). No Nagumo needed.
  - [ ] Then a continuation argument for *all* $t\in I_{\ge0}$: let $t^*=\sup\{t:\varphi_s(p_0)\in\mathcal C\ \forall s\le t\}$, show $t^*$ is the end of the interval.
  - [ ] Chart construction: "by construction $x^n=\hat h\circ(\Psi_n)$" is garbled; local reps named $h$ again ("let $h=h\circ\psi^{-1}$"); stray "$p\in\psi(\partial\mathcal C)\cap\psi(V)$"; eq (76) dangling.
- [ ] **[P1]** "Thus, id we" typo. State that $\kappa$ must be locally Lipschitz for $\Phi\circ\kappa$ to satisfy the hypotheses.
- [x] **[P0]** Def 5.1.88: $f$ vs $h$ in the same definition. Make explicit that $\alpha$ is extended $\mathcal K_\infty$, and unify with Def 4.0.79 (for all $x\in C$ vs on open $\mathcal D\supset\mathcal C$).
- [ ] **[P0]** Prop 5.1.89: statement and proof. Pointwise existence of $u_p$ is trivial (sup > RHS). What you actually want is a **locally Lipschitz section**, and that is the control-affine case (§5.2). Restate accordingly; also note (i)/(ii) are conditions on a *vector field*, not on a single input.
- [x] **[P0]** Ex 5.2.91 (integrator): the equation of motion is $\dot p=u_p$ (the input), **not** $\dot x=\Phi(x)=x$. Fix.
- [x] **[P1]** Thm 5.2.92: define $G_p^*$ explicitly (needs metrics on $U$ and $M$). In the proof, eq (87)'s notation ("$\langle\nabla_{G^*\nabla h},\dots\rangle$") should be $\langle G_p^*\nabla h_p,\,u_p-\kappa(p)\rangle_U\ge-a(p)$. Add the case $b=0$, $a<0$ is impossible (feasibility), currently only in the corollary.
- [ ] **[P0]** Cor 5.2.93 proof:
  - [x] "$b(p)=0$ implies $G_p=0$" is wrong. It implies $G_p^*\nabla h_p=0$.
  - [x] "for some $c\in\mathbb R$" in the MVT should be $c\in(0,1)$.
  - [x] $P=\{b>0\text{ or }a>0,\ b\ge0\}$ is ambiguous; write $P=\{b>0\}\cup\{a>0,\,b\ge0\}$ and make it match $\mathcal P$ in Def 5.2.94.
  - [x] Say explicitly that "locally Lipschitz" for sections on manifolds uses the definition added in §2.1.
  - [x] Parts (97)–(98) repeat the $b=0\Rightarrow a>0$ argument. Merge.
- [x] **[P0]** Def 5.2.94: resolve "(reference!)". Easy self-contained justification: on $\mathcal P$,
  $$\lambda_{HS}(a,b)=\frac{-a+\sqrt{a^2+b^2}}{2b}=\frac{b}{2\left(a+\sqrt{a^2+b^2}\right)},$$
  which is analytic since $a+\sqrt{a^2+b^2}>0$ on $\mathcal P$, and extends by $0$ at $b=0$. Also check $a+\lambda_{HS}b=\tfrac12(a+\sqrt{a^2+b^2})\ge0$, which gives the CBF inequality in Cor 5.2.95.
- [ ] **[P1]** Cor 5.2.95: "proof in references of [1]" → write the short bump-function/partition-of-unity argument for the global smooth $\tilde\kappa_{HS}$.
- [ ] **[P1]** Add a short remark comparing $\kappa_{QP}$ (Lipschitz, not smooth) vs $\kappa_{HS}$ (smooth, not minimum-norm).

---

## 8. Section 5.3 to 5.4: the core, and the biggest gaps

### 5.3

- [x] **[P0]** "this definition is nothing but a special case of the nonlinear system from Def 5.1.82, with $U=T^*Q|_{\mathcal F}$, $\Phi=\sharp$". This is **not correct**. An SMCS is second-order, so the control system lives on $M=TQ$ (state $(q,\dot q)$), with input bundle $\pi^*\mathcal F$ and $\Phi(v_q,F_q)=X_{\rm drift}(v_q)+\text{vertical lift of }F_q^\sharp$. You half-admit this later ("control-affine system with state manifold $TQ$"). State it cleanly once, early, and explain why you avoid $T(TQ)$ computations.
- [ ] **[P1]** Eq (101) and the following paragraph conflate $q$ and $\dot q$ (the integral curve of $X_F$ is $\dot q$ in $TQ$, not $q$). Fix the notation: $D_t\dot q$ rendering is broken ("D_t q").
- [x] **[P1]** Def 5.3.98: "coannihilator of the input **distribution**" but $\mathcal F$ is a codistribution. Say annihilator of $\mathcal F$. Name clash: $UQ$ with the input bundle $U$.
- [ ] **[P1]** Rewrite the interpretation: unactuated directions are those on which all input forces vanish, i.e. accelerations can only be commanded in $A_q=\sharp(\mathcal F_q)$. "No change when an input is applied" is vague.
- [ ] **[P1]** State the constant-rank assumption that makes $\pi_A,\pi_U$ smooth bundle maps.
- [ ] **[P1]** Lemma 5.3.99: fine mathematically. Fix $Q$/$M$ mixing, and note that you need the *along-a-curve* version for Lemma 5.4.102 (see below).

### 5.4

- [ ] **[P0]** Lemma 5.4.101: restate as an existence statement ("there exist open $D_0\supset C_0$ and smooth $\kappa\in\mathfrak X(Q)$ such that…") and tidy the proof.
  - [ ] Justify the open set $V$ (resolves your NOTE): $V=Q\setminus\big(\mathrm{Crit}(h_0)\cap\{h_0\le0\}\big)$ is open (closed set removed) and contains $C_0$ because zero is a regular value.
  - [ ] Write out what $\kappa^Q_{HS}$ is for the single integrator ($G=\mathrm{id}$, $a=\alpha(h_0)+\langle\nabla h_0,\kappa_0\rangle$, $b=\|\nabla h_0\|^2$) and state which smooth $\kappa_0$ you start from (e.g. $0$). Eq (108) as written is a copy of (100).
  - [ ] Strictness: where $\operatorname{grad}h_0=0$ you have $h_0>0$ so $0>-\alpha(h_0)$ directly. Elsewhere $\delta\|\operatorname{grad}h_0\|^2>0$. Add this case split.
  - [ ] "Globally defined" needs the bump-function patch from Cor 5.2.95. Strict inequality only on $D_0$.
- [ ] **[P0]** Lemma 5.4.102: proof uses (a) Thm 2.6.51, which needs a **metric** connection (OK for Levi-Civita), (b) Lemma 5.3.99 for vector fields *along curves*, not vector fields, and (c) the fact that $\pi_A$ is $g$-orthogonal projection, hence self-adjoint, so $\langle e^A,\pi_A(D_te)\rangle=\langle e^A,D_te\rangle$. That's the step that silently drops "$(\cdot)^A$" between (114) and (115). State all three.
- [x] **[P0]** **Thm 5.4.103 (h is a CBF): proof is empty, and the statement is missing a hypothesis.** The text before it says "provided the unactuated distribution is not needed for configuration safety", but the theorem doesn't say it. Needed: $dh_0$ vanishes on $U_qQ$ for all $q\in D_0$, i.e. $\operatorname{grad}h_0\in A_qQ$. Proof sketch from (113):
  - If $e^A_q\ne0$: $F\mapsto-\varepsilon F(e^A)$ is unbounded above on $\mathcal F_q$ (since $\sharp\mathcal F_q=A_q$), so $\sup_F\dot h=+\infty$.
  - If $e^A_q=0$: $h=h_0(q)$ and $v_q=\kappa_q+e^U$. By the hypothesis $dh_0(v_q)=dh_0(\kappa_q)>-\alpha(h_0(q))=-\alpha(h(v_q))$ (strict, from Lemma 5.4.101).
  - Also: $h$ smooth needs $\pi_A$ smooth (constant rank). $\{h\ge0\}\subset TD_0$ since $h\ge0\Rightarrow h_0\ge\tfrac\varepsilon2\|e^A\|^2\ge0$.
  - If you *can't* assume the hypothesis, say so and discuss what happens when $dh_0|_U\ne0$ (presumably need higher-order terms). Whatever you do, say it in the theorem.
- [x] **[P0]** Thm 5.4.104: proof is empty. It's a direct application of Prop 5.1.87(ii) to $X_F$ on $M=TQ$, $\mathcal D=TD_0$, then $h\ge0\Rightarrow h_0(q)\ge0$. Write it. Add the same hypothesis as 5.4.103.
- [x] **[P0]** There's no constructive result giving an actual controller. Add a corollary/proposition: CBF-QP (or half-Sontag) controller on $TQ$ for the SMCS. Concretely: $\dot h=a_0(v_q)-\varepsilon F(e^A)$ from (113), so the filter is a closed form like Thm 5.2.92 with $G^*\nabla h\leftrightarrow-\varepsilon\,(e^A)^\flat|_{\mathcal F}$. This is what the simulation uses, so it should be in the text.
- [ ] **[P1]** Discuss design parameters: $\varepsilon$, $\alpha$, $\delta$, nominal $\kappa_0$. At least one paragraph on how they affect conservatism.

---

## 9. Section 5.5: simulation (currently 2 lines)

- [ ] **[P0]** Concrete setup:
  - [x] Plant: satellite on $SO(3)$ with $\dot R=R\hat\Omega$, $I\dot\Omega+\Omega\times I\Omega=\tau$ (eq 62–63). Give numerical $I=\mathrm{diag}(J_1,J_2,J_3)$.
  - [x] Inputs: which $f^a$ (fully actuated, then one underactuated case to show $A\ne T_qQ$).
  - [ ] Safety spec $h_0$ on $SO(3)$, e.g. keep a body axis $b$ at least angle $\theta$ away from a fixed spatial direction $s$: $h_0(R)=\cos\theta_{\max}$-type function. Check zero is a regular value, compute $\operatorname{grad}h_0$ in the left-invariant frame, and check the Thm 5.4.103 hypothesis ($dh_0|_U=0$).
  - [ ] Nominal controller $\kappa_0$ / desired force (geometric PD on $SO(3)$) that *violates* the constraint without the filter.
  - [ ] Construction of $\kappa$ (Lemma 5.4.101), then $h$ with chosen $\varepsilon,\alpha,\delta$.
- [ ] **[P0]** Derive $\dot h$ explicitly in body coordinates: you need $\nabla_v\kappa$ (use $\nabla_vw=\ldots$ from (61)) and $(\nabla_v\pi_A)(e)$. Since $\mathcal F$ is spanned by left-invariant covectors, $\pi_A$ is constant in the body frame. Check whether $\nabla\pi_A\ne0$.
- [ ] **[P0]** Numerics: integrate on the group (e.g. $R_{k+1}=R_k\exp(h\hat\Omega_k)$, or RK-MK/Crouch–Grossman) so $R$ stays in $SO(3)$. Re-orthonormalize only as a check. State step size, check energy/orthogonality drift.
- [ ] **[P0]** Results to show (own plots): $h_0(R(t))$ with and without filter, $h(t)$, control torques (nominal vs filtered), angle to the forbidden direction, QP activation time. Compare QP vs half-Sontag.
- [ ] **[P1]** Report code: link to repo, language/libs, reproducibility. Maybe put key snippets in an appendix.
- [ ] **[P1]** Sanity-check the sim against a case with a known answer (e.g. unconstrained rigid body conserves energy and $|\Omega_{\rm body}|$-momentum).

---

## 11. Final pass checklist

- [ ] Every "Proof:" either has a proof or an exact citation. No "…", "??", "TODO", "NOTE" strings remain in the source (grep).
- [ ] Every cited theorem number checked against the edition in the bibliography.
- [ ] All symbols defined before first use (locally Lipschitz, $\mathcal K_\infty$, $G^*$, $\flat/\sharp$ before §3.3, codistribution, $\Omega(Q)$).
- [ ] Notation table matches usage.
- [ ] Abstract/intro/conclusion consistent with the actual content.
- [ ] Figures all captioned and referenced in text; diagrams present.
- [ ] Bibliography: all entries cited, all citations resolve.
- [ ] Read-through on paper for flow; check page breaks in long proofs.
- [ ] Final PDF export, check hyperlinks/ToC/page numbers, then submit.

---

## Suggested order (given December deadline)

1. **Scope call** with supervisor (§0).
2. **Math correctness P0s** in §2–§5 (signs, wrong definitions), since these are quick and embarrassing if left.
3. **§5.4 proofs** (Lemma 5.4.101, Thm 5.4.103 with the missing hypothesis, Thm 5.4.104) and the **controller proposition**.
4. **Simulation** (§9): it's the most visible deliverable and drives the examples.
5. **Clark part** (§10) or its reduced version.
6. Front matter, intro/conclusion, notation, numbering, typos, bibliography.
