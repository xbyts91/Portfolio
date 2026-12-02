#import "common.typ": *

#show: portfolio.with(
  "Brownian Motion",
  subtitle: "Stochastic Analysis I — the phenomena behind the definition",
  author: "Leo",
  reference: [Karatzas & Shreve, Ch. 2 · Øksendal, §2.2],
)

= What this note is for

The definition of Brownian motion fits in four lines. The hard part is everything
that follows from it: paths that are continuous but nowhere differentiable, a
"square" that behaves like a deterministic quantity, a zero set that has length zero
yet is uncountable, and a reflection trick that only works at the right kind of random
time. This note picks out these phenomena and tries to say, for each one, _why_ it
happens. It does not try to cover every result; for full proofs see [KS, Ch. 2].

#definition(title: "Brownian motion, [KS 2.1.1]")[
  A process $W = (W_t)_(t >= 0)$ on $(Omega, cal(F), PP)$ adapted to a filtration
  $(cal(F)_t)$ is a (standard, one-dimensional) _Brownian motion_ if
  + $W_0 = 0$ a.s. and $t |-> W_t$ is continuous a.s.;
  + for $0 <= s < t$, the increment $W_t - W_s$ is independent of $cal(F)_s$;
  + $W_t - W_s tilde cal(N)(0, t - s)$.
]

The independence in (2) is stated against a _filtration_, not only against the past of
$W$. That choice matters a great deal, and it is the subject of the second note.

// ============================================================
= The square-root scaling

== Where Brownian motion comes from

Take a simple random walk $S_k = xi_1 + dots + xi_k$ with $PP(xi_i = plus.minus 1) = 1/2$.
If we compress $n$ steps into the time interval $[0, 1]$, the walk after time $t$ has
taken $n t$ steps and $"Var"(S_(n t)) = n t$. To get a nontrivial limit we must divide by
$sqrt(n)$:
$ W^((n))_t := S_(floor(n t)) / sqrt(n) ==> W_t quad (n -> infinity). $
This is Donsker's invariance principle [KS 2.4.20]: the convergence holds in law on
the path space $C[0, infinity)$, and the limit does not depend on the law of $xi_i$ as long
as it has mean $0$ and variance $1$.

#fig("bm_scaling", [The same random walk, coarse-grained to $16$, $256$ and $16384$
  steps and scaled by $1 \/ sqrt(n)$. The picture stabilises: this is the Brownian limit.])

#essence[
  Brownian motion is what you get when many small independent shocks add up _and
  you keep the variance proportional to time_. Variance $prop$ time forces the size of a
  move over a time $Delta t$ to be of order $sqrt(Delta t)$, not $Delta t$. Almost every
  strange property below is a consequence of the single fact
  $ |W_(t + Delta t) - W_t| approx sqrt(Delta t) >> Delta t quad "for small" Delta t. $
]

== Self-similarity

#proposition(title: "Brownian scaling, [KS Lemma 2.9.4]")[
  For every $c > 0$, the process $(c^(-1\/2) W_(c t))_(t >= 0)$ is again a standard
  Brownian motion.
]

The proof is just a check of the definition: the increments are still independent and
Gaussian, and $"Var"(c^(-1\/2)(W_(c t) - W_(c s))) = t - s$.

The meaning is more striking than the proof. A differentiable function looks like a
straight line if you zoom in far enough. Brownian motion does not: if you zoom in on
$[0, c]$ and rescale the vertical axis by $sqrt(c)$, you see another Brownian path,
statistically identical to the one you started with.

#fig("bm_zoom", [Zooming into $[0, 1]$, $[0, 0.04]$ and $[0, 0.0016]$ and rescaling. No
  amount of zooming makes the path smoother.])

#intuition[
  Zooming by a factor $c$ in time and $sqrt(c)$ in space leaves the law unchanged. If you
  zoom by $c$ in _both_ directions (which is what "looking closely at a graph" means),
  the vertical size of the picture is multiplied by $c^(-1\/2) -> infinity$. So the closer
  you look, the steeper the path appears. This is the heuristic for non-differentiability.
]

// ============================================================
= First and quadratic variation

For a partition $Pi = {0 = t_0 < t_1 < dots < t_n = T}$ write
$Delta_i W = W_(t_(i+1)) - W_(t_i)$ and $norm(Pi) = max_i (t_(i+1) - t_i)$.

#theorem(title: "Quadratic variation of Brownian motion, [KS §1.5, §2.9.B]")[
  As $norm(Pi) -> 0$,
  $ sum_i (Delta_i W)^2 --> T quad "in" L^2(PP). $
  Consequently $sum_i |Delta_i W| -> infinity$ in probability: Brownian paths have
  infinite first variation on every interval.
]

#proof[
  The terms $(Delta_i W)^2 - (t_(i+1) - t_i)$ are independent with mean $0$, and
  $"Var"((Delta_i W)^2) = 2 (t_(i+1) - t_i)^2$ because $EE[Z^4] = 3$ for $Z tilde cal(N)(0,1)$. Hence
  $ EE[(sum_i (Delta_i W)^2 - T)^2] = sum_i 2 (t_(i+1) - t_i)^2 <= 2 T norm(Pi) --> 0. $
  For the second claim,
  $sum_i (Delta_i W)^2 <= (max_i |Delta_i W|) dot sum_i |Delta_i W|$. The left side tends
  to $T > 0$, and $max_i |Delta_i W| -> 0$ by uniform continuity of the path on $[0, T]$,
  so $sum_i |Delta_i W|$ must blow up.
]

#fig("bm_variation", [One path, dyadic partitions with $n = 2^k$ pieces. Left: the
  first variation grows like $sqrt(n)$. Right: the quadratic variation settles at $T = 1$.])

#essence[
  Each square $(Delta_i W)^2$ is random, of size about $Delta t$. But there are $n$ of them
  and they are independent, so their sum obeys a law of large numbers: the
  randomness cancels and only the mean $T$ survives. This is the precise meaning of
  the slogan
  $ (dif W_t)^2 = dif t. $
  It is _not_ saying that $(dif W)^2$ is deterministic for a single small interval. It is
  saying that when you add up many of them, they behave like $dif t$. Itô's formula is
  built entirely on this fact.
]

#remark[
  The first variation is the length of the path's graph projected on the vertical
  axis. It is infinite because the path moves $approx sqrt(Delta t)$ in each of $T \/ Delta t$
  intervals, giving a total of $T \/ sqrt(Delta t) -> infinity$. The quadratic variation adds
  $(sqrt(Delta t))^2 = Delta t$ per interval, giving exactly $T$. The exponent $2$ is the
  unique one for which the sum neither explodes nor vanishes.
]

#remark[
  The quadratic variation can be read off a _single_ path. So if you watched
  $sigma W$ for an unknown $sigma > 0$, you could recover $sigma$ exactly, in any time
  interval, however short. This observation comes back in the Girsanov note: changing the
  measure can change the drift, but never the volatility.
]

// ============================================================
= Nowhere differentiability: the order of quantifiers

At a _fixed_ time $t$, non-differentiability is easy:
$ (W_(t + h) - W_t) / h tilde cal(N)(0, 1 \/ h), $
whose spread goes to infinity as $h -> 0$. So $PP(W "is differentiable at" t) = 0$ for each fixed $t$.

But this only says: _for each_ $t$, almost surely, $W$ is not differentiable at $t$.
There are uncountably many $t$, and a union of uncountably many null sets need not be
null. The real theorem swaps the quantifiers.

#theorem(title: "Paley–Wiener–Zygmund, [KS 2.9.18]")[
  Almost surely, the path $t |-> W_t$ is differentiable at _no_ $t >= 0$.
]

#proof[
  (Sketch.) Fix $T = 1$ and suppose the path is differentiable at some $s in [0, 1]$ with
  $|W_u - W_s| <= M |u - s|$ for $u$ near $s$. Split $[0, 1]$ into intervals of length $1 \/ n$
  and let $k$ be the index with $s in [(k-1) \/ n, k \/ n]$. Then each of the three
  consecutive increments over $[k\/n, (k+1)\/n]$, $[(k+1)\/n, (k+2)\/n]$, $[(k+2)\/n, (k+3)\/n]$
  is at most $7 M \/ n$ in absolute value. For a fixed $k$, the three increments are
  independent $cal(N)(0, 1\/n)$, so
  $ PP(text("all three") <= 7 M \/ n) <= (C M \/ sqrt(n))^3. $
  There are $n$ choices of $k$, so the probability that _some_ $k$ works is at most
  $n dot C' n^(-3\/2) -> 0$. Since this holds for every $n$, the event has probability zero.
]

#essence[
  The heuristic ($|Delta W| \/ Delta t approx 1 \/ sqrt(Delta t)$) is the reason. The proof is
  about _controlling all times at once_. One increment being small has probability
  $approx n^(-1\/2)$, which loses against $n$ candidate times. Three independent
  increments being small has probability $n^(-3\/2)$, which wins. Independent
  increments let you multiply probabilities, and that is what makes the union bound
  work.
]

#remark[
  The distinction between "for each $t$, a.s." and "a.s., for all $t$" is real. There _are_
  random exceptional times. For example, at a fixed $t$ the law of the iterated logarithm
  (below) holds a.s., yet a.s. there exist (random) times $t$ at which it fails, e.g. the
  local maxima of the path. Statements "at every time" always require a separate argument.
]

// ============================================================
= The strong Markov property and reflection

== Restarting at random times

The Markov property says that $(W_(s + t) - W_s)_(t >= 0)$ is a new Brownian motion,
independent of $cal(F)_s$, for each _fixed_ $s$. We often want this at a _random_ time
$tau$: the first time the path hits a level, for instance.

#theorem(title: "Strong Markov property, [KS 2.6.15]")[
  If $tau$ is a stopping time with $PP(tau < infinity) = 1$, then
  $B_t := W_(tau + t) - W_tau$ is a Brownian motion independent of $cal(F)_tau$.
]

The condition "stopping time" is essential, and it is easy to see why with a
counterexample. Let $g := sup{t <= 1 : W_t = 0}$ be the _last_ zero before time $1$.
Then $g$ is a random time, and after $g$ the path never returns to $0$ before time $1$.
A fresh Brownian motion would return to zero immediately (see the section on the zero set), so
$W_(g + dot) - W_g$ is not a Brownian motion. The trouble is that deciding "$g <= t$"
requires knowing the future of the path after $t$. $g$ is not a stopping time.

#essence[
  You may restart Brownian motion at any random time that _does not look into the
  future_. A stopping time is one whose occurrence is decided by the past. At such a time
  the future increments have not been "used" in the decision, so they are still fresh.
  The last zero $g$ uses the future (the path did _not_ come back), so the future after
  $g$ is biased.
]

== The reflection principle

Let $T_b = inf{t : W_t = b}$ for $b > 0$. $T_b$ is a stopping time (it is a hitting time of a
closed set by a continuous process; see the filtration note).

#theorem(title: "Reflection principle, [KS §2.6.A, 2.6.19]")[
  For $b > 0$ and $t > 0$,
  $ PP(max_(s <= t) W_s >= b) = 2 PP(W_t >= b) = PP(|W_t| >= b). $
]

#proof[
  Define $tilde(W)_s = W_s$ for $s <= T_b$ and $tilde(W)_s = 2 b - W_s$ for $s > T_b$
  (reflect the path after it hits $b$). By the strong Markov property, $W_(T_b + dot) - b$
  is a Brownian motion independent of $cal(F)_(T_b)$, and so is its negative. Hence
  $tilde(W)$ has the same law as $W$. Now
  $ PP(max_(s <= t) W_s >= b, W_t < b) = PP(T_b <= t, tilde(W)_t > b) = PP(W_t > b), $
  because on ${T_b <= t}$ the events ${W_t < b}$ and ${tilde(W)_t > b}$ coincide, and
  ${tilde(W)_t > b} subset {T_b <= t}$. Adding $PP(max W >= b, W_t >= b) = PP(W_t >= b)$ gives the claim.
]

#fig("bm_reflection", [After $T_b$, every path has a mirror image (red) with the same
  probability. Paths that end below $b$ after touching $b$ are in bijection with paths that
  end above $b$.], width: 80%)

Differentiating $PP(T_b <= t) = 2 PP(W_t >= b) = 2 (1 - Phi(b \/ sqrt(t)))$ in $t$ gives the
first-passage density [KS 2.6.19]
$ PP(T_b in dif t) = b / sqrt(2 pi t^3) e^(-b^2 \/ (2 t)) dif t, quad t > 0. $
Two facts follow from this formula, and they look contradictory at first:
- $PP(T_b < infinity) = 1$: Brownian motion reaches every level.
- $EE[T_b] = infinity$: the density decays like $t^(-3\/2)$, whose first moment diverges.

#intuition[
  Every level is reached, but the paths that first wander off in the wrong direction can
  take an enormous time to come back. These rare long excursions dominate the mean.
  This is why "fair game + wait until I am ahead by $1$" is a strategy that wins with
  probability one but needs infinite expected time (and unbounded credit).
]

// ============================================================
= The zero set

#theorem(title: "Structure of the zero set, [KS 2.9.6]")[
  Let $cal(Z) = {t >= 0 : W_t = 0}$. Almost surely:
  + $cal(Z)$ has Lebesgue measure zero;
  + $cal(Z)$ is closed, unbounded, and has no isolated points;
  + in particular, $cal(Z)$ is uncountable, and $0$ is an accumulation point of $cal(Z)$.
]

Part 1 has a one-line proof which is worth remembering, because the technique
(Fubini over $(t, omega)$) is used everywhere:
$ EE["Leb"(cal(Z) inter [0, T])] = EE integral_0^T ind_({W_t = 0}) dif t
  = integral_0^T PP(W_t = 0) dif t = 0. $

Part 3 at the point $0$ says: a Brownian motion started at $0$ returns to $0$ infinitely
often in every interval $[0, epsilon]$. This follows from Blumenthal's zero–one law,
treated in the filtration note: the event "$W$ is positive somewhere in every $[0, epsilon]$"
belongs to $cal(F)_(0+)$, which is trivial, and it has probability at least $1\/2$, so it
has probability $1$. The same holds for "negative somewhere".

#fig("bm_zeros", [A path and its (numerically detected) sign changes. The zeros come in
  clusters; inside each cluster there are infinitely many more, at every scale.])

#essence[
  The zero set is a random Cantor set: it has no length, yet it is uncountable and
  has no isolated points. Lebesgue measure says Brownian motion spends _no time_ at $0$.
  To measure "how much" it is at $0$ anyway, we need a new clock adapted to this fractal
  set. That clock is _local time_, which appears in Tanaka's formula (third note) and is
  exactly what makes the Tanaka SDE have no strong solution (fifth note).
]

// ============================================================
= How far does Brownian motion go?

At a fixed time, $W_t \/ sqrt(t) tilde cal(N)(0, 1)$, so $W_t$ is typically of size $sqrt(t)$. But
over _all_ large times, the path keeps getting more chances to be unusually large.

#theorem(title: "Law of the iterated logarithm, [KS 2.9.23]")[
  Almost surely,
  $ limsup_(t -> infinity) W_t / sqrt(2 t log log t) = 1,
    quad liminf_(t -> infinity) W_t / sqrt(2 t log log t) = -1. $
  By time inversion ($t W_(1\/t)$ is a Brownian motion), the same holds as $t -> 0$ with
  $sqrt(2 t log log (1\/t))$.
]

#fig("bm_lil", [Six paths up to $t = 10^5$. The $sqrt(t)$ curves (dashed) are crossed
  again and again; the LIL envelope is the exact boundary, which the paths approach
  infinitely often but exceed by any factor $1 + epsilon$ only finitely often.])

#intuition[
  Look at geometric times $t_n = q^n$. The values $W_(t_n)$ are "almost independent"
  for large $q$. The Gaussian tail gives
  $ PP(W_(t_n) > c sqrt(2 t_n log log t_n)) approx exp(-c^2 log log t_n) = (n log q)^(-c^2). $
  This is summable in $n$ if and only if $c > 1$. By Borel–Cantelli, $c = 1$ is the exact
  threshold. The $sqrt(log log t)$ is the price of looking at infinitely many
  nearly independent chances.
]

#essence[
  The CLT describes one time. The LIL describes the whole path. The gap between them
  ($sqrt(t)$ versus $sqrt(2 t log log t)$) is the cost of asking a question about
  infinitely many times at once — the same theme as nowhere differentiability.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Phenomenon*], [*One-line reason*],
  [Brownian scaling], [variance $prop$ time $=>$ moves of size $sqrt(Delta t)$],
  [$sum (Delta W)^2 -> T$], [law of large numbers for $n$ independent terms of mean $Delta t$],
  [infinite first variation], [$T \/ Delta t$ moves of size $sqrt(Delta t)$],
  [nowhere differentiable], [$|Delta W| \/ Delta t approx Delta t^(-1\/2)$; three increments beat the union bound],
  [strong Markov], [stopping times do not use the future increments],
  [reflection principle], [mirror the path after a stopping time],
  [$T_b < infinity$ but $EE T_b = infinity$], [density tail $t^(-3\/2)$],
  [zero set: null but uncountable], [Fubini + Blumenthal 0–1 law],
  [LIL], [Borel–Cantelli along geometric times],
)

#references
