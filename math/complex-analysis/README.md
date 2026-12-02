# Complex Analysis and Complex Geometry

Notes on complex analysis and complex geometry, building up to Picard's theorem
and complex tori. As in the stochastic-analysis notes, each note picks the
results that are hard to understand on a first reading and tries to explain
their essence (本質), with definitions, theorems, proofs (or proof sketches),
common pitfalls and computed figures. Primary reference: Kunihiko Kodaira,
_Complex Analysis_ and _Complex Manifolds and Deformation of Complex
Structures_; Ahlfors and Forster are used as secondary sources.

## Notes

| File | Topic | Highlights |
| --- | --- | --- |
| `01_holomorphic.typ` | Holomorphic functions | Cauchy–Riemann as "rotation + scaling", Cauchy's theorem and formula, holomorphic ⇒ analytic, radius of convergence from complex singularities, identity theorem, maximum principle, Liouville, Weierstrass |
| `02_meromorphic.typ` | Meromorphic functions | Laurent series, removable / pole / essential (Casorati–Weierstrass), Riemann sphere, meromorphic on Ĉ ⇒ rational, residues, argument principle, Rouché, open mapping, Hurwitz, Mittag-Leffler |
| `03_picard.typ` | Picard theorems | Schwarz–Pick and hyperbolic metrics, Liouville as a metric statement, the modular function λ, proof of little Picard, why "two" values, Montel's normality test, proof of great Picard |
| `04_riemann_surfaces.typ` | Riemann surfaces and compact complex manifolds | analytic continuation and monodromy, complex manifolds, local normal form, degree, Riemann–Hurwitz, hyperelliptic curves, uniformisation, Hartogs, Hopf surface, Kodaira embedding |
| `05_complex_tori.typ` | Complex tori and elliptic curves | Liouville's theorems for elliptic functions, Abel, Weierstrass ℘ and its ODE, torus = plane cubic, group law = chord law, moduli H/SL₂(ℤ) and j, Kodaira–Spencer count, Riemann conditions for higher-dimensional tori |

`common.typ` holds shared helpers (essence / intuition / pitfall / example boxes,
notation, references).

## Building

The notes import `templates/typst/portfolio.typ`, so compile with the
repository root as Typst root:

```bash
typst compile --root ../.. 01_holomorphic.typ
```

Figures (phase portraits, conformal grids, tilings, cubic curves) are generated
by `figures/make_figures.py` (NumPy, Matplotlib):

```bash
python3 figures/make_figures.py
```
