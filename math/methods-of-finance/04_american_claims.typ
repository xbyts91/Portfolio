#import "common.typ": *

#show: portfolio.with(
  "American Contingent Claims",
  subtitle: "Methods of Mathematical Finance IV — optimal stopping and free boundaries",
  author: "Leo",
  reference: [Karatzas & Shreve, _Methods of Mathematical Finance_, §2.5–2.7, App. D],
)

= What this note is for

An American option can be exercised at any time the holder chooses. The seller must
therefore hedge against _every_ exercise strategy at once, including ones that use
information the seller does not have. The answer is clean: the price is the value of an
optimal stopping problem under $PP_0$, the hedge comes from the Doob–Meyer decomposition of
its Snell envelope, and the optimal exercise rule is "stop when the claim is worth no more
alive than dead". For calls and puts this becomes a free-boundary problem whose
solution shows two opposite phenomena: an American call on a non-dividend stock is
never exercised early, while an American put sometimes must be.

// ============================================================
= The value of an American claim

#definition(title: [American contingent claim, #MMF("2.5.1")])[
  An _American contingent claim_ (ACC) is a pair $(C, L)$: a cumulative income process $C$ (paid
  until exercise) and an adapted RCLL _lump-sum settlement process_ $L$. If the buyer exercises at the
  stopping time $tau$, he receives $C(dot and tau)$ and $L(tau)$. The _discounted payoff process_
  $ Y(t) = integral_((0, t]) (dif C(u)) / S_0(u) + L(t) / S_0(t) $
  is assumed continuous, bounded below and with $EE_0[sup_t Y(t)] < infinity$.
]

An American call has $C equiv 0$, $L(t) = (S(t) - q)^+$; a put $L(t) = (q - S(t))^+$. The seller, having received $gamma$,
must have wealth at least $L(t)$ at every $t$ in case the buyer exercises then. In discounted form this is
#MMF("(2.5.6)")
$ Y(t) <= gamma + integral_0^t 1 / S_0(u) pi'(u) sigma(u) dif W_0(u) quad "for all" t in [0, T], "a.s." $
and the _value_ $V^"ACC"(0)$ is the smallest $gamma$ for which some martingale-generating $pi$ achieves this #MMF("2.5.2").

#theorem(title: [Price of an American claim, #MMF("2.5.3")])[
  $ V^"ACC"(0) = sup_(tau in cal(S)_(0, T)) EE_0[Y(tau)], $
  the supremum over all stopping times with values in $[0, T]$. The supremum is attained at
  $ tau^* = inf{t in [0, T) : xi(t) = Y(t)} and T, quad xi(t) = esssup_(tau in cal(S)_(t, T)) EE_0[Y(tau) | F(t)], $
  and there is a hedging portfolio $hat(pi)$ with $Y(tau^*) = V^"ACC"(0) + integral_0^(tau^*) S_0^(-1) hat(pi)' sigma dif W_0$.
]

#proof[
  The _Snell envelope_ $xi$ is the smallest $PP_0$-supermartingale dominating $Y$ #MMF("Appendix D"). By
  Doob–Meyer, $xi = M - Lambda$ with $M$ a martingale and $Lambda$ continuous, nondecreasing, $Lambda(0) = 0$. By
  completeness, $M(T)$ is replicable: $M(t) = xi(0) + integral_0^t S_0^(-1) hat(pi)' sigma dif W_0$. Then
  $ Y(t) <= xi(t) = M(t) - Lambda(t) <= xi(0) + integral_0^t S_0^(-1) hat(pi)' sigma dif W_0, $
  so $gamma = xi(0)$ suffices, and $V^"ACC"(0) <= xi(0) = sup_tau EE_0 Y(tau)$. Conversely, if $gamma$ and $pi$ hedge, then taking
  $PP_0$-expectations at any stopping time $tau$ gives $EE_0 Y(tau) <= gamma$. Finally $Lambda(tau^*) = 0$, so the second inequality is
  an equality up to $tau^*$, and at $tau^*$ the first one is too.
]

#essence[
  Two different problems have the same answer. The _buyer_ faces an optimal stopping
  problem: choose $tau$ to maximise $EE_0 Y(tau)$. The _seller_ faces a superhedging problem: find the
  cheapest portfolio that dominates $Y$ at all times. The Snell envelope solves both. Its
  martingale part is what the seller replicates; its decreasing part $Lambda$ is money the seller
  can _consume_ when the buyer fails to exercise optimally. $Lambda$ increases only on ${xi = Y}$, i.e. while the
  claim should already have been exercised: it is the value lost by waiting there.
]

#remark[
  The hedge works against any random time $tau$, even one that looks into the future
  #MMF("Remark 2.5.6"). The inequality $Y(t) <= xi(0) + integral_0^t dots$ holds for _all_ $t$ simultaneously, so it holds
  at any random time. A buyer with insider information can gain at the expense of
  others, but not at the expense of a properly hedged seller.
]

#pitfall[
  The price of an American claim is _not_ the expected payoff under the optimal exercise
  rule computed under $PP$. Both the expectation and the optimisation are under $PP_0$. Under
  the real measure the "optimal" time for a speculator could be quite different; the price
  is the cost of hedging against the worst case for the seller, which is the $PP_0$-optimal
  one.
]

The _early exercise premium_ is $e(0) = V^"ACC"(0) - V^"ECC"(0)$, the extra value of the right to
exercise early. If $Y$ is a $PP_0$-submartingale, optional sampling gives $EE_0 Y(tau) <= EE_0 Y(T)$, so $e(0) = 0$ and the
American claim is worth the same as its European counterpart [MMF §2.5].

// ============================================================
= The American call: never exercise early

#theorem(title: [#MMF("2.6.1")])[
  If the stock pays no dividends, $S_0$ is nondecreasing, and $sigma$ satisfies Novikov's condition,
  then an American call need not be exercised before maturity, and its value equals the
  European call value.
]

#proof[
  $Y(t) = (S(t) \/ S_0(t) - q \/ S_0(t))^+$. The first term is a $PP_0$-martingale (no dividends), the second is
  nonincreasing (rates nonnegative), and $x |-> x^+$ is convex and nondecreasing. By Jensen,
  $Y$ is a $PP_0$-submartingale, so $e(0) = 0$.
]

#intuition[
  Exercising early has two costs and no benefit. You pay the strike $q$ sooner (losing
  interest on it), and you give up the insurance the option provides if the stock falls.
  The only benefit of owning the stock rather than the option is receiving dividends, and
  there are none. With dividends, the trade-off changes and early exercise can be optimal.
]

== Perpetual calls

On an infinite horizon with no dividends, the American call is worth exactly the stock:
$V^"AC"(s; infinity) = S(s)$ #MMF("2.6.3"). The seller hedges by holding one share; the buyer can get arbitrarily
close to $S$ by waiting, but never reaches it, so there is _no optimal exercise time_ #MMF("Remark 2.6.4").

With constant $sigma > 0$, $delta > 0$ and $r > delta$ #MMF("(2.6.7)"), waiting has a cost (lost dividends), and the
answer is a threshold rule.

#theorem(title: [Perpetual American call with dividends, McKean, #MMF("2.6.7")])[
  Let $nu = (r - delta) \/ sigma - sigma \/ 2$ and $gamma = (-nu + sqrt(nu^2 + 2 r)) \/ sigma$, so $1 < gamma < r \/ (r - delta)$. Set $b = gamma q \/ (gamma - 1)$. Then
  $V^"AC"(t; infinity) = g(S(t))$ with
  $ g(x) = cases((b - q)(x \/ b)^gamma\, & 0 < x < b, x - q\, & x >= b,) $
  and it is optimal to exercise at $H_b = inf{t : S(t) >= b}$. The seller hedges by holding $S g'(S)$ in the stock #MMF("Remark 2.6.8").
]

#fig("am_call", [Left: the perpetual call value $g$ for three dividend rates. It meets the payoff
  $(x - q)^+$ tangentially at the exercise threshold $b$ (dots). As $delta -> 0$, $b -> infinity$ and $g$ increases to $x$
  (dotted), the no-dividend value. Right: $b$ as a function of $delta$ for $0 < delta < r$.])

The tangency is not a coincidence. $g$ is determined by requiring that it solve the ODE
$1/2 sigma^2 x^2 g'' + (r - delta) x g' - r g = 0$ below $b$ (power solutions $x^gamma$), match the payoff at $b$, _and_ have a
continuous derivative there. The last condition, _smooth fit_, picks out $b$: any other threshold
gives a smaller value.

// ============================================================
= The American put: a free boundary

Take $N = D = 1$, constant $sigma > 0$, $delta >= 0$, $r > 0$, and $S(t) = S(0) H(t)$ with $H(t) = exp(sigma W_0(t) + (r - delta - sigma^2\/2) t)$
#MMF("(2.7.1)–(2.7.3)"). The value with maturity $T$ and $S(0) = x$ is
$ p(T, x) = sup_(tau in cal(S)_(0, T)) EE_0[e^(-r tau) (q - x H(tau))^+]. $
It is continuous, at least the intrinsic value $(q - x)^+$ #MMF("2.7.1"), convex and nonincreasing in $x$,
and nondecreasing in $T$ #MMF("2.7.4"). Its exercise region is ${x <= c(T)}$, where $c(T)$ is the _optimal stopping
boundary_.

#theorem(title: [Free-boundary characterisation, #MMF("2.7.7"), #MMF("2.7.8")])[
  $(p, c)$ is the unique solution of
  $ cal(L) p = 0 "in" {x > c(T)}, quad p(T, c(T)) = q - c(T), \
    p(0, x) = (q - x)^+, quad p(T, x) -> 0 "as" x -> infinity, $
  where $cal(L) f = 1/2 sigma^2 x^2 f_(x x) + (r - delta) x f_x - r f - f_T$, with $p = q - x$ for $x <= c(T)$. Moreover the _smooth-fit_
  condition holds: $x |-> p(T, x)$ is $C^1$ across the boundary, with $p_x (T, c(T)) = -1$.
]

#fig("am_put", [Left: American put $p(1, x)$ (computed on a binomial tree), the European put and
  the intrinsic value, for $r = 0.06$, $sigma = 0.3$, $delta = 0$. Below $c(T)$ the American put equals $q - x$ and is
  exercised; above it, it lies strictly above the payoff and joins it with matching slope.
  The European put falls _below_ the payoff for small $x$. Right: the boundary $c(T)$ as a function of
  maturity for $delta = 0$ and $delta = 0.1 > r$; dashed lines are the perpetual limits.])

#theorem(title: [Where the boundary starts, and the premium, #MMF("2.7.9"), #MMF("2.7.10"), #MMF("2.7.11")])[
  The Snell envelope $xi(t) = e^(-r t) p(T - t, S(t))$ has Doob–Meyer decomposition $xi = M - Lambda$ with
  $ Lambda(t) = integral_0^t e^(-r u) (r q - delta S(u)) ind_({S(u) < c(T - u)}) dif u. $
  Consequently $c(0+) = q$ if $r >= delta$ and $c(0+) = r q \/ delta$ if $r < delta$, and
  $ p(T, x) = u^"EP"(T, x) + integral_0^T EE_0[e^(-r u) (r q - delta S(u)) ind_({S(u) < c(T - u)})] dif u. $
]

#essence[
  Exercising a put means handing over the stock and receiving $q$. Waiting for $dif t$ longer _costs_
  the interest $r q dif t$ that the strike would already be earning, and _gains_ the dividends
  $delta S dif t$ on the stock still held. Exercise is right exactly when this net carry $r q - delta S > 0$
  outweighs the option value of waiting. $Lambda$ accumulates precisely this net carry over the time spent in the exercise
  region, and the early-exercise premium is its expectation. Near maturity the option
  value of waiting vanishes, so the boundary starts where the carry changes sign, $S = r q \/ delta$, or
  at $q$ if that is larger.
]

The perpetual put ($T = infinity$) has the explicit solution #MMF("2.7.2")
$ p(x) = cases(q - x\, & 0 <= x <= c, (q - c)(x \/ c)^(tilde(gamma))\, & x > c,) quad c = tilde(gamma) q / (tilde(gamma) - 1), $
with $tilde(gamma) < 0$ the negative root of $1/2 sigma^2 gamma(gamma - 1) + (r - delta) gamma - r = 0$, and $c(T)$ decreases to this $c$ as $T -> infinity$.

#pitfall[
  For finite $T$ there is _no_ closed form for $c(T)$; it is characterised by a nonlinear
  integral equation obtained from the premium formula at $x = c(T)$. Numerical methods
  (binomial trees as in the figure, or solving the integral equation) are standard. The
  rigorous content of §2.7 is that the boundary exists, is continuous and monotone, and that
  $p$ is smooth enough for Itô's formula, which requires a mollification argument since $p_(x x)$
  jumps across the boundary.
]

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [$V^"ACC"(0) = sup_tau EE_0 Y(tau)$], [Snell envelope: buyer's stopping $=$ seller's superhedging],
  [hedge], [replicate the martingale part $M$; consume $Lambda$],
  [safe against insiders], [superhedging inequality holds for all $t$ at once],
  [$Y$ submartingale $=>$ no premium], [optional sampling],
  [call on non-dividend stock], [Jensen: discounted payoff is a submartingale],
  [perpetual call, $delta = 0$], [worth $S$, no optimal time],
  [perpetual call, $delta > 0$], [threshold $b$ from smooth fit],
  [put free boundary], [stop when $q - S$ cash is worth more than waiting],
  [$c(0+) = min(q, r q \/ delta)$], [sign change of the carry $r q - delta S$],
  [early exercise premium], [expected discounted carry earned in the exercise region],
)

#references
