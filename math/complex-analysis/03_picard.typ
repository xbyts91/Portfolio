#import "common.typ": *

#show: portfolio.with(
  "Picard's Theorems",
  subtitle: "Complex Analysis III — why an entire function can omit only one value",
  author: "Leo",
  reference: [Kodaira, _Complex Analysis_ · Ahlfors, Ch. 8],
)

= What this note is for

Liouville's theorem says that a nonconstant entire function is unbounded: its image
cannot miss a whole disc. Picard's little theorem says much more: the image can miss at
most _one point_. The exponential function shows that one is possible. Why not two?

The answer is not found by estimating $|f|$. It is geometric: $CC$ minus two points carries a
hyperbolic metric, and holomorphic maps cannot stretch hyperbolic distances. This note
explains that idea, proves both Picard theorems, and shows why the number "two" is really
the statement that the sphere minus _three_ points is hyperbolic.

#theorem(title: "Little Picard")[
  A nonconstant entire function takes every complex value, with at most one exception.
]

#theorem(title: "Great Picard")[
  If $f$ has an essential singularity at $a$, then in every punctured neighbourhood of $a$, $f$
  takes every complex value infinitely often, with at most one exception.
]

#example(title: "The exceptions really happen")[
  $e^z$ omits $0$ and takes every other value infinitely often (at $log w + 2 pi i k$).
  $e^(1\/z)$ omits $0$ near its essential singularity. $sin z$ omits nothing. A meromorphic
  function can omit _two_ values: $tan z = (e^(2 i z) - 1) \/ (i (e^(2 i z) + 1))$ never equals $plus.minus i$. Counting $infinity$ as a
  value, meromorphic functions on $CC$ omit at most two points of $Chat$, and entire functions
  already omit $infinity$, so they can omit only one more.
]

#fig("pic_preimages", [Left: the solutions of $e^(1\/z) = w$ for three values of $w$. They
  pile up at the essential singularity $0$, as the great Picard theorem predicts. Right: in
  any neighbourhood of $0$, the phase portrait of $e^(1\/z)$ shows every colour and every
  brightness band.])

// ============================================================
= The geometric idea: Schwarz–Pick

== The Schwarz lemma

#lemma(title: "Schwarz")[
  If $f : DD -> DD$ is holomorphic and $f(0) = 0$, then $|f(z)| <= |z|$ and $|f'(0)| <= 1$. Equality in
  either place (at some $z != 0$) forces $f(z) = e^(i theta) z$.
]

#proof[
  $g(z) = f(z) \/ z$ has a removable singularity at $0$ with $g(0) = f'(0)$. On $|z| = r < 1$ we have
  $|g| <= 1 \/ r$, so by the maximum principle $|g| <= 1 \/ r$ on $|z| <= r$. Let $r -> 1$: $|g| <= 1$. If
  $|g| = 1$ at an interior point, $g$ is a unimodular constant.
]

The Schwarz lemma looks like a technical estimate, but it has a geometric meaning.
Compose with automorphisms of the disc, $z |-> (z - a) \/ (1 - overline(a) z)$, to move any point to
$0$. The result is:

#theorem(title: "Schwarz–Pick")[
  Equip $DD$ with the _Poincaré metric_ $rho_DD = (2 |dif z|) / (1 - |z|^2)$ (Gaussian curvature $-1$). Every
  holomorphic map $f : DD -> DD$ satisfies $f^* rho_DD <= rho_DD$, i.e.
  $ (2 |f'(z)|) / (1 - |f(z)|^2) <= 2 / (1 - |z|^2). $
  So $f$ does not increase hyperbolic distances, and automorphisms are isometries.
]

The upper half-plane $HH$ is biholomorphic to $DD$ via $tau |-> (tau - i) \/ (tau + i)$, and the metric becomes
$rho_HH = |dif tau| \/ "Im" tau$.

== Liouville, reproved

Here is Liouville's theorem as a statement about metrics. Let $f : CC -> DD$ be holomorphic. Restrict
it to the disc $D_R = D(0, R)$. The Poincaré metric of $D_R$ is $rho_R = 2 R |dif z| \/ (R^2 - |z|^2)$, which
tends to $0$ at every point as $R -> infinity$. Schwarz–Pick (for the map $D_R -> DD$) gives
$ f^* rho_DD <= rho_R --> 0, $
so $f'(z) = 0$ everywhere.

#essence[
  The plane is "infinitely large" from the point of view of hyperbolic geometry: the
  hyperbolic metrics of larger and larger discs inside it shrink to zero. A holomorphic map
  from $CC$ into any target that carries a hyperbolic metric (one that holomorphic maps
  cannot stretch) must therefore collapse every tangent vector to zero. Liouville is the
  case "target $= DD$". Little Picard is the case "target $= CC without {0, 1}$". All the work is in
  showing that $CC without {0, 1}$ _is_ hyperbolic.
]

// ============================================================
= $CC$ minus two points is hyperbolic

#theorem(title: [The modular function $lambda$, [Ah, Ch. 8]])[
  There is a holomorphic map $lambda : HH -> CC without {0, 1}$ which is a _covering map_. It is invariant
  under the congruence group $Gamma(2) = { gamma in SL_2(ZZ) : gamma equiv I med (mod 2) }$, and
  $Gamma(2) \/ {plus.minus I}$ acts on $HH$ as its group of deck transformations. Explicitly,
  $ lambda(tau) = theta_2(tau)^4 / theta_3(tau)^4, quad theta_2 = sum_(n in ZZ) q^((n + 1\/2)^2), quad theta_3 = sum_(n in ZZ) q^(n^2), quad q = e^(pi i tau). $
]

A fundamental domain is the union of the two ideal triangles with vertices
$(0, 1, infinity)$ and $(-1, 0, infinity)$. $lambda$ maps the first triangle conformally onto one half-plane
and the second onto the other, the three vertices going to $0, 1, infinity$. The translates of
these triangles under $Gamma(2)$ tile $HH$.

#fig("pic_farey", [The tiling of $HH$ by ideal triangles (the Farey tessellation). The two
  shaded triangles form a fundamental domain for $Gamma(2)$; $lambda$ wraps each $Gamma(2)$-translate of
  their union once around $CC without {0, 1}$. The infinitely many cusps at the rationals are the
  reason the covering is infinite-sheeted: $pi_1(CC without {0, 1})$ is a free group on two
  generators.])

#remark[
  The function $lambda$ comes from elliptic curves (Note V). For the lattice $ZZ + tau ZZ$, the
  Weierstrass function has three distinct half-period values $e_1, e_2, e_3$, and $lambda(tau)$ is their
  cross-ratio with $infinity$ (for a suitable ordering). A cross-ratio of four distinct points never
  equals $0$, $1$ or $infinity$. So the fact that $lambda$ omits $0$ and $1$ is the fact that a smooth cubic has three
  distinct roots. Picard's theorem and the theory of complex tori are the same mathematics.
]

Push the Poincaré metric of $HH$ forward by $lambda$. Because deck transformations are hyperbolic
isometries, the result is a well-defined complete metric of curvature $-1$ on
$CC without {0, 1}$, and every holomorphic map into $CC without {0, 1}$ is a contraction for it (lift locally
and apply Schwarz–Pick on $HH$).

// ============================================================
= Proof of the little Picard theorem

#proof[
  Suppose $f$ is entire and omits two values $a != b$. Replacing $f$ by $(f - a) \/ (b - a)$, we may
  assume it omits $0$ and $1$, so $f : CC -> CC without {0, 1}$.

  Since $CC$ is simply connected and $lambda$ is a covering map, $f$ lifts: there is a continuous
  $F : CC -> HH$ with $lambda compose F = f$. Because $lambda$ is a local biholomorphism, $F$ is holomorphic.

  Then $phi compose F$, with $phi(tau) = (tau - i) \/ (tau + i)$, is an entire function with values in the unit disc.
  By Liouville it is constant, so $F$ and $f = lambda compose F$ are constant.
]

#essence[
  The proof is two lines once $lambda$ exists, and both lines are about _topology and
  geometry_, not estimates. Lift the map to the universal cover. The universal cover of
  $CC without {0, 1}$ is a disc. A map from $CC$ to a disc is constant. With one point removed,
  the universal cover of $CC without {0}$ is $CC$ (via $exp$), and maps $CC -> CC$ need not be constant. That is the
  entire difference between "omits one value" and "omits two values".
]

#table(
  columns: (auto, auto, auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Surface*], [*Points removed from $Chat$*], [*Universal cover*], [*Entire maps into it*],
  [$Chat$], [$0$], [$Chat$], [all meromorphic functions on $CC$],
  [$CC$], [$1$], [$CC$], [all entire functions],
  [$CC without {0}$], [$2$], [$CC$ (via $exp$)], [$e^(g(z))$, $g$ entire],
  [$CC without {0, 1}$], [$3$], [$DD$], [only constants (Picard)],
)

The table is the uniformisation theorem (Note IV) in miniature. A domain in $Chat$ is
hyperbolic exactly when its complement has at least three points; equivalently, when
its Euler characteristic is negative.

// ============================================================
= Normal families and the great Picard theorem

The great theorem is local, so it cannot be proved by lifting a map from all of $CC$. It
needs a compactness argument instead.

#definition(title: "Normal family")[
  A family $cal(F)$ of holomorphic functions on $U$ is _normal_ if every sequence in $cal(F)$ has a
  subsequence that converges locally uniformly on $U$, either to a holomorphic function or to
  the constant $infinity$.
]

#theorem(title: "Montel's fundamental normality test")[
  The family of all holomorphic functions on $U$ that omit two fixed values $a, b$ is normal.
]

#proof[
  (Sketch.) Normalise $a = 0$, $b = 1$, and work on a disc. Lift each $f_n$ through $lambda$ to $F_n : D -> HH$ and
  compose with $phi$: the functions $phi compose F_n$ are bounded by $1$, so by the basic Montel theorem
  (Cauchy estimates + Arzelà–Ascoli) a subsequence converges locally uniformly to some $g$
  with $|g| <= 1$. If $|g| < 1$, then $f_n -> lambda compose phi^(-1) compose g$. If $|g| = 1$ somewhere, $g$ is a unimodular
  constant, so the $F_n$ run off to a cusp of the tiling. Choosing the lifts so that $F_n(z_0)$ lies in
  a fixed fundamental region, the cusp is one of $0, 1, infinity$, and correspondingly $f_n -> 0$, $1$ or $infinity$
  locally uniformly. See [Ah, Ch. 8] for the details.
]

#essence[
  The hyperbolic metric does the work again. Maps into a hyperbolic target are
  uniformly Lipschitz (Schwarz–Pick), and uniformly Lipschitz maps form a compact family
  (Arzelà–Ascoli). Omitting two values is a _compactness_ condition.
]

We can now prove the great theorem.

#proof[
  Suppose $f$ is holomorphic on $D^*(0, 1)$ and omits two
  values, which we normalise to $0$ and $1$. We show that $0$ is not an essential singularity.

  Define $f_n(z) = f(z \/ 2^n)$ on the fixed annulus $A = {1\/2 < |z| < 2}$. Each $f_n$ omits $0$ and $1$, so by
  Montel a subsequence $f_(n_k)$ converges locally uniformly on $A$.

  _Case 1: $f_(n_k) -> g$ holomorphic._ Then $|f_(n_k)| <= M$ on the circle $|z| = 1$ for all large $k$, i.e.
  $|f| <= M$ on the circles $|z| = 2^(-n_k)$. By the maximum principle on each annulus between
  consecutive circles, $|f| <= M$ on a whole punctured disc. So the singularity is removable.

  _Case 2: $f_(n_k) -> infinity$._ Apply Case 1 to $1 \/ f$, which is holomorphic (as $f != 0$) and omits $0$ and $1$.
  It tends to $0$ on the circles, so $1 \/ f$ extends holomorphically with value $0$, and $f$ has a pole.

  Either way the singularity is not essential. Hence at an essential singularity $f$ cannot
  omit two values in any punctured disc. If it took some value $w$ (other than the one
  possible exception) only finitely often, then on a smaller punctured disc it would omit
  both $w$ and the exception, a contradiction. So every non-exceptional value is taken
  infinitely often.
]

#fig("pic_montel", [The rescaling in the proof, for $f(z) = e^(1\/z)$ (which omits only one
  value). The functions $f_n(z) = f(z \/ 2^n) = e^(2^n \/ z)$ are drawn on the same window; dashed circles mark
  the annulus $A$. As $n$ grows the picture on $A$ gets wilder and has no limit. If $f$ omitted
  _two_ values, Montel's theorem would rule this out.])

#example(title: "Transcendental entire functions")[
  If $f$ is entire and not a polynomial, then $g(z) = f(1 \/ z)$ has an essential singularity at
  $0$ (Note II). By the great Picard theorem, $f$ takes every value infinitely often with at most
  one exception. So, for instance, $z e^z = w$ has infinitely many solutions for every
  $w != 0$, and $e^z = p(z)$ has infinitely many solutions for every nonzero polynomial $p$ (apply the
  theorem to $e^z \/ p(z)$ near $infinity$, which can omit only the value $0$).
]

#remark[
  Quantitative versions exist and are proved by the same hyperbolic reasoning.
  _Landau_: if $f(z) = a_0 + a_1 z + dots$ is holomorphic on $D(0, R)$, omits $0$ and $1$, and $a_1 != 0$, then
  $R <= L(a_0, a_1)$ for a constant depending only on $a_0, a_1$. _Schottky_: such an $f$ satisfies
  $|f(z)| <= C(|a_0|, |z| \/ R)$. Letting $R -> infinity$ in Landau's theorem gives little Picard again.
]

#pitfall[
  "Omits a value" means "never takes it", not "takes it only finitely often". Little Picard
  is about the _image_, great Picard about _how often_. A polynomial of degree $n$ takes every
  value exactly $n$ times (counted with multiplicity), and it is not a counterexample to
  "infinitely often", because a polynomial has a pole, not an essential singularity, at
  $infinity$.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [Schwarz lemma], [maximum principle applied to $f(z) \/ z$],
  [Schwarz–Pick], [holomorphic maps contract the Poincaré metric],
  [Liouville], [hyperbolic metrics of large discs shrink to $0$],
  [$CC without {0, 1}$ hyperbolic], [its universal cover is $HH$, via the modular function $lambda$],
  [little Picard], [lift $CC -> CC without {0, 1}$ to $CC -> HH$, then Liouville],
  [why "two"], [$Chat$ minus $>= 3$ points is hyperbolic; minus $<= 2$ is not],
  [Montel's test], [maps into a hyperbolic surface are equi-Lipschitz],
  [great Picard], [rescale $f(z \/ 2^n)$ on an annulus; normality forces removable or pole],
)

#references
