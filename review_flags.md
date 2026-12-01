# Unfinished / placeholder / temporary bits in `prosjekt.typ`

Line numbers are from the current working copy and will shift as you edit.

## Placeholders and empty spots (render in the PDF)

| Line | What | Note |
|---|---|---|
| 621 | Proof of `prop-differential-curve` is just `?` | Shows a literal "?" as the proof |
| 674–675 | Fundamental Theorem of Flows: "It has a few important properties (which we will include if needed)." | Either list them or drop the sentence |
| 1028 | Existence of Riemannian metric, proof: "Unfortunately the proof is given as an exercise..." | Fine as a citation, but the tone reads like a note to self |
| 2415 | `#example("", [...])` | Empty example title |
| 2467 | Half-Sontag corollary proof: "(if time permits, we should do this)" | Proof deferred |
| 3297 | Parameter table row `$k$, $1$` | `k` isn't defined anywhere in the text; probably meant `delta` (the script uses `delta = 1`, and `delta` is missing from the table) |

## Drafting tone / temporary phrasing (render in the PDF)

| Line      | Text                                                                                                                        |
| --------- | --------------------------------------------------------------------------------------------------------------------------- |
| 77        | "Next we will (maybe) discuss basic concepts from geometric mechanics."                                                     |
| 2475–2476 | "(which, in spite of the name, are not simple at all...)" and "unfortunately not enough time to give a proper introduction" |
| 2723      | Theorem title `"h is a CBF"` (informal, and `h` isn't in math mode)                                                         |
| 3030      | "Now the hard part, which is proving that the second equation is invariant."                                                |
| 3101      | "It can be shown that this system is fully actuated, but we shall not go into a proof of this."                             |
| 3115      | "(this thesis has enough proofs as it is!)"                                                                                 |
| 3264      | Bullet: "Not really much else to be honest..."                                                                              |
| 3338–3340 | "In conclusion... / Lie groups cool."                                                                                       |

## Structural leftovers from the commented-out geometric mechanics chapter

- **Line 77**: the intro promises a geometric mechanics chapter ("This chapter is not strictly necessary…"), but that chapter is commented out (≈1550–1840).
- **Line 1933**: "tie together the preceding three chapters". Only two chapters precede it now (preliminaries and classical CBFs).

## Unfinished math in the satellite reduction (≈3015–3045)

- **Line 3021**: `(R, Omega, tau) |-> (R S_theta S_theta^T Omega, ...) = (R', S', tau')`.
  - `S_theta` is never defined.
  - The left side looks garbled: it should probably be `(R S_theta, S_theta^T Omega, S_theta^T tau)`.
  - The right side says `S'` where `Omega'` is meant.
  - The next lines switch between `S_theta` and `S`.
- **Line 3027**: "provided we can show that $S^T hat(Omega) S = hat(S^T Omega)$". This is never shown.
- **Fact 2** (`S^T Omega times S^T Omega' = S^T (Omega times Omega')`) is stated without justification.

## Small math slips still open

- **Safety filter definition (≈2410)**: `-alpha(p)` should be `-alpha(h(p))`.
- **Filter formula in the simulation section (≈3192)**: it is written `tau_d - a / b sigma`, but the code uses `n = -epsilon sigma` and `tau_d - a_f / b * n`. The factor of `-epsilon` and the definition of `b` differ.
- **`cal(D)` is used twice**: once for the maximal flow domain (≈668) and again for the open neighbourhood of the safe set.

## Commented-out material (not in the PDF, but still in the source)

- **≈693–734**: the Nagumo/normal cone block. It contains "We NEED a reference for this..." (718).
- **≈1415–1550**: the semialgebraic / SOS section. It contains:
  - "for some reason" (1439)
  - "As of right now we refer to @real_alg_geo..." (1513)
- **≈1550–1840**: the geometric mechanics chapter. It contains:
  - "This is false!" (1601)
  - "At this point our notation seems to have broken down quite completely. But we trudge on..." (1724)
  - a dangling "The " (1781)
  - "Literally what the fuck" as a proof (1834)

  Worth deleting before you share the source, since the repo is linked in the footnote.

## Outside the thesis

- **`code/simulation.py:107`**: the comment `# claude-generated plotting tool`. Keep it or reword it as you see fit, but note that the repo is public via the footnote link.
