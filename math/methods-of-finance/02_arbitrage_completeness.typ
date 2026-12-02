#import "common.typ": *

#show: portfolio.with(
  "Arbitrage, Martingale Measures and Completeness",
  subtitle: "Methods of Mathematical Finance II — why prices are expectations",
  author: "Leo",
  reference: [Karatzas & Shreve, _Methods of Mathematical Finance_, §1.4–1.6],
)

= What this note is for

The central result of mathematical finance has two halves. _No arbitrage_ forces the
existence of a "risk-neutral" probability measure under which discounted prices are
martingales. _Completeness_ (every claim can be replicated) is equivalent to that
measure being unique, and in the Brownian model to "as many stocks as sources of
noise". Together they say: the price of a claim is the risk-neutral expectation of its
discounted payoff, and there is a portfolio that delivers it.

This note follows [MMF §1.4–1.6]. The emphasis is on _why_ each step holds: where the
market price of risk comes from, what the measure change actually changes, and why
completeness needs a martingale representation in the _original_ filtration.

// ============================================================
= Arbitrage

#definition(title: [Arbitrage, viability, #MMF("1.4.1")])[
  A tame, $0$-financed portfolio $pi$ is an _arbitrage opportunity_ if its gains satisfy
  $ G(T) >= 0 "a.s." quad "and" quad PP[G(T) > 0] > 0. $
  A market with no arbitrage opportunities is _viable_.
]

An arbitrage is a free lottery ticket: no initial capital, no risk of loss, some chance of
gain. It is not "a high expected return".

#example(title: [A market that is not viable, #MMF("§1.4")])[
  Take $N = D = 1$, $r = delta = 0$, $sigma = 1$, and $b(t) = 1 \/ Q(t)$, where $Q$ solves
  $ dif Q(t) = (1 / Q(t) - 2) dif t + dif W(t), quad Q(0) = 1. $
  Under the equivalent measure that makes $W(t) - 2 t$ a Brownian motion, $dif Q = Q^(-1) dif t + dif (W - 2t)$, so $Q$ is a
  three-dimensional Bessel process and never hits $0$; by equivalence $Q > 0$ under $PP$ too. The constant portfolio $pi equiv 1$ has $dif G = b dif t + dif W = dif Q + 2 dif t$, i.e.
  $ G(t) = Q(t) + 2 t - 1. $
  Since $Q > 0$, $G(t) > -1$ for all $t$ (so $pi$ is tame) and $G(1) = Q(1) + 1 >= 1$.
  Starting from nothing, the investor ends with at least $1$ almost surely.
]

#fig("arb_bessel", [The non-viable market. Left: gains of the buy-and-hold portfolio; they
  never fall below the credit line $-1$. Right: $G(1) >= 1$ on every path.])

#intuition[
  Here the risk premium $b = 1 \/ Q$ explodes exactly when the stock is about to fall
  (when $Q$ is near $0$). The drift then pushes the price up faster than the noise can push it
  down. The reward per unit of risk, $b \/ sigma$, is not square-integrable in time, and that is
  the defect identified by the next theorem.
]

// ============================================================
= The market price of risk

#theorem(title: [Viability forces a market price of risk, #MMF("1.4.2")])[
  If $M$ is viable, there is a progressively measurable $RR^D$-valued process $theta$ such that
  $ b(t) + delta(t) - r(t) one = sigma(t) theta(t) quad "for Lebesgue-a.e." t, "a.s." $
]

#proof[
  (Idea.) Suppose that on a set of positive $dif t times dif PP$ measure the risk premium is _not_ in
  the range of $sigma(t)$. Then there is a vector $pi(t)$ orthogonal to the range of $sigma(t)$ (so $pi' sigma = 0$)
  but not to the risk premium (so $pi'(b + delta - r one) != 0$); choose its sign so the product is
  positive. This portfolio has no Brownian term at all, $dif (G \/ S_0) = S_0^(-1) pi'(b + delta - r one) dif t >= 0$, and
  strictly positive drift on a non-null set: an arbitrage. Lemmas 1.4.6–1.4.7 make the choice
  of $pi$ measurable.
]

#essence[
  If a direction of trading carries _no risk_, it must carry _no premium_: otherwise one would
  load up on it for free. So the risk premium must be a combination of the noise
  loadings, $b + delta - r one = sigma theta$, and $theta$ is the price the market pays _per unit of each
  Brownian risk_. It is the same for all assets. When $sigma$ is invertible, $theta = sigma^(-1)(b + delta - r one)$
  is uniquely determined.
]

// ============================================================
= Standard markets and the martingale measure

Given $theta$, define
$ Z_0(t) = exp(- integral_0^t theta'(s) dif W(s) - 1/2 integral_0^t norm(theta(s))^2 dif s), quad W_0(t) = W(t) + integral_0^t theta(s) dif s. $

#definition(title: [Standard market, #MMF("1.5.1")])[
  $M$ is _standard_ if it is viable, $N <= D$, $integral_0^T norm(theta(t))^2 dif t < infinity$ a.s., and the local martingale
  $Z_0$ is a true martingale. Then
  $ PP_0(A) = EE[Z_0(T) ind_A], quad A in F(T), $
  is the _standard martingale measure_, and by Girsanov's theorem $W_0$ is a $PP_0$-Brownian motion.
]

Under $PP_0$ the risk premium is absorbed into the noise: with $dif W = dif W_0 - theta dif t$,
$ dif (G(t) / S_0(t)) = 1 / S_0(t) pi'(t) [(b + delta - r one - sigma theta) dif t + sigma dif W_0(t)] = 1 / S_0(t) pi'(t) sigma(t) dif W_0(t). $
Discounted gains are $PP_0$-local martingales. In particular every stock, with dividends
reinvested, has discounted price
$ S_n (t) / S_0(t) exp(integral_0^t delta_n (u) dif u) = S_n (0) exp(sum_d integral_0^t sigma_(n d) dif W_0^((d)) - 1/2 sum_d integral_0^t sigma_(n d)^2 dif u), $
a $PP_0$-local martingale, and a martingale under Novikov's condition #MMF("Remark 1.5.11").

#theorem(title: [Discounted wealth is a supermartingale, #MMF("1.5.6")])[
  For any tame, $Gamma$-financed portfolio, the process
  $ X(t) / S_0(t) - Gamma(0) - integral_((0, t]) (dif Gamma(u)) / S_0(u) $
  is a $PP_0$-local martingale bounded from below, hence a supermartingale. In particular
  $ EE_0[X(T) / S_0(T) - integral_((0, T]) (dif Gamma(u)) / S_0(u)] <= Gamma(0), $
  with equality iff the process is a $PP_0$-martingale.
]

Portfolios for which equality holds are called _martingale-generating_ #MMF("1.5.9"). For
$Gamma equiv 0$ the theorem gives $EE_0[G(T) \/ S_0(T)] <= 0$ for every tame $pi$: a standard market is viable
#MMF("Remark 1.5.10").

#fig("arb_measures", [One stock with constant coefficients. Left: the law of $S(T)$ under $PP$ (drift
  $b$) and under $PP_0$ (drift $r$). Same possible paths, different weights. Right: the state-price
  density $H_0(T) = Z_0(T) \/ S_0(T)$ as a function of $S(T)$. Bad outcomes (low $S(T)$) are expensive,
  good ones cheap.])

#essence[
  The measure change does not change _what can happen_ (the measures are equivalent). It
  changes _how likely_ each path is, so that every traded asset earns exactly the riskless
  rate on average. This is a bookkeeping device: $PP_0$ is not anyone's belief. In terms of the
  real measure, the same statement uses the _state-price density_
  $ H_0(t) = Z_0(t) / S_0(t) quad #MMF("Remark 1.5.8"): quad EE[H_0(T) X(T)] <= X(0) "for" Gamma equiv X(0). $
  $H_0$ is large in bad states, and it is the price today of one unit of money paid in that state.
]

#pitfall[
  "No arbitrage $<=>$ an equivalent martingale measure exists" is _not_ literally true in this
  generality. The theorem above gives "standard $=>$ viable" and Theorem 1.4.2 gives
  "viable $=>$ $theta$ exists", but $Z_0$ need not be a martingale, and when it is not there is no $PP_0$ (the
  strict local martingales of the stochastic-integration notes). The precise equivalence
  (Delbaen–Schachermayer) needs "no free lunch with vanishing risk", a strengthening
  of no arbitrage. The book sidesteps this by _assuming_ the market is standard.
]

// ============================================================
= Completeness

#definition(title: [Financeable claims, complete markets, #MMF("1.6.1")])[
  Let $B$ be $F(T)$-measurable with $B \/ S_0(T)$ bounded below and $x := EE_0[B \/ S_0(T)] < infinity$.
  + $B$ is _financeable_ if there is a tame, $x$-financed portfolio with $X(T) = B$ a.s., i.e.
    $ B / S_0(T) = x + integral_0^T 1 / S_0(u) pi'(u) sigma(u) dif W_0(u). $
  + $M$ is _complete_ if every such $B$ is financeable.
]

For a financeable $B$, the wealth process is unique and is given by
$ X(t) / S_0(t) = EE_0[B / S_0(T) | F(t)], quad 0 <= t <= T. $
It is at the same time _the_ price process of $B$: any other price at time $t$ would let the seller
or the buyer make an arbitrage.

#example(title: [Why the initial capital must be exactly $x$, #MMF("1.6.5")])[
  Let $N = 1$, $D = 2$, $r = b = delta = 0$, $sigma = (1, 0)$: the stock sees only $W^((1))$. With
  $I(t) = integral_0^t (T - s)^(-1\/2) dif W^((1))(s)$ as in the doubling example, let
  $ tau = inf{t : 2 + I(t) = exp(W^((2))(t) - t \/ 2)} and T, quad B = 2 + I(tau) = exp(W^((2))(tau) - tau \/ 2). $
  The tame portfolio $(T - t)^(-1\/2) ind_({t <= tau})$ (gains $>= -2$) produces $B$ from $y = 2$. But $EE B = 1 < 2$: the
  discounted wealth is a supermartingale, not a martingale. And $B$ is _not_ financeable from
  $x = 1$: that would require representing the $W^((2))$-martingale $exp(W^((2))(t and tau) - (t and tau) \/ 2)$ as a stochastic
  integral against $W^((1))$, which is impossible (the two have different cross-variation with $W^((2))$).
]

#fig("cmp_example", [Example 1.6.5. Solid: the tame wealth $2 + I(t)$, started at $y = 2$. Dashed: the
  $W^((2))$-martingale $exp(W^((2))(t) - t \/ 2)$, started at $1$. They meet at $tau$ (dots), and $B$ is their common
  value. Trading only in $W^((1))$, one reaches $B$ from $2$ but not from its fair value $1$.])

This is why Definition 1.6.1 insists on the initial capital $x = EE_0[B \/ S_0(T)]$: with more capital,
strange claims can be "replicated" by tame strategies whose wealth is a strict
supermartingale. Only martingale wealth processes give prices.

#theorem(title: [Characterisation of completeness, #MMF("1.6.6")])[
  A standard market is complete if and only if $N = D$ and $sigma(t)$ is nonsingular for
  Lebesgue-a.e. $t$, almost surely.
]

#proof[
  (Sufficiency, #MMF("1.6.8").) Given $B$, the $PP_0$-martingale $M_0(t) = EE_0[B \/ S_0(T) | F(t)]$ must be written as
  $M_0(0) + integral_0^t phi' dif W_0$. Then $pi'(t) = S_0(t) phi'(t) sigma(t)^(-1)$ does the job, provided $sigma$ is invertible.
  The representation is Lemma 1.6.7, explained below.

  (Necessity, idea.) If $N < D$ or $sigma$ is singular on a non-null set, there is a direction of the
  noise $W$ that no portfolio can trade. A claim driven by that direction, like $B$ above, has a
  martingale that cannot be written as $integral pi' sigma dif W_0$.
]

== The subtle step: representation in the wrong filtration

#lemma(title: [Martingale representation under $PP_0$, #MMF("1.6.7")])[
  Every $PP_0$-martingale $M_0$ with respect to ${F(t)}$ can be written as $M_0(t) = M_0(0) + integral_0^t phi'(s) dif W_0(s)$ with
  $integral_0^T norm(phi)^2 dif s < infinity$ a.s.
]

The usual martingale representation theorem needs the filtration to be generated by
the Brownian motion one integrates against. But ${F(t)}$ is generated by $W$, not by $W_0$, and the
two filtrations can differ (since $W_0 = W + integral theta$ and $theta$ may depend on $W$ in a complicated way).

#proof[
  Go back to $PP$, where the representation theorem _does_ apply. By Bayes' rule,
  $N(t) := Z_0(t) M_0(t) = EE[Z_0(T) M_0(T) | F(t)]$ is a $PP$-martingale in the filtration of $W$, so
  $N(t) = N(0) + integral_0^t psi' dif W$. Itô's formula for $M_0 = N \/ Z_0$ gives
  $ dif M_0(t) = 1 / Z_0(t) [psi(t) + N(t) theta(t)]' dif W_0(t), $
  so $phi = (psi + N theta) \/ Z_0$ works.
]

#essence[
  Completeness is a counting statement: $D$ independent sources of risk need $D$
  independent instruments, and then every risk has a price and a hedge. The proof hides a
  measure-theoretic subtlety: the hedge is built in the filtration of the _original_ noise $W$,
  even though prices are computed under $PP_0$ with the noise $W_0$. Bayes' rule moves the
  problem back to $PP$ and Itô's formula moves it forward again.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [Bessel example], [premium $1 \/ Q$ explodes when the stock is about to fall],
  [viable $=>$ $b + delta - r one = sigma theta$], [a riskless direction with a premium is an arbitrage],
  [$PP_0$], [Girsanov with $theta$; discounted gains become local martingales],
  [standard $=>$ viable], [tame $=>$ discounted gains are $PP_0$-supermartingales],
  [state-price density $H_0 = Z_0 \/ S_0$], [price of money in each state, under $PP$],
  [price $= EE_0[B \/ S_0(T) | F(t)]$], [martingale-generating replication, else arbitrage],
  [Example 1.6.5], [extra capital + tameness can "replicate" non-financeable claims],
  [complete $<=>$ $N = D$, $sigma$ invertible], [one instrument per source of risk],
  [Lemma 1.6.7], [represent under $PP$ in the filtration of $W$, then transform],
)

#references
