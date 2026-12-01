# Geometric mechanics and control barrier functions

Project thesis (prosjektoppgave), NTNU, 9th semester.

This thesis is an introduction to geometric control theory, focused on a modern
differential-geometric reformulation of Control Barrier Functions (CBFs). It also
introduces basic ideas from geometric mechanics. It ends with a simulation of an
underactuated satellite on $\mathrm{SO}(3)$. In the simulation, a CBF-based safety
filter built by backstepping keeps the satellite's pointing direction inside a
safe cone.

## Contents

1. **Preliminaries of differential geometry**: smooth manifolds, tangent and
   cotangent spaces, flows, Lie groups and Lie algebras, bundles, Riemannian
   geometry and connections, tensors
2. **Control Barrier Functions in the classical setting**
3. **Geometric CBF theory**: control systems on manifolds, control-affine
   systems and safety filters, CBFs for geometric mechanical systems, backstepping
4. **Simulated example and results**: an underactuated satellite on $\mathrm{SO}(3)$
5. **Conclusion**

## Repository layout

| Path | Description |
| --- | --- |
| `prosjekt.typ` | Main thesis source (Typst) |
| `conf.typ` | Theorem/definition environments and document setup |
| `diagrams.typ` | Commutative diagrams (fletcher), exported to `diagrams/*.svg` |
| `images/` | Figures, including the `cetz` vector-field figures in `vector-fields.typ` |
| `bibliography.bib` | References |
| `code/simulation.py` | Satellite simulation with the CBF safety filter |

## Building the document

The thesis is written in [Typst](https://typst.app). Typst downloads the packages
it uses (`cetz`, `fletcher`, `headcount`) automatically on the first compile.

```sh
typst compile prosjekt.typ
```

## Running the simulation

The simulation needs Python 3 (the thesis used 3.14) and these packages:

```sh
pip install numpy matplotlib jax pytransform3d
```

To run the script, use (from the root of the directory)
```sh
python code/simulation.py
```

The script integrates the satellite's attitude dynamics with explicit Euler
(10 000 steps over $t \in [0, 16\pi]$). It then plots the trajectory of the body
$z$-axis on $S^2$ together with the reference trajectory and the boundary of the
safe set ($\theta_\text{safe} = \pi/3$).

Settings at the top of the script:

- `USE_FILTER`: turns the CBF safety filter on or off
- `k_p`, `k_d`: nominal PD gains (the thesis uses 1 or 4)
- `delta`, `epsilon`, `gamma`: CBF and backstepping parameters
- `J_perp`, `J_3`: the satellite's principal moments of inertia
