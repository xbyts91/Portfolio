#import "common.typ": *

#show: portfolio.with(
  "Meromorphic Functions",
  subtitle: "Complex Analysis II — singularities, residues and counting",
  author: "Leo",
  reference: [Kodaira, _Complex Analysis_, Ch. 2–3 · Ahlfors, Ch. 4–5],
)

= What this note is for

Holomorphic functions are rigid, so the interesting information is concentrated where
they _fail_ to be holomorphic. This note is about isolated singularities: there are
exactly three kinds, and they behave completely differently. Poles are tame enough that
a function with poles is "holomorphic with values in the Riemann sphere". Essential
singularities are wild, and their wildness is the subject of Picard's theorem (Note
III). Along the way, the residue theorem and the argument principle turn integrals into
_counting_ problems, and the Riemann sphere shows the first instance of a theme that runs
through all the notes: on a compact space, meromorphic functions are algebraic.

// ============================================================
= Three kinds of isolated singularity

Let $f$ be holomorphic on a punctured disc $D^*(a, r) = {0 < |z - a| < r}$.

#theorem(title: "Laurent expansion")[
  $f$ has a unique expansion
  $ f(z) = sum_(n = -infinity)^infinity c_n (z - a)^n, quad c_n = 1 / (2 pi i) integral_(|zeta - a| = rho) f(zeta) / (zeta - a)^(n+1) dif zeta, $
  converging locally uniformly on $D^*(a, r)$ (for any $0 < rho < r$). The part with $n < 0$ is the
  _principal part_.
]

#proof[
  Apply Cauchy's formula to the annulus $rho_1 < |zeta - a| < rho_2$: $f(z)$ is the difference of an
  integral over the outer circle and one over the inner circle. Expand $1 \/ (zeta - z)$ in powers of
  $(z - a) \/ (zeta - a)$ on the outer circle and of $(zeta - a) \/ (z - a)$ on the inner one, exactly as in
  the Taylor case.
]

#definition(title: "Classification")[
  The singularity at $a$ is
  + _removable_ if $c_n = 0$ for all $n < 0$;
  + a _pole of order $m$_ if $c_(-m) != 0$ and $c_n = 0$ for $n < -m$;
  + _essential_ if $c_n != 0$ for infinitely many $n < 0$.
]

The classification by coefficients is clean but not very useful in practice. The real
content is that each case has a _behavioural_ characterisation.

#theorem(title: "Behaviour near the singularity")[
  + (Riemann) $a$ is removable $<==>$ $f$ is bounded near $a$.
  + $a$ is a pole $<==>$ $|f(z)| -> infinity$ as $z -> a$.
  + (Casorati–Weierstrass) $a$ is essential $<==>$ for every $delta > 0$, $f(D^*(a, delta))$ is dense in $CC$.
]

#proof[
  (1) If $|f| <= M$ on $|z - a| = rho$, then $|c_n| <= M rho^(-n)$; for $n < 0$ let $rho -> 0$ to get $c_n = 0$.

  (2) If $a$ is a pole of order $m$, $f(z) = (z - a)^(-m) g(z)$ with $g$ holomorphic and $g(a) = c_(-m) != 0$,
  so $|f| -> infinity$. Conversely, if $|f| -> infinity$ then $1 \/ f$ is bounded near $a$, has a removable
  singularity with value $0$, and is not identically $0$; so $1 \/ f = (z - a)^m h$ with $h(a) != 0$ and $f$ has a
  pole of order $m$.

  (3) Suppose $f(D^*(a, delta))$ misses a disc $D(w, epsilon)$. Then $g = 1 \/ (f - w)$ is bounded by $1 \/ epsilon$,
  so has a removable singularity. Then $f = w + 1 \/ g$ has either a removable singularity (if
  $g(a) != 0$) or a pole (if $g(a) = 0$). So an essential singularity cannot miss any disc.
]

#fig("mero_singularities", [Phase portraits of the three kinds. A removable
  singularity is invisible. A pole of order $3$ looks like a zero of order $3$ with the
  colours reversed. Near an essential singularity every colour (argument) and every
  brightness band (modulus) appears in every neighbourhood.])

#essence[
  The three kinds correspond to three behaviours of $|f(z)|$ as $z -> a$: bounded, tending to
  $infinity$, or neither. There is no fourth option, because of rigidity: once $f$ avoids a
  neighbourhood of a single value $w$, the function $1 \/ (f - w)$ is bounded and the singularity
  is tamed. So "not removable and not a pole" forces $f$ to come close to _every_ value.
  Picard's great theorem upgrades "close to" to "equal to, infinitely often, with at most
  one exception".
]

#example(title: [$e^(1\/z)$])[
  $e^(1\/z) = sum_(n >= 0) z^(-n) \/ n!$ has infinitely many negative powers, so $0$ is essential.
  Along the positive real axis $e^(1\/z) -> infinity$, along the negative axis it tends to $0$, and
  along the imaginary axis it stays on the unit circle. For every $w != 0$, the equation
  $e^(1\/z) = w$ has the solutions $z_k = 1 \/ (log w + 2 pi i k)$, which accumulate at $0$. The value $0$ is
  never taken.
]

// ============================================================
= The Riemann sphere

A pole is a point where $f$ "takes the value $infinity$" in a perfectly regular way. To make
this precise, add a point $infinity$ to $CC$.

#definition(title: "Riemann sphere")[
  $Chat = CC union {infinity}$, with the two charts $z$ on $CC$ and $w = 1 \/ z$ on $Chat without {0}$. A
  function is holomorphic near $infinity$ if it is holomorphic in $w$ near $w = 0$. Via
  stereographic projection, $Chat$ is the unit sphere $S^2 subset RR^3$.
]

A meromorphic function $f$ on $U$ (holomorphic except for poles) is exactly the same thing
as a holomorphic map $f : U -> Chat$ that is not identically $infinity$: near a pole $a$, $1 \/ f$ is
holomorphic in the chart $w$ and vanishes at $a$. This is the right way to think about poles:
they are not singularities at all, only points that map to the point $infinity$ of the target.

#theorem(title: "Meromorphic functions on the sphere are rational")[
  Every meromorphic function on $Chat$ is a rational function $p(z) \/ q(z)$.
]

#proof[
  Poles are isolated and $Chat$ is compact, so there are finitely many: $a_1, dots, a_k in CC$, and
  possibly $infinity$. Let $P_j(z)$ be the principal part at $a_j$ (a polynomial in $1 \/ (z - a_j)$), and
  $P_infinity(z)$ the principal part at $infinity$ (a polynomial in $z$). Then
  $ g = f - sum_j P_j - P_infinity $
  is holomorphic on all of $Chat$, hence bounded (compactness), hence constant by Liouville.
  So $f$ is a constant plus a finite sum of rational functions.
]

#essence[
  On a _compact_ Riemann surface, a meromorphic function is determined, up to an additive
  constant, by its finitely many principal parts. That is why such functions are
  _algebraic_. On $Chat$ we get rational functions; on a torus (Note V) we will get
  polynomials in $wp$ and $wp'$. Compactness plus Liouville is the engine in both cases.
]

#remark[
  Two consequences used later. (i) An entire function with a pole at $infinity$ is a
  polynomial. So a _transcendental_ entire function (not a polynomial) has an _essential_
  singularity at $infinity$; this is how the little Picard theorem becomes a special case of
  the great one. (ii) The holomorphic automorphisms of $Chat$ are the Möbius maps
  $z |-> (a z + b) \/ (c z + d)$, since a degree-$1$ rational function is exactly a Möbius map.
]

// ============================================================
= Residues: integration becomes algebra

#definition(title: "Residue")[
  If $f$ has an isolated singularity at $a$, $Res_a f := c_(-1) = 1 / (2 pi i) integral_(|z - a| = rho) f dif z$.
]

The coefficient $c_(-1)$ is singled out because $(z - a)^n$ has a primitive for every $n != -1$,
so all other terms integrate to zero around a closed loop. Only the logarithmic term
$c_(-1) \/ (z - a)$ "remembers" the loop.

#theorem(title: "Residue theorem")[
  Let $f$ be holomorphic on $U$ except at isolated points, and let $gamma$ be a closed curve in $U$,
  avoiding the singularities and null-homologous in $U$. Then
  $ integral_gamma f dif z = 2 pi i sum_a n(gamma, a) Res_a f, $
  where $n(gamma, a) = 1 \/ (2 pi i) integral_gamma dif z \/ (z - a)$ is the winding number.
]

#proof[
  Subtract the principal parts at the (finitely many) singularities with $n(gamma, a) != 0$. The
  difference is holomorphic, so its integral vanishes by Cauchy. A principal part contributes
  $c_(-1) dot 2 pi i n(gamma, a)$.
]

#example(title: "A real integral")[
  $integral_(-infinity)^infinity dif x \/ (1 + x^2) = pi$. Close the segment $[-R, R]$ with the upper semicircle. The only
  pole inside is $i$, with residue $1 \/ (2 i)$, and the semicircle contributes $O(1 \/ R)$. So the
  integral is $2 pi i dot 1 \/ (2 i) = pi$. The real integral is computed by a single
  _algebraic_ number attached to a point the real line never visits.
]

// ============================================================
= Counting zeros: the argument principle

Apply the residue theorem to the _logarithmic derivative_ $f' \/ f$. Near a zero of order $m$,
$f = (z - a)^m g$ and $f' \/ f = m \/ (z - a) + g' \/ g$, so $Res_a (f' \/ f) = m$. At a pole of order $m$ the residue
is $-m$.

#theorem(title: "Argument principle")[
  If $f$ is meromorphic inside and on a simple closed curve $gamma$ (positively oriented) with no
  zeros or poles on $gamma$, then
  $ 1 / (2 pi i) integral_gamma f'(z) / f(z) dif z = Z - P = n(f compose gamma, 0), $
  where $Z$, $P$ are the numbers of zeros and poles inside $gamma$, counted with multiplicity.
]

The last equality is the change of variables $w = f(z)$: $integral_gamma f' \/ f dif z = integral_(f compose gamma) dif w \/ w$.

#fig("mero_argument", [Left: a function with three zeros inside the unit circle and a
  pole outside. Right: the image of the unit circle under $f$. It winds around $0$ exactly
  three times, once for each zero inside.])

#essence[
  $f' \/ f = (log f)'$, so integrating it around $gamma$ measures how much the _argument_ of $f$
  increases along $gamma$. The total increase is $2 pi$ times the winding number of the
  image curve around $0$. A zero adds a full turn, a pole subtracts one. So the number of
  zeros inside a curve is a _topological_ invariant of $f$ on the curve alone, and topological
  invariants do not change under small perturbations. That last remark is Rouché's
  theorem.
]

#theorem(title: "Rouché")[
  If $f, h$ are holomorphic inside and on $gamma$ and $|h| < |f|$ on $gamma$, then $f$ and $f + h$ have the
  same number of zeros inside $gamma$.
]

#proof[
  For $t in [0, 1]$, $|f + t h| >= |f| - |h| > 0$ on $gamma$, so the winding number of $(f + t h) compose gamma$
  around $0$ is defined and integer-valued, and depends continuously on $t$. Hence it is
  constant.
]

#fig("mero_rouche", [The "dog on a leash" picture. The man walks along $f(gamma)$ (here
  $z^5$, winding $5$ times), the dog along $(f + h)(gamma)$. The leash $h$ is always shorter than the
  man's distance to the lamppost $0$, so the dog winds around it the same number of
  times.], width: 55%)

#example(title: "Fundamental theorem of algebra, again")[
  For $p(z) = z^n + a_(n-1) z^(n-1) + dots + a_0$, on a circle of large radius $R$ we have
  $|p(z) - z^n| < |z^n|$. So $p$ has as many zeros in $D(0, R)$ as $z^n$, namely $n$.
]

Three consequences are used repeatedly:

#proposition(title: "Consequences of the argument principle")[
  + (Open mapping) A nonconstant holomorphic function on a connected open set is an open map.
    Near a point where $f - f(a)$ has a zero of order $m$, $f$ is $m$-to-$1$.
  + (Inverse function) If $f'(a) != 0$, $f$ is a biholomorphism near $a$.
  + (Hurwitz) If $f_n -> f$ locally uniformly on a connected open set, each $f_n$ has no zeros,
    and $f$ is not identically zero, then $f$ has no zeros. Likewise, a locally uniform limit of
    injective holomorphic functions is injective or constant.
]

#proof[
  (1) Let $f(a) = b$, with $f - b$ having a zero of order $m$ at $a$. Pick a small circle $gamma$ around $a$
  with $f != b$ on $gamma$, and let $delta = min_gamma |f - b|$. For $|w - b| < delta$, Rouché with $h = b - w$ shows
  $f - w$ has $m$ zeros inside $gamma$. So the image contains $D(b, delta)$.
  (3) If $f(a) = 0$ with $f equiv.not 0$, pick a circle $gamma$ around $a$ where $f != 0$. Then
  $integral_gamma f_n' \/ f_n -> integral_gamma f' \/ f != 0$, but the left side is $0$.
]

// ============================================================
= Prescribing poles and zeros on $CC$

On the compact sphere, a meromorphic function is pinned down by its principal parts. On
the non-compact plane, there is room for much more.

#theorem(title: "Mittag-Leffler, Weierstrass")[
  Let $a_1, a_2, dots$ be a sequence in $CC$ without accumulation point.
  + For any prescribed principal parts $P_k$ at $a_k$, there is a meromorphic function on $CC$ with
    exactly these principal parts.
  + For any prescribed multiplicities $m_k >= 1$, there is an entire function whose zeros are
    exactly the $a_k$ with multiplicities $m_k$.
]

The proofs subtract polynomial corrections (Mittag-Leffler) or multiply by
exponential convergence factors (Weierstrass) to make the infinite sum or product
converge. Two classical examples:
$ pi^2 / (sin^2 pi z) = sum_(n in ZZ) 1 / (z - n)^2, quad
  sin pi z = pi z product_(n = 1)^infinity (1 - z^2 / n^2). $
The first one is proved by observing that the difference of the two sides is entire,
periodic and bounded on a period strip, hence constant by Liouville, and then that the
constant is $0$ by letting $"Im" z -> infinity$. This is precisely the method that will produce
the Weierstrass $wp$ function in Note V.

#essence[
  On a non-compact surface like $CC$, local data (principal parts, zeros) can be prescribed
  freely. On a compact one, there are _obstructions_. On a compact Riemann surface the sum
  of all residues of a meromorphic $1$-form is zero (Stokes), so for instance there is no
  meromorphic function on a torus with a single simple pole. Measuring exactly which
  local data are allowed is the content of the Riemann–Roch theorem.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [removable singularity], [bounded $=>$ Laurent coefficients $c_n = 0$ for $n < 0$],
  [pole], [$|f| -> infinity$; $1 \/ f$ is holomorphic with a zero],
  [Casorati–Weierstrass], [if $f$ avoids a disc around $w$, $1 \/ (f - w)$ is bounded],
  [poles $=$ maps to $Chat$], [$1 \/ f$ is holomorphic in the chart at $infinity$],
  [meromorphic on $Chat$ $=>$ rational], [finitely many principal parts + Liouville],
  [residue theorem], [only $(z - a)^(-1)$ has no primitive],
  [argument principle], [$f' \/ f = (log f)'$ counts turns of $arg f$],
  [Rouché], [winding numbers are stable under small perturbations],
  [open mapping, Hurwitz], [Rouché applied locally],
  [Mittag-Leffler, Weierstrass], [non-compactness leaves room to prescribe local data],
)

#references
