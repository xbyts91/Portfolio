#import "common.typ": *

#show: portfolio.with(
  "European Contingent Claims",
  subtitle: "Methods of Mathematical Finance III — pricing by replication",
  author: "Leo",
  reference: [Karatzas & Shreve, _Methods of Mathematical Finance_, §2.1–2.4],
)

= What this note is for

In a complete market every contract can be manufactured from the stocks and the
money market. Its price is therefore not a matter of opinion: it is the cost of the
manufacturing process, and any other price is an arbitrage. This note derives the
pricing formula for general European claims [MMF §2.2], applies it to forwards and
futures (§2.3) and to options in the constant-coefficient model (§2.4), and explains the
most surprising consequence: the price does not depend on the expected return $b$ of the
stock.

Throughout, $M$ is a _complete, standard_ market: $N = D$, $sigma$ invertible, with market price
of risk $theta$, martingale measure $PP_0$ and state-price density $H_0 = Z_0 \/ S_0$ (Note II).

// ============================================================
= The general pricing formula

#definition(title: [European contingent claim, #MMF("2.2.1")])[
  A _European contingent claim_ (ECC) is an integrable cumulative income process $C(t)$ with
  $C(0) = 0$. The _buyer_ pays a nonrandom $Gamma(0)$ at time $0$ and receives $C$; the _seller_ has income
  $Gamma(t) = Gamma(0) - C(t)$.
]

A payoff $B$ at time $T$ alone is the special case $C(t) = 0$ for $t < T$, $C(T) = B$. Continuous coupons or
dividends are other special cases. The seller wants a martingale-generating,
$Gamma$-financed portfolio with $X(T) >= 0$ a.s.: he wants to deliver everything he promised and
still be solvent.

#proposition(title: [Value of a European claim, #MMF("2.2.3"), #MMF("Remark 2.2.4")])[
  The value at time $t$ of the ECC $C$ (the smallest $F(t)$-measurable amount with which a seller can
  hedge the remaining obligation) is
  $ V^"ECC"(t) = S_0(t) dot EE_0[integral_((t, T]) (dif C(u)) / S_0(u) | F(t)] = 1 / H_0(t) EE[integral_((t, T]) H_0(u) dif C(u) | F(t)]. $
  For a single payoff $B$ at $T$: $V^"ECC"(t) = S_0(t) EE_0[B \/ S_0(T) | F(t)]$.
]

#proof[
  _Lower bound._ If $pi$ is martingale-generating and the seller's wealth satisfies $X(T) >= 0$, taking
  $PP_0$-conditional expectations in the discounted wealth equation gives
  $X(t) \/ S_0(t) >= EE_0[integral_((t, T]) dif C \/ S_0 | F(t)]$.

  _Attainment._ By completeness, $S_0(T) integral_((0, T]) dif C \/ S_0$ is financeable: there is $hat(pi)$ with
  $integral_((0, T]) dif C \/ S_0 = x + integral_0^T S_0^(-1) hat(pi)' sigma dif W_0$, $x = EE_0[integral dif C \/ S_0]$. Starting from $x$ and paying out $C$, this
  portfolio ends with exactly $0$, and its wealth at time $t$ is the right-hand side of the formula.
]

The portfolio $hat(pi)$ is the _hedging portfolio_ #MMF("2.2.6"). Its stock holdings are read off from the
martingale representation: by #MMF("Remark 2.2.7"),
$ hat(pi)'(t) sigma(t) dif W_0(t) = S_0(t) dot dif_t (EE_0[integral_((0, T]) (dif C(u)) / S_0(u) | F(t)]). $

#essence[
  Price $=$ cost of replication $=$ risk-neutral expected discounted cash flow. The three are
  the same number for one reason: discounted wealth of a martingale-generating
  portfolio is a $PP_0$-martingale, so its value today is the $PP_0$-expectation of its value later. The
  measure $PP_0$ is a computational device for the cost of replication; no one has to believe in it.
]

// ============================================================
= Forwards and futures

A _forward contract_ obliges the holder to buy an asset worth $B$ at time $T$ for a price $q$ fixed today.
Its value is $V^"FC"(t; q) = S_0(t) EE_0[(B - q) \/ S_0(T) | F(t)]$. The _forward price_ $f(t)$ is the $q$ for which a new
contract is worth $0$ #MMF("2.3.2"):
$ f(t) = EE_0[B \/ S_0(T) | F(t)] / EE_0[1 \/ S_0(T) | F(t)]. $

#example(title: [Forward on a stock with dividend rate $delta$, after #MMF("2.3.4")])[
  With constant $r$ and $delta$, $e^(-(r - delta) t) S(t)$ is a $PP_0$-martingale, so $f(t) = e^((r - delta)(T - t)) S(t)$. The
  replicating strategy is static: at time $0$ buy $e^(-delta T)$ shares (dividends are reinvested, so this
  grows to one share) and borrow $e^(-r T) q$.
]

A _futures contract_ is marked to market continuously: it costs nothing to enter, and the
holder receives the changes $dif phi(t)$ of the _futures price_ $phi(t)$, which must therefore keep the
contract value at zero at all times, with $phi(T) = B$.

#theorem(title: [Futures price, #MMF("2.3.7"), #MMF("2.3.9")])[
  Under suitable integrability, the futures price process is $phi(t) = EE_0[B | F(t)]$, and
  $ f(t) = phi(t) + (Cov_0[B, 1 \/ S_0(T) | F(t)]) / (EE_0[1 \/ S_0(T) | F(t)]). $
  So forward and futures prices coincide when interest rates are deterministic, and in
  general differ by the covariance between the asset and the discount factor.
]

#intuition[
  A futures position is settled continuously, so its gains are reinvested at the
  prevailing interest rate. If the asset tends to go up when rates go up ($B$ and $1 \/ S_0(T)$
  negatively correlated), the long futures position earns its gains when they can be
  invested at high rates, which is an advantage the forward does not have. The futures price
  must be correspondingly higher. Note that $phi$ is a $PP_0$-martingale _without_ discounting.
]

// ============================================================
= Constant coefficients: Black–Scholes

Now let $r$, $delta$, $sigma$ be constant and $A equiv 0$; $b$ may be anything. Under $PP_0$,
$ S_n (u) = S_n (t) exp((r - delta_n - a_(n n) \/ 2)(u - t) + sum_d sigma_(n d)(W_0^((d))(u) - W_0^((d))(t))), quad a = sigma sigma'. $
For a claim $B = phi(S(T))$, the value is $V^"ECC"(t) = u(T - t, S(t))$ with
$ u(s, x) = e^(-r s) EE_0[phi(S(s)) | S(0) = x], $
which by Feynman–Kac solves the _Black–Scholes equation_ #MMF("(2.4.8)")
$ (partial u) / (partial s) = 1/2 sum_(n, l) a_(n l) x_n x_l (partial^2 u) / (partial x_n partial x_l) + sum_n (r - delta_n) x_n (partial u) / (partial x_n) - r u, quad u(0, x) = phi(x). $
The hedging portfolio holds $hat(pi)_n (t) = S_n (t) partial_(x_n) u(T - t, S(t))$ in stock $n$ #MMF("(2.4.9)"): that is $partial_(x_n) u$ _shares_.

#example(title: [European call, #MMF("2.4.1")])[
  For $C(T) = (S_1(T) - q)^+$,
  $ u^"EC"(s, x; q) = x e^(-delta_1 s) Phi(rho_+(s, x)) - q e^(-r s) Phi(rho_-(s, x)), quad
    rho_(plus.minus) = (log(x \/ q) + (r - delta_1 plus.minus a_(11) \/ 2) s) / sqrt(s a_(11)). $
  This is the Black–Scholes(–Merton) formula. The hedge holds $e^(-delta_1 s) Phi(rho_+)$ shares and _always
  borrows_: $hat(pi)_0 <= 0$ #MMF("Exercise 2.4.2").
]

#fig("eu_bs", [Left: call value as a function of the stock price for several times to maturity
  ($q = 1$, $r = 0.03$, $sigma = 0.25$, $delta = 0$); it decreases to the payoff as maturity approaches. Right: the
  number of shares in the hedge, $partial u \/ partial x = Phi(rho_+)$. Close to maturity the hedge is nearly all-or-nothing.])

#example(title: [Put–call parity and convex payoffs, #MMF("2.4.3"), #MMF("2.4.4")])[
  $(q - x)^+ = (x - q)^+ - (x - q)$, so a put is a call minus a forward:
  $u^"EP" = u^"EC" - u^"FC"$, $u^"FC"(s, x; q) = e^(-delta_1 s) x - e^(-r s) q$. More generally, any convex $phi$ is a
  superposition of calls,
  $ phi(x) = phi(0) + D^+ phi(0) x + integral_((0, infinity)) (x - q)^+ mu(dif q), quad mu((a, b]) = D^+ phi(b) - D^+ phi(a), $
  so its price is the same superposition of call prices.
]

== Why the expected return does not matter

The formula involves $r$, $delta$ and $sigma$ but not $b$. Two investors who disagree about how fast the
stock will grow, but agree on its volatility, agree on the option price.

#fig("eu_hedge", [Discrete-time delta hedging of a call over one year. Left: distribution of the
  final hedging error (wealth minus payoff), starting from the Black–Scholes price, with 12 and
  252 rebalancings. Right: its standard deviation decays like $n^(-1\/2)$, and is the same whether
  the stock's real drift is $b = r$ or $b = 0.20$.])

#essence[
  The hedger holds $partial_x u$ shares and is short the option. Over $[t, t + dif t]$ the two positions
  move by $partial_x u dot dif S$ and $-dif u = -(partial_x u dif S + 1/2 sigma^2 S^2 partial_(x x) u dif t + dots)$: the $dif S$ terms cancel, and with
  them every trace of $b$, which enters only through $dif S$. What remains is driven by $(dif S)^2 = sigma^2 S^2 dif t$,
  which is _deterministic_ (the quadratic variation fact of the Brownian motion note). So
  the hedge is riskless, and the price only sees $sigma$. The measure change to $PP_0$ is the
  formal version of this cancellation.
]

#pitfall[
  "The option price does not depend on $b$" does _not_ mean the option's _expected return_ is $r$, or
  that $b$ is irrelevant to someone holding the option unhedged. Under $PP$ an option is a
  leveraged position in the stock and earns more than the stock when $b > r$. The independence
  is a statement about the _replication cost_ only.
]

// ============================================================
= A path-dependent claim

The general formula covers payoffs that depend on the whole path, not just $S(T)$. Then
there is no PDE in $(t, S(t))$ alone. The book writes $B = G(W_0)$ as a functional of the $PP_0$-Brownian path and
obtains the hedge from the Clark formula #MMF("Appendix E"): $hat(pi)_1(t) = sigma^(-1) e^(-r(T - t)) EE_0[partial G(W_0; (t, T]) | F(t)]$,
where $partial G(W_0; (t, T])$ is the derivative of $G$ with respect to perturbations of the path after time $t$.

#example(title: [Look-back option, #MMF("2.4.5")])[
  For one stock and $C(T) = max_(0 <= t <= T) S(t)$, with $nu = r \/ sigma - sigma \/ 2$,
  $ V^"LBO"(0) = e^(-r T) S(0) {1 + sigma integral_0^infinity e^(sigma b) [1 - Phi((b - nu T) / sqrt(T))] dif b
    + sigma integral_0^infinity e^(b(2 nu + sigma)) [1 - Phi((b + nu T) / sqrt(T))] dif b}. $
  The proof uses the joint law of Brownian motion with drift and its running maximum,
  which comes from the reflection principle.
]

#fig("eu_lookback", [Left: the look-back value as a function of $sigma$ ($S(0) = 1$, $r = 0.03$, $T = 1$), from the
  formula and from Monte Carlo with 2000 monitoring dates. Monte Carlo sits slightly below at
  high volatility because a discretely monitored maximum misses part of the peak. For scale,
  the dotted line is $S(0)$ plus an at-the-money call. Right: the payoff depends on the running
  maximum (red), not on the final price.])

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [$V(t) = S_0(t) EE_0[integral_((t, T]) dif C \/ S_0 | F(t)]$], [cost of the replicating portfolio; anything else is arbitrage],
  [hedge from martingale representation], [completeness (Note II)],
  [forward price], [ratio of two $PP_0$-expectations],
  [futures price $= EE_0[B | F(t)]$], [daily settlement keeps the contract value at $0$],
  [forward $-$ futures], [covariance of $B$ with the discount factor],
  [Black–Scholes PDE], [Feynman–Kac for the $PP_0$-diffusion],
  [no $b$ in the price], [$dif S$ cancels in the hedge; $(dif S)^2$ is deterministic],
  [call hedge borrows], [$x partial_x u >= u$ for the call],
  [convex payoff $=$ portfolio of calls], [second derivative of $phi$ is a measure on strikes],
  [look-back], [reflection principle; hedge via the Clark formula],
)

#references
