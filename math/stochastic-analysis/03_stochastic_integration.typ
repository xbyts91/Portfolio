#import "common.typ": *

#show: portfolio.with(
  "Stochastic Integration",
  subtitle: "Stochastic Analysis III — integrating against a rough path",
  author: "Leo",
  reference: [Karatzas & Shreve, Ch. 3 (§3.2–3.4, 3.6) · Øksendal, Ch. 3–4],
)

= The problem

We want to make sense of
$ integral_0^T H_t dif W_t $
for a Brownian motion $W$ and a random integrand $H$. This is the continuous-time version
of the gain $sum_i H_(t_i) (W_(t_(i+1)) - W_(t_i))$ of a gambler who holds $H_(t_i)$ units of an asset
over $[t_i, t_(i+1)]$, and it is the "$sigma dif W$" part of every SDE.

The first note showed that Brownian paths have infinite variation. This single fact
is the source of every difficulty and every surprise in this note.

// ============================================================
= Why ordinary integration fails

The Riemann–Stieltjes integral $integral f dif g$ is defined path by path as a limit of
$sum f(tau_i) (g(t_(i+1)) - g(t_i))$. It exists for every continuous $f$ exactly when $g$ has
bounded variation. (If the sums converged for every continuous $f$, the uniform
boundedness principle would force the total variation of $g$ to be finite.) Brownian
paths have infinite variation, so a pathwise theory for _all_ continuous integrands is
impossible.

#essence[
  We cannot integrate against $W$ path by path. We integrate in $L^2(PP)$ instead and use
  _probabilistic cancellation_ — the increments of $W$ have mean zero and are
  independent of the past — to replace the missing regularity of the path. The price is
  that the integrand must not look into the future.
]

// ============================================================
= The evaluation point matters

In ordinary calculus it does not matter where in $[t_i, t_(i+1)]$ we evaluate the integrand:
for a $C^1$ function $g$, the difference between two choices is
$sum_i (f(t_(i+1)) - f(t_i)) (g(t_(i+1)) - g(t_i)) -> 0$. For Brownian motion it matters.

Take $H = W$ and the three natural choices: left point, right point, midpoint.
The algebraic identity
$ sum_i W_(t_i) Delta_i W = 1/2 W_T^2 - 1/2 sum_i (Delta_i W)^2 $
and the quadratic variation $sum_i (Delta_i W)^2 -> T$ give [KS Problem 3.2.29, Øks Example 3.1.9]
$
  sum_i W_(t_i) Delta_i W & --> 1/2 (W_T^2 - T) quad & "(Itô)", \
  sum_i W_((t_i + t_(i+1))\/2) Delta_i W & --> 1/2 W_T^2 quad & "(Stratonovich)", \
  sum_i W_(t_(i+1)) Delta_i W & --> 1/2 (W_T^2 + T) quad & "(backward Itô)".
$
The right-point sum minus the left-point sum is exactly $sum_i (Delta_i W)^2 -> T$, not $0$.

#fig("int_sums", [One Brownian path, three evaluation rules, dyadic partitions with $n$
  pieces. The three sums converge to three different limits, separated by $T\/2 = 1\/2$.])

#essence[
  The integrand and the increment are correlated _within each small interval_ when
  the integrand is evaluated after the start of that interval. For a smooth integrator
  the correlation is of order $(Delta t)^2$ per interval and vanishes in the sum. For
  Brownian motion it is of order $(Delta W)^2 approx Delta t$ per interval and adds up to
  something finite. The choice of evaluation point is a choice of _how much of the
  current move the integrand is allowed to see_.
]

Which one to choose?
- *Itô* (left point): $H_(t_i)$ is decided _before_ the move $Delta_i W$. This is the only
  choice compatible with "no peeking into the future": a gambler cannot change their bet
  after seeing the coin. The result is a martingale ($EE integral H dif W = 0$). The price is a
  modified chain rule.
- *Stratonovich* (midpoint): obeys the ordinary chain rule
  ($integral_0^T W circle.small dif W = W_T^2 \/ 2$) and is the limit of ODEs driven by smooth
  approximations of $W$ (Wong–Zakai), which is why it is natural in physics and geometry.
  It is not a martingale [Øks §3.3].

The two are linked by $integral H circle.small dif W = integral H dif W + 1/2 lr(angle.l H, W angle.r)_T$.

// ============================================================
= Construction: the integral is an isometry

The Itô integral is first defined for _simple_ adapted processes
$H = sum_i H_i ind_((t_i, t_(i+1)])$, with $H_i$ bounded and $cal(F)_(t_i)$-measurable, by
$I(H) = sum_i H_i Delta_i W$.

#theorem(title: [Itô isometry, [KS §3.2, Øks Cor. 3.1.7]])[
  For simple adapted $H$,
  $ EE[(integral_0^T H_t dif W_t)^2] = EE[integral_0^T H_t^2 dif t]. $
]

#proof[
  Expand the square. For $i < j$, $H_i H_j Delta_i W$ is $cal(F)_(t_j)$-measurable and
  $Delta_j W$ is independent of $cal(F)_(t_j)$ with mean $0$, so the cross term
  $EE[H_i H_j Delta_i W Delta_j W] = EE[H_i H_j Delta_i W dot EE[Delta_j W | cal(F)_(t_j)]] = 0$.
  For the diagonal terms, $EE[H_i^2 (Delta_i W)^2] = EE[H_i^2 EE[(Delta_i W)^2 | cal(F)_(t_i)]] = EE[H_i^2] (t_(i+1) - t_i)$.
]

The map $H |-> integral H dif W$ is therefore a linear isometry from the simple processes
(with the norm of $L^2(dif t times dif PP)$) into $L^2(PP)$. Simple processes are dense in the
progressively measurable $H$ with $EE integral_0^T H^2 dif t < infinity$ [KS 3.2.8], so the isometry
extends uniquely to that closure. The resulting process $t |-> integral_0^t H dif W$ is a
continuous square-integrable martingale [KS §3.2.B].

#essence[
  The Itô integral is not a limit of sums path by path; it is a _Hilbert-space_ object.
  What makes it work is orthogonality: the cross terms vanish because each increment
  is unpredictable given the bet placed on it. Adaptedness is not a technicality — it
  _is_ the orthogonality.
]

#example(title: [Anticipating integrands break everything])[
  Take the integrand $H_t equiv W_T$ on $[0, T]$: constant in time, but it knows the final
  value. The left-point sums are $sum_i W_T Delta_i W = W_T^2$, with mean $T$, not $0$, and
  $EE[W_T^4] = 3 T^2 != T^2 = EE integral_0^T W_T^2 dif t$. The isometry fails as soon as the
  integrand uses the future.
]

// ============================================================
= Itô's formula: Taylor expansion plus a law of large numbers

#theorem(title: [Itô's formula, [KS 3.3.3, 3.3.6; Øks 4.1.2]])[
  If $f in C^2(RR)$ and $X_t = X_0 + integral_0^t b_s dif s + integral_0^t sigma_s dif W_s$, then
  $ f(X_t) = f(X_0) + integral_0^t f'(X_s) dif X_s + 1/2 integral_0^t f''(X_s) sigma_s^2 dif s. $
]

#proof[
  (Idea, for $X = W$.) Taylor's formula on each interval of a partition:
  $ f(W_t) - f(W_0) = sum_i f'(W_(t_i)) Delta_i W + 1/2 sum_i f''(W_(t_i)) (Delta_i W)^2 + sum_i R_i, $
  with $|R_i| <= epsilon_i |Delta_i W|^2$ where $epsilon_i -> 0$ uniformly. The first sum tends to
  $integral f'(W) dif W$ (left points!). The second is a _weighted_ quadratic variation: since
  $EE[(Delta_i W)^2 | cal(F)_(t_i)] = Delta t_i$ and the fluctuations are of order $Delta t_i$ and
  independent, it converges to $integral_0^t f''(W_s) dif s$ — the same law of large numbers as in
  the first note. The remainder is at most $max_i epsilon_i dot sum (Delta_i W)^2 -> 0$.
]

The bookkeeping is summarised by the multiplication table
$ (dif t)^2 = 0, quad dif t dif W = 0, quad (dif W)^2 = dif t. $

#essence[
  Itô's formula is Taylor's theorem in which the second-order term does not vanish,
  because $(Delta W)^2$ is of first order in $Delta t$. Exactly the second order survives:
  the third-order terms are $sum |Delta W|^3 approx n dot n^(-3\/2) -> 0$. All of stochastic
  calculus — the Itô correction, the drift of $f(X)$, the generator
  $1/2 sigma^2 partial_(x x)$ of a diffusion — is this single extra term.
]

#example(title: [Two consequences])[
  + $f(x) = x^2$: $W_t^2 = 2 integral_0^t W dif W + t$. So $W_t^2 - t$ is a martingale and
    $integral_0^t W dif W = (W_t^2 - t) \/ 2$, matching the left-point sums above.
  + $f(x) = e^(x)$ applied to $X_t = theta W_t - theta^2 t \/ 2$:
    $dif e^(X_t) = e^(X_t) theta dif W_t$. The "$- theta^2 t\/2$" exactly cancels the Itô correction,
    so $cal(E)_t = exp(theta W_t - theta^2 t\/2)$ is a martingale. This _stochastic exponential_ is the
    density process of the Girsanov theorem [KS Example 3.3.9].
]

// ============================================================
= Local martingales: when the bet is too large

The $L^2$ theory requires $EE integral_0^T H^2 dif t < infinity$. For SDEs we need more, e.g.
$H_t = f(W_t)$ with $f$ growing fast. So one extends the integral, by localisation, to all
progressive $H$ with $integral_0^T H^2 dif t < infinity$ almost surely [KS §3.2.D, Øks §3.3]. The result
is a _local martingale_: a process $M$ for which there are stopping times $tau_n arrow.t infinity$ with
each stopped process $M_(t and tau_n)$ a martingale.

A local martingale need not be a martingale. Two examples show what can go wrong.

#example(title: [A strict local martingale: $1 \/ |B|$ in $RR^3$])[
  Let $B$ be a 3-dimensional Brownian motion started at $x = (1, 0, 0)$. The function
  $u(y) = 1\/|y|$ is harmonic on $RR^3 without {0}$, and $B$ never hits $0$. By Itô's formula,
  $ 1 / (|B_t|) = 1 + integral_0^t nabla u(B_s) dot dif B_s, $
  a stochastic integral with no drift, hence a local martingale. Yet
  $ EE[1 / (|B_t|)] = 2 Phi(1 \/ sqrt(t)) - 1 arrow.b 0 quad (t -> infinity), $
  so its expectation is not constant: it is not a martingale. It is a
  supermartingale (as is every nonnegative local martingale, by Fatou).
]

#fig("int_strict_local", [$EE[1\/|B_t|]$ for 3-dimensional Brownian motion from $(1,0,0)$:
  exact formula and Monte Carlo. A true martingale would stay at $1$.], width: 80%)

#example(title: [A doubling strategy: $integral_0^1 H dif W = 1$ almost surely])[
  Let $X_t = integral_0^t (1 - s)^(-1) dif W_s$ for $t < 1$. Its quadratic variation
  $integral_0^t (1 - s)^(-2) dif s -> infinity$ as $t -> 1$, so (by the time-change theorem below) $X$
  is a Brownian motion run on an infinite clock inside $[0, 1)$. It therefore hits level $1$ at
  some time $tau < 1$ almost surely. Put $H_s = (1 - s)^(-1) ind_({s <= tau})$. Then
  $integral_0^1 H^2 dif s < infinity$ a.s. (as $tau < 1$) and
  $ integral_0^1 H_s dif W_s = X_tau = 1 quad "almost surely." $
  A fair game, played with an admissible-looking strategy, produces a sure gain of $1$.
  Of course $EE integral_0^1 H^2 dif s = infinity$: the strategy needs unbounded credit, since
  $X$ can go very negative before it reaches $1$.
]

#essence[
  The local martingale property says "fair over every bounded stretch of play". The
  martingale property says "fair overall". The gap is filled by strategies that bet
  ever larger amounts, possibly running through unbounded losses, and that is exactly
  what the condition $EE integral H^2 dif t < infinity$ (or a lower bound on wealth) forbids.
  In finance this is the reason for _admissibility_ conditions on trading strategies;
  in the Girsanov note it is the reason for _Novikov's condition_.
]

// ============================================================
= There is only one continuous martingale, up to a clock

#theorem(title: [Lévy's characterisation, [KS 3.3.16; Øks 8.6.1]])[
  A continuous local martingale $M$ with $M_0 = 0$ and $qv(M)_t = t$ is a Brownian motion.
]

The assumption is purely about the quadratic variation, yet the conclusion is that $M$ is
_Gaussian_ with _independent increments_. Normality is not assumed; it is forced. (Proof idea:
by Itô's formula $exp(i theta M_t + theta^2 t \/ 2)$ is a bounded martingale, which identifies the
conditional characteristic function of the increments.)

#theorem(title: [Dambis–Dubins-Schwarz, [KS 3.4.6]])[
  If $M$ is a continuous local martingale with $M_0 = 0$ and $qv(M)_infinity = infinity$, and
  $T(s) = inf{t : qv(M)_t > s}$, then $B_s := M_(T(s))$ is a Brownian motion and
  $ M_t = B_(qv(M)_t). $
]

#fig("int_dds", [Left: $M = integral sigma dif W$ with time-varying $sigma$; it moves fast where $sigma$
  is large. Right: the same path plotted against $qv(M)_t$ looks like ordinary Brownian
  motion.])

#essence[
  Every continuous martingale is a Brownian motion running on its own clock
  $qv(M)$. Volatility is not a different kind of randomness; it is the _speed of time_.
  This explains why quadratic variation is the only parameter that matters, and it is
  how one-dimensional SDEs $dif X = sigma(X) dif W$ are solved by time change in the last note.
]

A related fact: in the Brownian filtration, every square-integrable martingale is a
stochastic integral $M_t = M_0 + integral_0^t H dif W$ (martingale representation,
[KS 3.4.15; Øks 4.3.4]). The Brownian filtration has exactly one source of randomness,
and every fair game is a trading strategy in it.

// ============================================================
= Beyond $C^2$: Tanaka's formula and local time

What does Itô's formula say for $f(x) = |x|$? Formally $f'(x) = sgn(x)$ and
$f'' = 2 delta_0$, so
$ |W_t| = integral_0^t sgn(W_s) dif W_s + 1/2 integral_0^t 2 delta_0 (W_s) dif s. $
The last term is "the time spent at $0$", which is zero in Lebesgue measure (first note)
but should not vanish. Making it rigorous gives

#theorem(title: [Tanaka's formula, [KS (3.6.13); Øks Exercise 4.10]])[
  $ |W_t| = integral_0^t sgn(W_s) dif W_s + L_t, quad
    L_t = lim_(epsilon -> 0) 1 / (2 epsilon) "Leb"{s <= t : |W_s| < epsilon}. $
  $L$ is continuous, nondecreasing, and increases only on the zero set ${t : W_t = 0}$.
  (Karatzas–Shreve normalise local time as $L^("KS")_t = L_t \/ 2$.)
]

#fig("int_tanaka", [$|W|$ splits into a martingale part (green) and the local time (red),
  which grows only when $W$ is at $0$. The dotted curve is the occupation-time
  approximation with $epsilon = 0.01$.])

#essence[
  The Itô correction of a convex function concentrates where the function bends.
  For $|x|$ it bends only at $0$, so the correction is a clock that runs only while $W$ is
  at $0$: local time. It measures the fractal zero set that Lebesgue measure cannot see.
  It also shows that $integral sgn(W) dif W = |W| - L$ is a function of $|W|$ alone, which is
  the key to Tanaka's SDE in the last note.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Phenomenon*], [*One-line reason*],
  [no pathwise integral], [infinite variation of $W$],
  [evaluation point matters], [$sum (Delta W)^2 -> T$, not $0$],
  [Itô = left point], [bet placed before the move $=>$ martingale],
  [Itô isometry], [adaptedness makes increments orthogonal],
  [Itô correction], [second-order Taylor term $(Delta W)^2 approx Delta t$ survives],
  [local $!=$ true martingale], [unbounded bets (doubling) or mass escaping ($1\/|B|$)],
  [Lévy / DDS], [continuous martingales are Brownian motion on the clock $qv(M)$],
  [local time], [the Itô correction of $|x|$ lives on the zero set],
)

#references
