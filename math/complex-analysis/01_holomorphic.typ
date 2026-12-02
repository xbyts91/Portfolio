#import "common.typ": *

#show: portfolio.with(
  "Holomorphic Functions",
  subtitle: "Complex Analysis I — why one derivative gives you everything",
  author: "Leo",
  reference: [Kodaira, _Complex Analysis_, Ch. 1–2 · Ahlfors, Ch. 2–4],
)

= What this note is for

In real analysis a function can be differentiable once and not twice, smooth but not
analytic, and equal to zero on an interval without being zero everywhere. None of this
happens for complex-differentiable functions. One complex derivative forces infinitely
many, forces a convergent power series, and makes the function on a small disc
determine it on its whole domain. This note tries to explain _why_ complex
differentiability is so much stronger than real differentiability, and how that one
fact turns into the rigidity theorems (identity theorem, maximum principle, Liouville)
that the rest of the notes rely on.

#definition(title: "Holomorphic function")[
  Let $U subset CC$ be open. A function $f : U -> CC$ is _holomorphic_ on $U$ if the limit
  $ f'(z_0) = lim_(h -> 0, thin h in CC) (f(z_0 + h) - f(z_0)) / h $
  exists for every $z_0 in U$. A function holomorphic on all of $CC$ is called _entire_.
]

The only difference from the real definition is that $h$ may approach $0$ from every
direction in the plane, and the limit must be the same. That single requirement is the
source of everything below.

== How to read the pictures

Most figures are _phase portraits_. A point $z$ is coloured by the argument of $f(z)$
(red $= $ positive real, then yellow, green, cyan, blue, magenta going
counter-clockwise), and the brightness jumps each time $|f(z)|$ doubles. So:
- a zero of order $n$ is a point around which the colours run through the rainbow $n$
  times _counter-clockwise_, with brightness bands shrinking into it;
- a pole of order $n$ looks the same but the colours run _clockwise_;
- where $f$ is holomorphic and nonzero, the picture is locally a smooth, unremarkable
  colour field.

// ============================================================
= Complex differentiability is a geometric condition

== The Cauchy–Riemann equations

Write $z = x + i y$ and $f = u + i v$. Letting $h -> 0$ along the real axis and along the
imaginary axis gives two expressions for $f'(z_0)$:
$ f'(z_0) = u_x + i v_x = (u_y + i v_y) / i = v_y - i u_y. $
Equating them gives the _Cauchy–Riemann equations_
$ u_x = v_y, quad u_y = - v_x. $

#proposition(title: "Holomorphic = real-differentiable + Cauchy–Riemann")[
  $f = u + i v$ is complex differentiable at $z_0$ if and only if it is real
  differentiable there (as a map $RR^2 -> RR^2$) and its Jacobian matrix has the form
  $ D f(z_0) = mat(a, -b; b, a), quad a + i b = f'(z_0). $
  Equivalently, with $partial / (partial zb) = 1/2 (partial_x + i partial_y)$, the condition is
  $ (partial f) / (partial zb) = 0. $
]

#proof[
  Complex differentiability says $f(z_0 + h) = f(z_0) + c h + o(|h|)$ for some $c in CC$. This is
  real differentiability with derivative the real-linear map $h |-> c h$. Multiplication by
  $c = a + i b$ acting on $h = s + i t$ gives $(a s - b t) + i (b s + a t)$, whose matrix is the
  one displayed. Conversely, a real-linear map with that matrix _is_ multiplication by
  $a + i b$. The last formulation is the same statement written in the coordinates
  $z, zb$: a real-linear map $h |-> alpha h + beta overline(h)$ is complex-linear iff $beta = 0$.
]

#essence[
  A general real-linear map of the plane has four free parameters. A complex-linear
  one has two: it is _multiplication by a complex number_, i.e. a rotation followed by a
  scaling. So a holomorphic function is a map that, infinitesimally, only rotates and
  scales. It cannot shear, it cannot stretch more in one direction than another, and it
  cannot reflect. When $f'(z_0) != 0$ it preserves angles and orientation at $z_0$: it is
  _conformal_.
]

#fig("holo_conformal", [A square grid and its images under $z^2$ and $e^z$. Curves are
  bent, but every crossing stays a right angle: the derivative at each point is a
  rotation-and-scaling.])

#remark[
  The real and imaginary parts of a holomorphic function are _harmonic_:
  $u_(x x) + u_(y y) = v_(y x) - v_(x y) = 0$ (assuming $C^2$, which we will prove is automatic).
  So the theory of holomorphic functions is, among other things, the theory of
  two-dimensional potentials. Many "miracles" below (mean value property, maximum
  principle) are already true for harmonic functions.
]

#pitfall[
  "$f$ has partial derivatives satisfying Cauchy–Riemann at a point" does _not_ imply
  complex differentiability there: $f(z) = sqrt(|x y|)$ satisfies $u_x = v_y = 0 = u_y = -v_x$ at
  $0$ but is not real differentiable there. Real differentiability (or continuity of the
  partials on an open set) is part of the hypothesis.
]

// ============================================================
= Cauchy's theorem: integration sees only topology

#theorem(title: "Cauchy's integral theorem, [Ko], [Ah]")[
  Let $U$ be open, $f$ holomorphic on $U$, and $gamma$ a closed piecewise-$C^1$ curve in $U$
  that is null-homotopic in $U$. Then
  $ integral_gamma f(z) dif z = 0. $
]

#proof[
  (Sketch.) If $f$ is $C^1$, write $f dif z = (u + i v)(dif x + i dif y)$ and apply Green's theorem on
  the region enclosed by a simple $gamma$:
  $ integral_gamma f dif z = integral.double ( i (partial f)/(partial x) - (partial f)/(partial y) ) dif x dif y
    = 2 i integral.double (partial f) / (partial zb) dif x dif y = 0. $
  Goursat's proof removes the $C^1$ assumption: subdivide a triangle into four, pick the
  piece where the integral is largest, iterate, and use $f(z) = f(z_0) + f'(z_0)(z - z_0) + o(|z - z_0|)$
  at the limit point; the error is $o(4^(-n)) dot 4^n -> 0$. A homotopy argument then extends
  the statement from triangles to all null-homotopic curves.
]

#intuition[
  The integrand $f(z) dif z$ is a _closed_ $1$-form: its exterior derivative is
  $(partial f) / (partial zb) dif zb and dif z = 0$. Integrals of closed forms do not change when
  the curve is deformed. So integrals of holomorphic functions see only the _topology_
  of the curve relative to the singularities, never its exact shape. This is why residues
  (the next note) and winding numbers are the only data that can appear.
]

== The Cauchy integral formula

#theorem(title: "Cauchy's integral formula")[
  If $f$ is holomorphic on a neighbourhood of the closed disc $overline(D)(a, r)$, then for
  $|z - a| < r$
  $ f(z) = 1 / (2 pi i) integral_(|zeta - a| = r) f(zeta) / (zeta - z) dif zeta. $
]

#proof[
  The function $g(zeta) = (f(zeta) - f(z)) \/ (zeta - z)$ is holomorphic on the disc minus $z$
  and bounded near $z$, so Cauchy's theorem (applied to a keyhole contour, or after
  removing the singularity) gives $integral g dif zeta = 0$. Hence
  $integral f(zeta) \/ (zeta - z) dif zeta = f(z) integral dif zeta \/ (zeta - z) = 2 pi i f(z)$.
]

Taking $z = a$ and $zeta = a + r e^(i t)$ gives the _mean value property_
$ f(a) = 1 / (2 pi) integral_0^(2 pi) f(a + r e^(i t)) dif t. $

#essence[
  The values of $f$ _inside_ a disc are determined by the values on its _boundary_, by an
  explicit averaging formula. The kernel $1 \/ (zeta - z)$ is itself holomorphic in $z$, so
  everything you can do to the kernel (differentiate it, expand it in a power series) you
  can do to $f$. Regularity is inherited from the kernel, not earned by $f$.
]

== Holomorphic implies analytic

#theorem(title: "Taylor expansion")[
  If $f$ is holomorphic on $D(a, R)$, then $f$ is infinitely complex differentiable and
  $ f(z) = sum_(n = 0)^infinity c_n (z - a)^n, quad c_n = f^((n))(a) / n! = 1 / (2 pi i) integral_(|zeta - a| = r) f(zeta) / (zeta - a)^(n+1) dif zeta, $
  with the series converging on all of $D(a, R)$ ($0 < r < R$).
]

#proof[
  For $|z - a| < r < R$ expand the kernel as a geometric series:
  $ 1 / (zeta - z) = 1 / ((zeta - a) - (z - a)) = sum_(n >= 0) (z - a)^n / (zeta - a)^(n+1), $
  which converges uniformly for $|zeta - a| = r$ because $|z - a| \/ r < 1$. Substitute into
  Cauchy's formula and integrate term by term. Since $r < R$ was arbitrary, the series
  converges on the whole disc.
]

The proof shows something sharper than "analytic": the power series at $a$ converges on
the largest disc around $a$ on which $f$ is holomorphic. The radius of convergence is the
distance to the nearest singularity, _including singularities off the real line_.

#fig("holo_taylor", [Left: the Taylor series of $1 \/ (1 + x^2)$ at $0$ diverges for $|x| > 1$,
  although the function is perfectly smooth on $RR$. Right: the reason is invisible on
  the real line. In $CC$ the function has poles at $plus.minus i$, at distance $1$ from the
  origin.])

#example(title: "Why real analysis cannot see the radius")[
  $1 \/ (1 + x^2) = sum (-1)^k x^(2 k)$ has radius $1$, while $e^(-1\/x^2)$ (extended by $0$) is
  $C^infinity$ on $RR$ with all derivatives $0$ at $0$, so its Taylor series is $0$ and represents it
  nowhere. In $CC$ both phenomena are explained at once: $1 \/ (1 + z^2)$ has poles at
  $plus.minus i$, and $e^(-1\/z^2)$ has an essential singularity at $0$ (it is unbounded along
  the imaginary axis). Real-analytic questions often have complex answers.
]

#remark[
  Cauchy's estimates follow directly from the coefficient formula: if $|f| <= M$ on
  $|zeta - a| = r$, then
  $ |f^((n))(a)| <= n! M / r^n. $
  A bound on the _values_ of $f$ on a circle controls _all derivatives_ at the centre. There is
  nothing like this for real $C^infinity$ functions ($sin(n x)$ is bounded by $1$, with
  derivative $n$).
]

// ============================================================
= Rigidity

From here on, everything is a consequence of "holomorphic $=>$ locally a convergent power
series" plus Cauchy's estimates.

== The identity theorem

#theorem(title: "Identity theorem")[
  Let $U$ be a _connected_ open set and $f, g$ holomorphic on $U$. If $f = g$ on a set with an
  accumulation point in $U$, then $f = g$ on all of $U$.
]

#proof[
  Put $h = f - g$ and let $A$ be the set of points of $U$ at which all derivatives of $h$ vanish.
  $A$ is closed (intersection of the closed sets $h^((n))^(-1)(0)$). $A$ is open: at $a in A$ the
  Taylor series of $h$ is zero, and it converges to $h$ on a disc. It remains to show
  $A != emptyset$. Let $a$ be the accumulation point of zeros. If some $h^((n))(a) != 0$, take the
  smallest such $n$: then $h(z) = (z - a)^n k(z)$ with $k(a) != 0$, so $h$ has no zeros in a
  punctured neighbourhood of $a$, a contradiction. So $a in A$, and $A = U$ by connectedness.
]

#essence[
  Zeros of a nonzero holomorphic function are _isolated_, because near a zero the function
  looks like $c (z - a)^n$. So a holomorphic function cannot "switch off" on a region and stay
  holomorphic. There are no holomorphic bump functions, no partitions of unity, and no
  way to modify a holomorphic function locally. This is the fundamental difference from
  the smooth category, and it is why holomorphic objects are classified by _global_ data.
]

#pitfall[
  Connectedness is essential: on $U = D(0, 1) union D(3, 1)$ the function equal to $0$ on one
  disc and $1$ on the other is holomorphic. And the accumulation point must lie _inside_
  $U$: $sin(1 \/ z)$ vanishes at $1 \/ (n pi) -> 0$, but $0 in.not U = CC without {0}$.
]

== The maximum modulus principle

#theorem(title: "Maximum modulus principle")[
  If $U$ is a connected open set, $f$ is holomorphic on $U$, and $|f|$ has a local maximum at a
  point of $U$, then $f$ is constant. Consequently, if $U$ is bounded and $f$ is continuous on
  $overline(U)$, then $max_(overline(U)) |f|$ is attained on $partial U$.
]

#proof[
  Let $|f|$ have a local maximum at $a$. By the mean value property for every small $r$,
  $ |f(a)| <= 1 / (2 pi) integral_0^(2 pi) |f(a + r e^(i t))| dif t <= |f(a)|, $
  so equality holds and $|f| = |f(a)|$ on every small circle, i.e. on a disc. A holomorphic
  function of constant modulus on a disc is constant (by Cauchy–Riemann, or because it is
  an open map; see the next note). By the identity theorem $f$ is constant on $U$.
]

#fig("holo_phase", [Left: a phase portrait with a simple zero, a double zero and a pole.
  Right: $|e^z + 0.6 z^3|$ on the closed unit disc. The maximum (star) is on the boundary,
  as it must be.])

#intuition[
  $f(a)$ is the average of $f$ on any circle around $a$. An average cannot be strictly larger
  in modulus than every value being averaged, unless all the values point in the same
  direction with the same size. Holomorphic functions have no peaks; their graphs (of
  $|f|$) are saddles everywhere except at zeros.
]

== Liouville's theorem

#theorem(title: "Liouville")[
  A bounded entire function is constant.
]

#proof[
  If $|f| <= M$ on $CC$, Cauchy's estimate on the circle of radius $r$ around any point $a$ gives
  $|f'(a)| <= M \/ r$. Let $r -> infinity$: $f' equiv 0$.
]

#example(title: "Fundamental theorem of algebra")[
  If a polynomial $p$ of degree $n >= 1$ had no zero, $1 \/ p$ would be entire, and bounded
  because $|p(z)| -> infinity$ as $|z| -> infinity$. By Liouville $1 \/ p$ would be constant, which is
  absurd.
]

#essence[
  Liouville is the statement "$CC$ is too big for bounded holomorphic functions". On a disc of
  radius $r$, a function bounded by $M$ can have derivative up to $M \/ r$. On $CC$ we can take
  $r = infinity$. The same idea, with "bounded" replaced by "omits two values", is Picard's
  theorem (Note III), and the right language for it is the geometry of the target, not the
  size of the function.
]

// ============================================================
= Limits of holomorphic functions

#theorem(title: "Weierstrass")[
  If $f_n$ are holomorphic on $U$ and $f_n -> f$ locally uniformly, then $f$ is holomorphic and
  $f_n^((k)) -> f^((k))$ locally uniformly for every $k$.
]

#proof[
  Holomorphy is equivalent (Morera) to $integral_(partial T) f dif z = 0$ for all small triangles $T$,
  and this passes to uniform limits. Convergence of derivatives follows from the Cauchy
  formula $f^((k))(z) = k! \/ (2 pi i) integral f(zeta) (zeta - z)^(-k-1) dif zeta$, which is continuous in $f$
  for the uniform norm on a slightly larger circle.
]

This is false for real functions in the strongest possible way: every continuous
function on $[0, 1]$ is a uniform limit of polynomials (Weierstrass approximation). In
the complex world, uniform convergence _preserves_ the structure. Together with
Cauchy's estimates it gives _Montel's theorem_: a family of holomorphic functions that
is locally uniformly bounded has a locally uniformly convergent subsequence. Montel's
theorem is the compactness principle behind the Riemann mapping theorem and the great
Picard theorem.

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [Cauchy–Riemann], [the derivative is multiplication by a complex number],
  [conformality], [rotation + scaling preserves angles],
  [Cauchy's theorem], [$f dif z$ is a closed form: integrals see only topology],
  [Cauchy's formula], [boundary values determine interior values],
  [holomorphic $=>$ analytic], [expand the Cauchy kernel as a geometric series],
  [radius of convergence], [distance to the nearest _complex_ singularity],
  [identity theorem], [zeros are isolated: $f approx c (z - a)^n$],
  [maximum principle], [$f(a)$ is an average over circles],
  [Liouville], [Cauchy's estimate with $r -> infinity$],
  [Weierstrass, Montel], [Cauchy's formula is continuous under uniform limits],
)

#references
