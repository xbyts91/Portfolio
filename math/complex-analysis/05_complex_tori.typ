#import "common.typ": *

#show: portfolio.with(
  "Complex Tori and Elliptic Curves",
  subtitle: "Complex Analysis V — one surface, a family of complex structures",
  author: "Leo",
  reference: [Kodaira, _Complex Analysis_ · _Complex Manifolds_, Ch. 2, 4 · Ahlfors, Ch. 7],
)

= What this note is for

Topologically there is only one torus, $S^1 times S^1$. Complex-analytically there are infinitely
many, one for each lattice in $CC$ up to scaling, and they are pairwise non-isomorphic. A
complex torus is at the same time a quotient of $CC$, a compact Riemann surface of genus $1$,
a smooth cubic curve in $PP^2$, and a commutative group. This note explains why these four
descriptions coincide, and what the space of all complex tori looks like. It is the
simplest place to see the main themes of Kodaira's theory: compact complex manifolds
are rigid, their meromorphic functions are algebraic, and their complex structures come
in families with a finite number of parameters.

#definition(title: "Lattice and complex torus")[
  A _lattice_ is a subgroup $Lambda = ZZ omega_1 + ZZ omega_2 subset CC$ with $omega_1, omega_2$ linearly independent over $RR$. The
  _complex torus_ $X_Lambda = CC \/ Lambda$ is the quotient group with the Riemann surface structure whose
  charts are local inverses of the projection $pi : CC -> CC \/ Lambda$.
]

Transition maps are translations $z |-> z + omega$, which are holomorphic. A meromorphic function
on $X_Lambda$ is the same as a meromorphic function on $CC$ with $f(z + omega) = f(z)$ for all $omega in Lambda$: an
_elliptic function_.

#fig("tor_lattice", [Left: a lattice and its fundamental parallelogram; gluing opposite
  sides gives a torus. Right: the phase portrait of the Weierstrass function $wp$ for this
  lattice. The same pattern repeats in every cell, with a double pole at each lattice point.])

// ============================================================
= Liouville's theorems for elliptic functions

#theorem(title: "Liouville's theorems, [Ah, Ch. 7]")[
  Let $f$ be an elliptic function for $Lambda$ and $P$ a fundamental parallelogram whose boundary avoids
  the zeros and poles of $f$.
  + If $f$ has no poles, it is constant.
  + The residues of $f$ in $P$ sum to $0$.
  + The number of zeros of $f$ in $P$ equals the number of poles (with multiplicity). This common
    number is the _order_ of $f$, and $f$ takes every value in $Chat$ exactly that many times.
  + (Abel) If $a_i$ are the zeros and $b_i$ the poles in $P$, then $sum a_i - sum b_i in Lambda$.
]

#proof[
  (1) $f$ is continuous on the compact set $overline(P)$, hence bounded on $CC$; apply Liouville.
  (2) $integral_(partial P) f dif z = 0$, because $f$ takes the same values on opposite sides, which are traversed
  in opposite directions.
  (3) Apply (2) to the elliptic function $f' \/ f$ and use the argument principle; apply this to $f - c$
  for each $c$.
  (4) Compute $1 \/ (2 pi i) integral_(partial P) z f'(z) \/ f(z) dif z = sum a_i - sum b_i$. Now $z$ is _not_ periodic: on opposite sides
  it differs by $omega_1$ or $omega_2$, so the integral reduces to $omega_j \/ (2 pi i) integral f' \/ f$ along one side, and this
  is $omega_j$ times the winding number of $f$ along that side (an integer).
]

#essence[
  On a torus there are no boundary terms: every boundary integral cancels by periodicity.
  That alone gives all four statements. In particular, by (2), there is _no elliptic function
  of order $1$_: a single simple pole would have nonzero residue. The simplest
  nonconstant elliptic function has order $2$, and it must be constructed by hand.
]

// ============================================================
= The Weierstrass $wp$ function

#definition(title: [Weierstrass $wp$])[
  $ wp(z) = 1 / z^2 + sum_(omega in Lambda without {0}) (1 / (z - omega)^2 - 1 / omega^2). $
]

The series converges locally uniformly away from $Lambda$, because
$|1 \/ (z - omega)^2 - 1 \/ omega^2| = O(|omega|^(-3))$ and $sum_(omega != 0) |omega|^(-s) < infinity$ exactly when $s > 2$ (there are about $r$
lattice points at distance between $r$ and $r + 1$). The correction $-1 \/ omega^2$ is the Mittag-Leffler
trick of Note II; without it, $sum (z - omega)^(-2)$ would diverge.

#proposition(title: "Basic properties")[
  + $wp$ is even and elliptic, of order $2$, with a double pole at each lattice point.
  + Near $0$: $wp(z) = z^(-2) + g_2 / 20 z^2 + g_3 / 28 z^4 + O(z^6)$, where
    $ g_2 = 60 sum_(omega != 0) omega^(-4), quad g_3 = 140 sum_(omega != 0) omega^(-6). $
  + $wp'$ is odd and elliptic of order $3$. Its zeros are the three half-periods $omega_1 \/ 2$, $omega_2 \/ 2$, $(omega_1 + omega_2) \/ 2$.
]

#proof[
  (1) Evenness is visible from the series ($Lambda = -Lambda$). $wp'(z) = -2 sum_omega (z - omega)^(-3)$ is clearly periodic, so
  $wp(z + omega_j) - wp(z)$ is a constant $c_j$; putting $z = -omega_j \/ 2$ and using evenness gives $c_j = 0$.
  (2) Expand each term in powers of $z$; odd powers cancel by symmetry.
  (3) If $h$ is a half-period, $wp'(h) = -wp'(-h) = -wp'(h - 2h) = -wp'(h)$, so $wp'(h) = 0$. These are three
  distinct zeros of a function of order $3$, so there are no others.
]

#theorem(title: "The differential equation")[
  $ wp'(z)^2 = 4 wp(z)^3 - g_2 wp(z) - g_3. $
]

#proof[
  From the Laurent expansions, $wp'^2 = 4 z^(-6) - (2 g_2 \/ 5) z^(-2) - (4 g_3 \/ 7) + O(z^2)$ and
  $4 wp^3 = 4 z^(-6) + (3 g_2 \/ 5) z^(-2) + (3 g_3 \/ 7) + O(z^2)$. So $wp'^2 - 4 wp^3 + g_2 wp + g_3$ is elliptic, has no pole at $0$
  (hence none at all), and vanishes at $0$. By Liouville's first theorem it is identically $0$.
]

Write $e_1, e_2, e_3$ for the values of $wp$ at the three half-periods. Since $wp'$ vanishes there, they are
the roots of $4 x^3 - g_2 x - g_3$. They are _distinct_: $wp - e_i$ has a double zero at the $i$-th half-period
and, being of order $2$, no other zeros. Hence the discriminant
$ Delta = g_2^3 - 27 g_3^2 = 16 (e_1 - e_2)^2 (e_2 - e_3)^2 (e_3 - e_1)^2 $
never vanishes.

#theorem(title: "The field of elliptic functions")[
  Every elliptic function for $Lambda$ is a rational function of $wp$ and $wp'$. More precisely, the even
  ones are rational functions of $wp$, and every $f$ is $R_1(wp) + wp' R_2(wp)$.
]

#proof[
  (Sketch.) $f = (f(z) + f(-z)) \/ 2 + wp' dot (f(z) - f(-z)) \/ (2 wp')$, and both fractions are even. For an even $g$,
  zeros and poles away from the half-periods come in pairs $plus.minus a$; the product of the factors
  $(wp - wp(a))^(plus.minus 1)$ has the same zeros and poles as $g$, so their quotient is elliptic without poles,
  hence constant.
]

// ============================================================
= The torus as a cubic curve

#theorem(title: "Embedding into the projective plane")[
  The map
  $ Phi : CC \/ Lambda -> PP^2, quad z |-> [wp(z) : wp'(z) : 1], quad 0 |-> [0 : 1 : 0], $
  is a biholomorphism onto the smooth cubic curve $E : y^2 = 4 x^3 - g_2 x - g_3$ (with its point at
  infinity).
]

#proof[
  (Sketch.) $Phi$ lands in $E$ by the differential equation. It is holomorphic at $0$ because
  $[wp : wp' : 1] = [wp \/ wp' : 1 : 1 \/ wp']$, and $wp \/ wp' tilde -z \/ 2$, $1 \/ wp' tilde -z^3 \/ 2$ are holomorphic and vanish at $0$. It is injective: if
  $wp(z) = wp(w)$ then $w = plus.minus z$ (order $2$), and $wp'$ distinguishes $z$ from $-z$ unless $z = -z$, i.e. $z$ is a
  half-period. It is surjective since $wp$ takes every value. Smoothness of $E$ is $Delta != 0$. A
  bijective holomorphic map of compact Riemann surfaces is a biholomorphism.
]

#theorem(title: "The group law is the chord law")[
  Under $Phi$, three points $z_1, z_2, z_3 in CC \/ Lambda$ satisfy $z_1 + z_2 + z_3 = 0$ if and only if $Phi(z_1), Phi(z_2), Phi(z_3)$
  lie on a line (counted with multiplicity).
]

#proof[
  A line $a x + b y + c = 0$ with $b != 0$ pulls back to the elliptic function $a wp + b wp' + c$, which has a triple
  pole at $0$ and no other poles. By Abel's theorem its three zeros sum to $0$ in $CC \/ Lambda$. Conversely,
  given $z_1, z_2$, the line through their images meets $E$ in a third point $z_3$ with $z_1 + z_2 + z_3 = 0$,
  which determines $z_3$. (Lines with $b = 0$ are vertical and pass through the point at infinity, $z_3 = 0$,
  and $z_2 = -z_1$.)
]

#fig("tor_cubic", [Real points of $E$ for two lattices. Left: square lattice, $g_3 = 0$,
  $Delta > 0$, two real components; the chord through $P$ and $Q$ meets $E$ again at $R$, and $P + Q$ is
  the reflection of $R$. Right: a rhombic lattice, $Delta < 0$, one real component.])

#essence[
  The torus is a group because it is a quotient of $(CC, +)$. The cubic curve is a group because
  of the chord construction. Abel's theorem says these are the same group, and the
  bridge is the fact that elliptic functions see the _sum_ of their zeros. In the other
  direction, the inverse of $Phi$ is the _elliptic integral_
  $ z = integral_(x)^infinity (dif t) / sqrt(4 t^3 - g_2 t - g_3), $
  which is multi-valued exactly up to the periods $Lambda$. Historically this is how tori were
  found: by inverting elliptic integrals, whose "multi-valuedness" is a lattice.
]

// ============================================================
= When are two tori the same?

#theorem(title: "Isomorphisms of tori, [KoM]")[
  $CC \/ Lambda$ and $CC \/ Lambda'$ are biholomorphic if and only if $Lambda' = alpha Lambda$ for some $alpha in CC^*$. Every holomorphic
  map $CC \/ Lambda -> CC \/ Lambda'$ sending $0$ to $0$ is induced by $z |-> alpha z$ with $alpha Lambda subset Lambda'$.
]

#proof[
  A holomorphic map $f$ lifts to $F : CC -> CC$ (since $CC$ is simply connected and $CC -> CC \/ Lambda'$ is a covering).
  For each $omega in Lambda$, $F(z + omega) - F(z) in Lambda'$ is continuous in $z$ and takes values in a discrete set,
  so it is constant. Hence $F'$ is $Lambda$-periodic and entire, so constant by Liouville, and $F(z) = alpha z + beta$.
]

Normalising $omega_1 = 1$ and choosing the orientation so that $tau = omega_2 \/ omega_1$ lies in the upper half-plane
$HH$, every torus is $E_tau = CC \/ (ZZ + tau ZZ)$, and a change of basis of the lattice acts on $tau$ by
$ tau |-> (a tau + b) / (c tau + d), quad mat(a, b; c, d) in SL_2(ZZ). $

#theorem(title: "Moduli of elliptic curves")[
  $E_tau tilde.equiv E_(tau')$ if and only if $tau' = gamma tau$ for some $gamma in SL_2(ZZ)$. Every orbit meets the closed region
  $ F = { tau in HH : |"Re" tau| <= 1 \/ 2, |tau| >= 1 } $
  and two points of $F$ are equivalent only if they lie on its boundary. The _$j$-invariant_
  $ j(tau) = 1728 g_2^3 / Delta $
  is holomorphic on $HH$, $SL_2(ZZ)$-invariant, and induces a bijection $HH \/ SL_2(ZZ) -> CC$.
]

#fig("tor_moduli", [The fundamental domain $F$ and its $SL_2(ZZ)$-translates. Each point of $F$
  is one isomorphism class of complex tori. The marked points $i$ (square lattice) and
  $rho = e^(2 pi i \/ 3)$ (hexagonal lattice) are the tori with extra automorphisms.], width: 90%)

#example(title: "Special tori")[
  Every torus has the automorphism $z |-> -z$. The square lattice $ZZ + i ZZ$ also has $z |-> i z$, and
  this forces $g_3 = 0$ (as $g_3(i Lambda) = i^(-6) g_3(Lambda) = -g_3(Lambda)$); here $j = 1728$. The hexagonal lattice
  $ZZ + rho ZZ$ has $z |-> rho z$, forcing $g_2 = 0$ and $j = 0$. Up to equivalence these are the only two points of $HH$
  with nontrivial stabiliser in $PSL_2(ZZ)$.
]

#essence[
  All tori are diffeomorphic, but their complex structures form a _one-dimensional
  complex family_, parametrised by the $j$-line. This is the first and simplest
  _moduli space_. Kodaira–Spencer theory explains the number $1$: first-order
  deformations of a compact complex manifold $X$ are classified by $H^1(X, Theta_X)$, the first
  cohomology of the holomorphic tangent sheaf. For a torus $Theta_X$ is trivial and
  $dim H^1(X, cal(O)) = 1$, so there is exactly one modulus. For a Riemann surface of genus
  $g >= 2$ the same computation (via Riemann–Roch) gives $3 g - 3$.
]

// ============================================================
= Higher-dimensional complex tori

A complex torus of dimension $n$ is $X = CC^n \/ Lambda$ with $Lambda tilde.equiv ZZ^(2n)$ spanning $CC^n$ over $RR$. In a suitable
basis its _period matrix_ (the $n times 2 n$ matrix of lattice generators) is $(I_n, Z)$ for some complex
$n times n$ matrix $Z$ with $det "Im" Z != 0$. As in dimension one, everything is translation-invariant,
holomorphic maps lift to affine maps, and $Theta_X$ is trivial, so
$ dim H^1(X, Theta_X) = n dot dim H^1(X, cal(O)) = n^2. $
Kodaira and Spencer showed that small deformations of a complex torus are again complex
tori, so the $n^2$ entries of $Z$ are honest local moduli [KoM].

#theorem(title: "Riemann conditions")[
  $X = CC^n \/ Lambda$ is projective (an _abelian variety_) if and only if there is a positive-definite
  Hermitian form $H$ on $CC^n$ whose imaginary part takes integer values on $Lambda times Lambda$. For a
  principal polarisation this means the period matrix can be taken as $(I_n, Z)$ with $Z$
  _symmetric_ and $"Im" Z$ _positive definite_.
]

#essence[
  Count parameters. All complex tori of dimension $n$: $n^2$. Principally polarised abelian
  varieties: symmetric $Z$, i.e. $n (n + 1) \/ 2$ (and other polarisations give countably many
  families of the same dimension). For $n = 1$ the two numbers agree, which is why every
  one-dimensional torus is a cubic curve. For $n >= 2$, $n(n + 1) \/ 2 < n^2$, so a generic complex torus is
  _not_ algebraic, and in fact has no nonconstant meromorphic functions at all. Dimension
  one is special: there, compactness alone forces algebraicity.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [Liouville's theorems], [boundary integrals over a period parallelogram cancel],
  [no elliptic function of order $1$], [residues sum to $0$],
  [Abel: $sum a_i - sum b_i in Lambda$], [$z$ is periodic up to periods, so $integral z f' \/ f$ is a lattice point],
  [$wp$ converges], [$sum |omega|^(-s) < infinity$ iff $s > 2$; subtract $1 \/ omega^2$],
  [$wp'^2 = 4 wp^3 - g_2 wp - g_3$], [difference is elliptic, pole-free and vanishes at $0$],
  [$Delta != 0$], [$wp - e_i$ has a double zero, so the $e_i$ are distinct],
  [torus $=$ cubic], [$z |-> [wp : wp' : 1]$ is bijective],
  [group law $=$ chord law], [Abel applied to $a wp + b wp' + c$],
  [isomorphisms are linear], [lift, $F'$ is periodic and entire],
  [moduli $=$ $HH \/ SL_2(ZZ)$], [change of lattice basis; $j$ separates orbits],
  [one modulus], [$dim H^1(X, Theta_X) = 1$],
  [generic $CC^n \/ Lambda$ not algebraic], [$n (n + 1) \/ 2 < n^2$ for $n >= 2$],
)

#references
