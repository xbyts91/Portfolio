#import "common.typ": *

#show: portfolio.with(
  "Riemann Surfaces",
  subtitle: "Complex Analysis IV — from multi-valued functions to compact complex manifolds",
  author: "Leo",
  reference: [Kodaira, _Complex Analysis_, analytic continuation · _Complex Manifolds_, Ch. 2 · Forster, Ch. 1],
)

= What this note is for

$sqrt(z)$ and $log z$ are not functions on $CC$: going once around the origin changes their value.
The classical response is to cut the plane and choose a branch. Riemann's response was
better: the function is fine, it is the _domain_ that is wrong. Build the surface on which
the function naturally lives, and it becomes single-valued and holomorphic.

This note explains that idea (analytic continuation and monodromy), defines Riemann
surfaces and complex manifolds, and shows how compactness turns analysis into algebra
and topology: holomorphic functions are constant, maps have a degree, and the genus can be
computed by counting branch points. It ends with the uniformisation theorem and a first
look at compact complex manifolds of higher dimension, where tori (Note V) are the
basic examples.

// ============================================================
= Analytic continuation and monodromy

A _function element_ is a pair $(f, D)$ with $D$ a disc and $f$ holomorphic on $D$. Two elements
$(f_1, D_1)$, $(f_2, D_2)$ with $D_1 inter D_2 != emptyset$ are _direct continuations_ of each other if $f_1 = f_2$ on
$D_1 inter D_2$. By the identity theorem a direct continuation is unique if it exists.

Given a curve $gamma : [0, 1] -> CC$, a _continuation along $gamma$_ is a chain of elements
$(f_0, D_0), dots, (f_n, D_n)$ whose discs cover $gamma$ in order, each a direct continuation of the
previous one. It is unique when it exists. The problem is that continuation along a
_closed_ curve can return a different function.

#fig("rs_sheets", [The surfaces on which $sqrt(z)$ and $log z$ become single-valued, drawn as
  graphs of $"Re" sqrt(z)$ and $"Im" log z$ over the plane. Going once around the origin moves you to
  the other sheet of $sqrt(z)$ (twice brings you back) and to the next floor of the helicoid
  of $log z$ (you never come back).])

#theorem(title: "Monodromy theorem, [Ko]")[
  Let $gamma_0, gamma_1$ be curves from $a$ to $b$ in a domain $U$ that are homotopic in $U$ with fixed
  endpoints. If a function element at $a$ can be continued along every curve of the homotopy,
  then the continuations along $gamma_0$ and $gamma_1$ agree at $b$. In particular, if $U$ is simply
  connected and continuation is possible along every curve, it defines a single-valued
  holomorphic function on $U$.
]

#proof[
  (Sketch.) For nearby curves in the homotopy, the chains of discs can be chosen to overlap,
  and by uniqueness of direct continuation the end results agree. A compactness
  argument on $[0, 1]$ (the homotopy parameter) propagates this from $gamma_0$ to $gamma_1$.
]

#fig("rs_monodromy", [Continuing $w = sqrt(z (z - 1)(z - 2))$ along a closed loop. Around one
  branch point the square root returns with the opposite sign. Around two branch points
  the two sign changes cancel, and $w$ returns to its initial value.])

#essence[
  Analytic continuation is _rigid_ (identity theorem) but _path-dependent_. Its path
  dependence is exactly topological: it only depends on the homotopy class of the path.
  So a "multi-valued function" is really a representation of the fundamental group of the
  domain (its _monodromy_), and the natural home of the function is a covering space on
  which the monodromy becomes trivial. That covering space, with its inherited complex
  structure, is the Riemann surface of the function.
]

// ============================================================
= Riemann surfaces and complex manifolds

#definition(title: "Complex manifold, [KoM]")[
  A _complex manifold_ of dimension $n$ is a Hausdorff, second countable space $X$ with an open
  cover ${U_j}$ and homeomorphisms $z_j : U_j -> z_j (U_j) subset CC^n$ (charts) such that every transition
  map $z_k compose z_j^(-1)$ is holomorphic. A connected complex manifold of dimension $1$ is a _Riemann
  surface_. A map between complex manifolds is holomorphic if it is holomorphic in charts.
]

Because transition maps are holomorphic, every local notion from Notes I–II
(holomorphic and meromorphic functions, orders of zeros and poles, residues of
$1$-forms) makes sense on a Riemann surface. Because they are in particular orientation
preserving, every Riemann surface is an orientable real surface.

#example(title: "Basic Riemann surfaces")[
  + Any open subset of $CC$.
  + The Riemann sphere $Chat$ with charts $z$ and $1 \/ z$ (Note II).
  + A torus $CC \/ Lambda$ for a lattice $Lambda$, with charts given by local inverses of the projection (Note V).
  + Quotients $DD \/ G$ and $HH \/ G$ by groups of automorphisms acting freely and properly
    discontinuously; for instance $CC without {0, 1} = HH \/ Gamma(2)$ (Note III).
]

#example(title: "Algebraic curves")[
  Let $P(z, w)$ be an irreducible polynomial and $C = {(z, w) in CC^2 : P(z, w) = 0}$. At points where
  $partial P \/ partial w != 0$ the implicit function theorem makes $z$ a local coordinate; where $partial P \/ partial z != 0$,
  $w$ is one. If $C$ is smooth (the two partials never vanish together on $C$), it is a Riemann
  surface, and adding finitely many points at infinity makes it compact. On it, $w$ is a
  single-valued holomorphic function of the point, whereas as a function of $z$ it was
  multi-valued. The Riemann surface of $sqrt(z (z - 1)(z - 2))$ is the curve $w^2 = z (z - 1)(z - 2)$.
]

// ============================================================
= Holomorphic maps: the local picture and its global consequences

#proposition(title: "Local normal form")[
  Let $f : X -> Y$ be a nonconstant holomorphic map of Riemann surfaces and $p in X$. There are
  local coordinates $z$ centred at $p$ and $w$ centred at $f(p)$ in which $f$ is $w = z^k$ for a unique
  $k = e_p >= 1$, the _ramification index_. Points with $e_p > 1$ are _branch points_; they are
  isolated.
]

#proof[
  In any coordinates, $w = f(z) = z^k h(z)$ with $h(0) != 0$. Choose a holomorphic $k$-th root $h^(1\/k)$ near
  $0$ and take the new coordinate $zeta = z h(z)^(1\/k)$; then $w = zeta^k$.
]

So every nonconstant holomorphic map between Riemann surfaces is, locally, either a
biholomorphism or a power map. Global consequences follow quickly.

#theorem(title: "Compact Riemann surfaces")[
  Let $X$ be a compact Riemann surface.
  + Every holomorphic function $X -> CC$ is constant.
  + A nonconstant holomorphic map $f : X -> Y$ to a connected Riemann surface is surjective, and $Y$ is compact.
  + If $Y$ is compact, there is an integer $d = deg f$ such that every $q in Y$ has exactly $d$ preimages
    counted with ramification: $sum_(p in f^(-1)(q)) e_p = d$.
]

#proof[
  (2) By the normal form $f$ is open, so $f(X)$ is open; it is compact, hence closed; $Y$ is connected.
  (1) Apply (2) with $Y = CC$, which is not compact; or use the maximum principle at a point where
  $|f|$ is maximal. (3) The function $q |-> sum_(f(p) = q) e_p$ is locally constant by the normal form
  ($w = z^k$ has $k$ preimages near $0$, each with $e = 1$), and $Y$ is connected.
]

#essence[
  On a compact Riemann surface there is no room for nonconstant holomorphic functions,
  because $|f|$ would have a maximum. Interesting functions must have poles, i.e. be maps to
  $Chat$. A meromorphic function of degree $d$ is a $d$-sheeted branched covering $X -> Chat$. So the
  study of meromorphic functions on $X$ becomes the study of how $X$ can be presented as a
  branched cover of the sphere, a topological question with an algebraic answer.
]

#remark[
  On a compact Riemann surface a meromorphic function has as many zeros as poles
  (both equal $deg f$), and the residues of a meromorphic $1$-form sum to zero (Stokes'
  theorem applied to the complement of small discs around the poles). For $f' \/ f dif z$ these are
  the same statement.
]

// ============================================================
= Riemann–Hurwitz: topology from branch points

#theorem(title: "Riemann–Hurwitz, [Fo]")[
  Let $f : X -> Y$ be a nonconstant holomorphic map of degree $d$ between compact Riemann
  surfaces of genus $g_X$, $g_Y$. Then
  $ 2 g_X - 2 = d (2 g_Y - 2) + sum_(p in X) (e_p - 1). $
]

#proof[
  Triangulate $Y$ so that every branch value is a vertex, and lift the triangulation to $X$.
  Every face and edge has exactly $d$ preimages. A vertex $q$ has $d - sum_(f(p) = q) (e_p - 1)$ preimages.
  So $chi(X) = d chi(Y) - sum_p (e_p - 1)$, and $chi = 2 - 2 g$.
]

#example(title: "Hyperelliptic curves")[
  Let $X$ be the compact Riemann surface of $w^2 = p(z)$ with $p$ of degree $n$ and distinct roots.
  The map $(z, w) |-> z$ has degree $2$ onto $Chat$, branched at the $n$ roots and, if $n$ is odd, at $infinity$.
  So the number of branch points is $2 ceil(n \/ 2)$, and
  $ 2 g - 2 = 2 (-2) + 2 ceil(n \/ 2) quad ==> quad g = ceil(n \/ 2) - 1. $
  For $n = 3$ or $4$ we get $g = 1$: the curve $w^2 = z(z - 1)(z - 2)$ of the monodromy figure is a _torus_. This
  is exactly the elliptic curve picture of Note V.
]

#intuition[
  Take two copies of the sphere, cut each along slits joining the branch points in
  pairs, and glue crosswise along the slits. Two slits ($4$ branch points) glue two spheres
  into a torus. Each extra slit adds a handle. The monodromy figure shows why the
  slits must join branch points _in pairs_: around two branch points the square root comes
  back to itself.
]

// ============================================================
= Uniformisation

#theorem(title: "Uniformisation theorem (Koebe, Poincaré)")[
  Every simply connected Riemann surface is biholomorphic to exactly one of $Chat$, $CC$, $DD$.
  Hence every Riemann surface is a quotient $tilde(X) \/ G$ of one of these by a group $G$ of
  automorphisms acting freely and properly discontinuously.
]

For compact surfaces this gives a trichotomy by genus, which is also a trichotomy by
curvature (Gauss–Bonnet: $integral K dif A = 2 pi chi$):

#table(
  columns: (auto, auto, auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Genus*], [*Universal cover*], [*Geometry*], [*Examples*],
  [$g = 0$], [$Chat$], [spherical, $K > 0$], [$Chat$ only],
  [$g = 1$], [$CC$], [flat, $K = 0$], [tori $CC \/ Lambda$ (Note V)],
  [$g >= 2$], [$DD$], [hyperbolic, $K < 0$], [$DD \/ Gamma$, $Gamma$ a Fuchsian group],
)

#essence[
  The complex structure of a Riemann surface is the same thing as a conformal class of
  metrics, and uniformisation says each class contains a metric of _constant_ curvature,
  whose sign is fixed by the topology. Picard's theorem (Note III) is a statement about the
  non-compact surface $CC without {0, 1}$, which is also covered by $DD$. "Hyperbolic" in Picard's
  theorem and "genus $>= 2$" here are the same phenomenon.
]

// ============================================================
= Compact complex manifolds of higher dimension

In dimension $n >= 2$, some one-variable intuition fails, and a new rigidity appears.

#theorem(title: "Hartogs extension")[
  Let $U subset CC^n$, $n >= 2$, be open and $K subset U$ compact with $U without K$ connected. Every holomorphic
  function on $U without K$ extends holomorphically to $U$. In particular, holomorphic functions of
  several variables have no isolated singularities.
]

#intuition[
  For $f$ holomorphic near the boundary of the bidisc, the Cauchy integral in one variable,
  $F(z_1, z_2) = 1 \/ (2 pi i) integral_(|zeta| = r) f(z_1, zeta) \/ (zeta - z_2) dif zeta$, is defined for _all_ $z_1$ in a disc and
  holomorphic in both variables. It agrees with $f$ where $f$ was already defined near the
  boundary (by one-variable Cauchy), so it is the extension. The second variable
  "fills in the hole" left in the first.
]

#example(title: "Compact complex manifolds")[
  + _Projective space_ $PP^n = (CC^(n+1) without {0}) \/ CC^*$, and its smooth algebraic subvarieties.
  + _Complex tori_ $CC^n \/ Lambda$, $Lambda$ a lattice of rank $2 n$ (Note V). For $n >= 2$, a generic one is _not_
    algebraic: it has no nonconstant meromorphic functions.
  + _Hopf surface_ $(CC^2 without {0}) \/ angle.l z |-> 2 z angle.r$. It is diffeomorphic to $S^1 times S^3$, so $b_1 = 1$ is
    odd. By Hodge theory a compact Kähler manifold has even $b_1$, so the Hopf surface is a
    compact complex manifold that is not Kähler, and in particular not projective.
]

#remark[
  Two classical results tie complex manifolds back to algebra. _Chow's theorem_: a closed
  complex submanifold of $PP^n$ is algebraic. _Kodaira's embedding theorem_ [KoM]: a compact
  complex manifold embeds in some $PP^N$ if and only if it carries a positive holomorphic line
  bundle (equivalently, a Kähler metric whose Kähler class is integral). In dimension
  one every compact Riemann surface satisfies this, so every compact Riemann surface is
  an algebraic curve.
]

#essence[
  A complex structure is _extra data_ on a smooth manifold, and the same smooth manifold
  can carry many inequivalent ones. The torus $S^1 times S^1$ carries a one-parameter family
  (Note V). $S^1 times S^3$ carries complex structures but no Kähler one. The basic questions of
  Kodaira's theory are: which complex structures exist, how do they vary in families
  (deformations), and when is a complex manifold algebraic.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [monodromy theorem], [continuation depends only on the homotopy class of the path],
  [Riemann surface of a function], [the covering on which its monodromy is trivial],
  [local normal form $w = z^k$], [take a $k$-th root of the unit factor],
  [compact $=>$ holomorphic functions constant], [maximum principle, or open mapping + compactness],
  [degree], [preimage count with multiplicity is locally constant],
  [Riemann–Hurwitz], [Euler characteristic of a branched cover],
  [$w^2 = $ cubic is a torus], [$4$ branch points, degree $2$: $g = 1$],
  [uniformisation], [every surface is $Chat$, $CC$ or $DD$ modulo a group],
  [Hartogs], [in $CC^2$ the second variable fills in holes],
  [Hopf surface not Kähler], [$b_1 = 1$ is odd],
)

#references
