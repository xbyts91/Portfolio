#import "common.typ": *

#show: portfolio.with(
  "The Girsanov Theorem",
  subtitle: "Stochastic Analysis IV — changing the measure to change the drift",
  author: "Leo",
  reference: [Karatzas & Shreve, §3.5 · Øksendal, §8.6],
)

= The idea in one sentence

_Changing the probability measure by an exponential density turns a Brownian motion into a
Brownian motion with drift, and vice versa — but it can never change the volatility._

This note explains each half of that sentence: why the drift can be moved, what the
density has to be, why the volatility cannot be moved, and where the construction breaks
(infinite horizon, density not a true martingale).

// ============================================================
= Finite dimensions: reweighting a Gaussian

Let $Z tilde cal(N)(0, 1)$ under $PP$ and define $QQ$ by
$ (dif QQ) / (dif PP) = e^(mu Z - mu^2 \/ 2). $
Then for every $z$,
$ QQ(Z in dif z) = e^(mu z - mu^2\/2) 1/sqrt(2 pi) e^(-z^2\/2) dif z = 1/sqrt(2 pi) e^(-(z - mu)^2 \/ 2) dif z. $
So under $QQ$, $Z tilde cal(N)(mu, 1)$; equivalently $Z - mu$ is standard normal under $QQ$.
The same computation with $n$ independent coordinates is the motivating example in
[KS §3.5].

#fig("gir_tilt", [Multiplying the standard normal density (blue) by the exponential
  weight $e^(mu z - mu^2\/2)$ (green, right axis) gives exactly the shifted normal density (red).],
  width: 80%)

#essence[
  There are two ways to "add a drift" to a Gaussian: _move the outcomes_ ($Z |-> Z + mu$),
  or _keep the outcomes and reweight their probabilities_. For Gaussians the
  exponential weight $e^(mu z - mu^2\/2)$ does exactly the second, and the variance is unchanged
  because $(z - mu)^2 = z^2 - 2 mu z + mu^2$ differs from $z^2$ only by a _linear_ term.
  Girsanov's theorem is this identity applied to every increment of a Brownian path.
]

// ============================================================
= The theorem

Let $W$ be a $PP$-Brownian motion on a filtration satisfying the usual conditions,
and $X$ a progressive process with $integral_0^T X_s^2 dif s < infinity$ a.s. Put
$ Z_t := exp(integral_0^t X_s dif W_s - 1/2 integral_0^t X_s^2 dif s). $
By Itô's formula $dif Z_t = Z_t X_t dif W_t$, so $Z$ is a positive local martingale with $Z_0 = 1$.

#theorem(title: [Girsanov, [KS 3.5.1; Øks 8.6.3–8.6.4]])[
  Suppose $Z$ is a martingale on $[0, T]$, and define $QQ_T$ on $cal(F)_T$ by $dif QQ_T = Z_T dif PP$.
  Then
  $ tilde(W)_t := W_t - integral_0^t X_s dif s, quad 0 <= t <= T, $
  is a Brownian motion under $QQ_T$.
]

Read it backwards: under $QQ_T$,
$ W_t = tilde(W)_t + integral_0^t X_s dif s $
is a Brownian motion _plus a drift $X$_. The paths are the same; only the probabilities changed.

#fig("gir_reweight", [Left: the same simulated $PP$-Brownian paths, drawn with opacity
  proportional to $Z_T = e^(mu W_T - mu^2 T\/2)$ ($mu = 1$); paths that ended high carry more weight.
  Right: reweighting the histogram of $W_T$ by $Z_T$ reproduces $cal(N)(mu T, T)$.])

== Why the drift appears: a two-line computation

By Lévy's characterisation (third note) it suffices to show that $tilde(W)$ and $tilde(W)^2 - t$
are $QQ$-local martingales. By Bayes' rule [KS Lemma 3.5.3; Øks Lemma 8.6.2],
$ EE_QQ [Y | cal(F)_s] = (EE_PP [Z_t Y | cal(F)_s]) / Z_s quad (Y in cal(F)_t), $
so a process $M$ is a $QQ$-martingale iff $Z M$ is a $PP$-martingale. Now compute with the
product rule:
$ dif (Z tilde(W)) = Z dif tilde(W) + tilde(W) dif Z + dif Z dif tilde(W)
  = Z (dif W - X dif t) + tilde(W) dif Z + Z X dif t
  = Z dif W + tilde(W) dif Z. $
The drift $-Z X dif t$ from $tilde(W)$ is cancelled exactly by the covariation
$dif Z dif W = Z X dif t$. No $dif t$ term remains, so $Z tilde(W)$ is a $PP$-local martingale.
The same computation works for $tilde(W)^2 - t$.

#essence[
  Under the new measure, a process gains a drift equal to its _covariation with the
  log-density_. In general [KS Exercise 3.5.20]: if $dif QQ \/ dif PP = Z$, every
  $PP$-local martingale $M$ decomposes, under $QQ$, as
  $ M = underbrace(lr(angle.l log Z, M angle.r), "drift") + underbrace((M - integral_0^dot (dif lr(angle.l Z, M angle.r)_s) / Z_s), QQ"-local martingale"). $
  The density "leans" in the direction of $W$, and that lean is felt as a drift.
]

// ============================================================
= What a measure change cannot do: change the volatility

Equivalent measures ($QQ tilde PP$) have the same null sets, so anything that holds _almost
surely_ under $PP$ holds almost surely under $QQ$. The quadratic variation is such a thing:
$ sum_i (Delta_i W)^2 --> T quad "a.s. along dyadic partitions." $
If $QQ tilde PP$, the same convergence holds $QQ$-a.s. So under $QQ$ the process $W$ still has
quadratic variation $t$, and by Lévy's theorem any martingale part it has under $QQ$ is a
Brownian motion with volatility exactly $1$.

#fig("gir_vol", [Left: paths of $W$ and $1.3 W$ are hard to tell apart by eye. Right: their
  realised quadratic variations converge to $1$ and $1.69$ from a single path. The laws of
  $sigma W$ for different $sigma$ are mutually singular.])

#essence[
  Drift is invisible on short time scales ($mu Delta t << sqrt(Delta t)$), so a reweighting can
  create or remove it without changing which events are certain. Volatility is visible
  on every time scale through the quadratic variation, so it is an almost-sure property
  of the path, and no equivalent measure can touch it.
]

#remark[
  This is the mathematical reason why, in the Black–Scholes model, the risk-neutral
  measure replaces the drift $mu$ of the stock by the interest rate $r$ but leaves $sigma$
  unchanged — and why option prices depend on $sigma$ but not on $mu$.
]

== Cameron–Martin: which shifts are allowed?

For a _deterministic_ shift $h$, the law of $W + h$ is equivalent to the law of $W$ (Wiener
measure) if and only if $h(t) = integral_0^t dot(h)(s) dif s$ with $integral_0^T dot(h)^2 dif s < infinity$;
otherwise the two laws are singular. The density is
$exp(integral_0^T dot(h) dif W - 1/2 integral_0^T dot(h)^2 dif s)$, Girsanov's $Z_T$ with $X = dot(h)$ [KS §3.5,
Cameron–Martin (1944)]. A Brownian path itself has no square-integrable derivative, so you
cannot shift Wiener measure by a "rough" path — in particular, $W |-> 2 W$ is not a shift
by a finite-energy path, in line with the volatility argument.

// ============================================================
= Where it breaks (1): the infinite horizon

For each $T$ we get $QQ_T tilde PP$ on $cal(F)_T$. These measures are consistent, so it is tempting
to glue them into a single $QQ$ on $cal(F)_infinity$ with $QQ tilde PP$. This fails. With constant
drift $mu != 0$, the strong law of large numbers gives
$ PP(lim_(t -> infinity) W_t / t = 0) = 1, quad QQ(lim_(t -> infinity) W_t / t = mu) = 1. $
The event ${W_t \/ t -> mu}$ is certain under $QQ$ and impossible under $PP$: the measures are
mutually singular on $cal(F)_infinity$ [KS Remark after Cor. 3.5.2; Øks Exercise 8.11].

#fig("gir_lln", [$X_t \/ t$ for driftless (blue) and drifted (red) paths. On any finite window the
  two families overlap; in the limit they separate completely.], width: 80%)

#essence[
  Drift is invisible locally but _visible in the long run_. Over $[0, T]$, the drift moves
  the path by $mu T$ while noise moves it by $sqrt(T)$, so the two hypotheses are never
  completely distinguishable. As $T -> infinity$, $mu T >> sqrt(T)$ and the observer learns the
  drift with certainty. Equivalence holds on each finite horizon, singularity on the
  infinite one — and the uniform integrability of $Z$ is exactly the condition that
  rules this out [KS Remark after Cor. 3.5.2]. The filtration note explains why this also
  forces us to use the unaugmented filtration when we want $QQ$ on $cal(F)_infinity$.
]

// ============================================================
= Where it breaks (2): $Z$ must be a true martingale

$Z$ is always a positive local martingale, hence a supermartingale, hence
$EE[Z_T] <= 1$ [KS §3.5.D]. If $EE[Z_T] < 1$, then $dif QQ = Z_T dif PP$ is not a probability measure:
some mass is missing.

#intuition[
  Where does the mass go? Under the would-be measure $QQ$, the process $W$ should solve
  $dif W = X dif t + dif tilde(W)$. If this drift is strong enough to push the process to infinity
  in finite time (e.g. $X_t = W_t^2$, so $dif W = W^2 dif t + dif tilde(W)$ explodes), the paths that
  explode before $T$ cannot be represented on $C[0, T]$. For Markovian drifts one has
  $EE[Z_T] = QQ("no explosion before" T)$: the missing mass is the probability of explosion.
]

Sufficient conditions ensuring $EE[Z_T] = 1$:
- *Novikov* [KS Cor. 3.5.13; Øks (8.6.7)]: $EE[exp(1/2 integral_0^T X_s^2 dif s)] < infinity$.
- *Beneš* [KS Cor. 3.5.16]: $X_t = b(t, W)$ with $|b(t, w)| <= K (1 + max_(s <= t) |w(s)|)$ (linear growth).
  This is what makes weak solutions of SDEs with merely measurable, linearly growing drift
  possible (fifth note).

The constant $1/2$ in Novikov's condition is sharp: with $1/2 - epsilon$ there are counterexamples
[KS Remark 3.5.17]. An explicit example of a strict local martingale $Z$ is in
[KS Exercise 3.5.18].

#essence[
  The local martingale $Z$ is a "fair betting strategy" in the sense of the third note.
  If it is only locally fair, the measure it defines leaks mass — to explosions, or to
  infinity. Novikov's and Beneš' conditions say the drift is not so strong that this can
  happen.
]

// ============================================================
= Using it: first passage of Brownian motion with drift

Girsanov's theorem is above all a _computational_ tool: compute under the measure where
things are simple, then reweight. Let $T_b = inf{t : W_t = b}$, $b > 0$, and let $PP^((mu))$
make $W_t = mu t + tilde(W)_t$ a Brownian motion with drift $mu$; on $cal(F)_t$,
$dif PP^((mu)) = e^(mu W_t - mu^2 t\/2) dif PP$.

On ${T_b <= t}$, optional sampling lets us replace the density at time $t$ by its value at
time $T_b$, where $W_(T_b) = b$ [KS (3.5.11)]:
$ PP^((mu))(T_b <= t) = EE[ind_({T_b <= t}) e^(mu b - mu^2 T_b \/ 2)]
  = integral_0^t e^(mu b - mu^2 s\/2) PP(T_b in dif s). $
With the driftless density from the reflection principle (first note),
$ PP^((mu))(T_b in dif t) = b / sqrt(2 pi t^3) exp(-((b - mu t)^2) / (2 t)) dif t, quad
  PP^((mu))(T_b < infinity) = e^(mu b - |mu b|). $
So a Brownian motion with drift reaches level $b$ for sure iff $mu b >= 0$; otherwise only
with probability $e^(-2 |mu| b)$ [KS (3.5.12)–(3.5.13)].

#fig("gir_passage", [First-passage densities to $b = 1$. For $mu = -0.5$ the density integrates
  to $e^(-1) approx 0.368$: the remaining mass is the probability of never reaching $b$.], width: 85%)

#essence[
  At the stopping time $T_b$ the density depends on the path only through $T_b$ itself,
  because $W_(T_b) = b$ is known. So the hard problem (passage times with drift) reduces to
  the easy one (without drift) times an explicit weight.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Statement*], [*Reason*],
  [drift can be changed], [exponential tilting shifts Gaussians; $dif Z dif W = Z X dif t$],
  [volatility cannot], [quadratic variation is an a.s. pathwise quantity],
  [only finite horizons], [drift becomes observable as $t -> infinity$ (LLN)],
  [need $EE Z_T = 1$], [otherwise mass escapes (explosion)],
  [Novikov / Beneš], [the drift is not too strong],
  [computational use], [compute without drift, reweight by $Z$ at a stopping time],
)

#references
