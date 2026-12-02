#import "common.typ": *

#show: portfolio.with(
  "Incomplete and Constrained Markets",
  subtitle: "Methods of Mathematical Finance V — superhedging and dual processes",
  author: "Leo",
  reference: [Karatzas & Shreve, _Methods of Mathematical Finance_, §5.1–5.8],
)

= What this note is for

When a claim cannot be replicated, it has no unique arbitrage-free price. What remains
well defined is the cost of _dominating_ it: the smallest initial capital from which a
seller can trade (within the rules) and end with at least the claim, almost surely.
This _upper hedging price_ is the subject of [MMF, Ch. 5].

The book treats incompleteness as a special case of _portfolio constraints_: if some
stocks may not be traded, the market is incomplete; if the fraction of wealth in a stock
must stay in an interval, the market is constrained. Both are handled by one device, a
family of fictitious _auxiliary markets_ indexed by _dual processes_ $nu$, which play the role of
Lagrange multipliers. The main theorem says that the upper hedging price is the largest
of the prices in the auxiliary markets.

// ============================================================
= Constraints and their support function

Throughout, $N = D$ and $sigma$ is invertible, so the _unconstrained_ market is complete (Note II).
The investor's _portfolio proportions_ $p(t) = pi(t) \/ X(t)$ must lie in a closed convex set $K subset RR^N$ with $0 in K$.
The investor may also _consume_ (throw money away) through a nondecreasing process $C$.

#definition(title: [Support function and barrier cone, #MMF("(5.4.1)–(5.4.2)")])[
  $ zeta(nu) = sup_(p in K) (-p' nu), quad tilde(K) = {nu in RR^N : zeta(nu) < infinity}. $
  $zeta$ is convex, positively homogeneous and lower semicontinuous, and $p in K$ iff $zeta(nu) + p' nu >= 0$ for all $nu in tilde(K)$.
]

#example(title: [Constraint sets, #MMF("5.4.1")])[
  + No constraint, $K = RR^N$: $tilde(K) = {0}$.
  + No short sales, $K = [0, infinity)^N$: $tilde(K) = K$, $zeta = 0$ on $tilde(K)$.
  + _Incomplete market_, $K = {p : p_(M+1) = dots = p_N = 0}$ (stocks $M + 1, dots, N$ cannot be traded): $tilde(K) = {nu : nu_1 = dots = nu_M = 0}$,
    $zeta = 0$ on $tilde(K)$.
  + Rectangular, $K = product_n [alpha_n, beta_n]$ with $alpha_n <= 0 <= beta_n$: $tilde(K) = RR^N$ (if all bounds are finite), $zeta(nu) = sum_n (beta_n nu_n^- - alpha_n nu_n^+)$.
]

The characterisation $p in K <=> zeta(nu) + p' nu >= 0 thick forall nu in tilde(K)$ is the convex-duality fact that drives the chapter: a
constraint on $p$ is the same as a family of linear inequalities, one for each $nu$.

// ============================================================
= Auxiliary markets

#definition(title: [The market $M_nu$, #MMF("§5.5")])[
  For a dual process $nu$ (progressively measurable, $tilde(K)$-valued, with $EE integral_0^T (norm(nu)^2 + zeta(nu)) dif t < infinity$; the class $D$),
  let $M_nu$ have interest rate and mean rates of return
  $ r_nu = r + zeta(nu), quad b_nu = b + nu + zeta(nu) one. $
  Its market price of risk, density and state-price density are
  $ theta_nu = theta + sigma^(-1) nu, quad Z_nu = exp(- integral_0^t theta_nu' dif W - 1/2 integral_0^t norm(theta_nu)^2 dif s), quad H_nu = Z_nu / S_0^((nu)), $
  and the unconstrained price of a claim $B >= 0$ in $M_nu$ is $u_nu = EE[H_nu (T) B]$.
]

$nu = 0$ gives back the original market and the _unconstrained hedging price_ $u_0 = EE[H_0(T) B]$ #MMF("5.3.1").

#lemma(title: [Why auxiliary markets are cheaper to beat])[
  If $p(t) in K$, then a portfolio has the _same_ wealth in $M_nu$ as in $M$ if one adds the consumption
  $integral_0^t X (zeta(nu) + p' nu) dif s >= 0$. So constrained wealth in $M$ is wealth-with-consumption in every $M_nu$, and
  every hedge in $M$ costs at least $u_nu$.
]

#proof[
  Compare the wealth equations: in $M_nu$ the money market earns an extra $zeta(nu) X (1 - one' p) dif t$ and the
  stocks an extra $(nu + zeta(nu) one)' pi dif t$; the total extra is $X (zeta(nu) + p' nu) dif t$, which is nonnegative exactly
  because $p in K$ #MMF("(5.4.5)"). Then the budget constraint in the complete market $M_nu$,
  $EE[H_nu (T) X(T)] <= x$, gives $x >= EE[H_nu (T) B] = u_nu$ for any $x$ that hedges $B$ in $M$ #MMF("proof of 5.6.2").
]

// ============================================================
= The main result

#definition(title: [Upper hedging price, #MMF("5.3.1")])[
  $ h_"up"(K) = inf{x >= 0 : exists (C, pi) "with" p(t) in K "and" X^(x, C, pi)(T) >= B "a.s."}. $
]

#theorem(title: [Superhedging duality, #MMF("5.6.2")])[
  For any claim $B >= 0$,
  $ h_"up"(K) = sup_(nu in D) u_nu = sup_(nu in D) EE[H_nu (T) B]. $
  If the supremum $hat(u)$ is finite, there is a _superreplicating_ pair $(hat(C), hat(pi))$ with proportions in $K$, starting from $hat(u)$,
  whose wealth is the _upper hedging value process_
  $ hat(X)(t) = esssup_(nu in D) (EE[H_nu (T) B | F(t)]) / (H_nu (t)), quad hat(X)(T) = B. $
]

#proof[
  ($>=$) is the lemma above. ($<=$) is the hard part. One shows that $H_nu hat(X)$ is a supermartingale for
  every $nu$ (a dynamic programming property, #MMF("5.6.5")), takes its Doob–Meyer decomposition
  for $nu = 0$, represents the martingale part using completeness of $M$ to get $hat(pi)$, and lets the
  decreasing part be the consumption $hat(C)$. The supermartingale property for _all_ $nu$ is then used,
  with a measurable selection of $nu$ for each $p$ (Lemma 5.4.2), to prove $hat(p)(t) in K$.
]

#essence[
  The constraint is "priced" by penalising the market: in $M_nu$ the investor pays $zeta(nu) + p' nu >= 0$
  per unit of wealth for any feasible position, so dominating $B$ in $M$ is at least as hard as in
  any $M_nu$. Duality says this lower bound is sharp, exactly like a Lagrangian: the hardest
  auxiliary market is the true price. In the incomplete case $zeta = 0$ and $nu$ only changes the drift
  of the untraded stocks; the $PP_nu$ are then the equivalent measures that keep the _traded_
  discounted prices martingales, and the theorem reads "superhedging price $=$ the largest
  price over all martingale measures".
]

#remark[
  The superreplicating portfolio generally has $hat(C) != 0$: the seller ends with more than $B$ on some
  paths. If $hat(C) equiv 0$, $B$ is replicable within the constraints and $h_"up"$ is a genuine price. The book
  studies when an optimal dual process $hat(nu)$ attains the supremum (§5.8); then $hat(C) equiv 0$ and $hat(pi)$ is the
  ordinary hedge of $B$ in the single market $M_(hat(nu))$.
]

#pitfall[
  The upper hedging price is a _seller's_ number and is often uselessly high: in Example 7.3
  below it can be the whole stock price, or $infinity$. A buyer's _lower hedging price_ is defined
  symmetrically (with an infimum over auxiliary markets under further conditions, §5.9),
  and any price strictly between the two is consistent with no arbitrage. Choosing one
  needs extra input, such as a utility function (Chapters 3, 4 and 6 of the book).
]

// ============================================================
= Constant coefficients: the face-lifted payoff

Assume constant $r$ and $sigma$, $delta = 0$, $A = 0$, and a claim $B = phi(S(T))$ with $phi >= 0$ lower semicontinuous and of
polynomial growth.

#theorem(title: [#MMF("5.7.1")])[
  Let
  $ hat(phi)(x) = sup_(nu in tilde(K)) [e^(-zeta(nu)) phi(x_1 e^(-nu_1), dots, x_N e^(-nu_N))]. $
  Then the upper hedging value process is the _unconstrained_ Black–Scholes price of $hat(phi)$:
  $ hat(X)(t) = e^(-r(T - t)) EE_0[hat(phi)(S(T)) | F(t)] = u(T - t, S(t); hat(phi)). $
]

So the constrained problem for $phi$ is an unconstrained problem for the "face-lifted" payoff $hat(phi) >= phi$.
The seller hedges $hat(phi)$ by the usual delta hedge, and at maturity consumes $hat(phi)(S(T)) - phi(S(T))$.

#example(title: [Call with bounded stock proportion, #MMF("5.7.3")])[
  One stock, $phi(x) = (x - q)^+$, $K = [alpha, beta]$ with $alpha <= 0 <= beta$. Then
  - $beta < 1$: $hat(phi) equiv infinity$. If you may never put all your wealth in the stock, no initial capital
    suffices to hedge the call.
  - $beta = 1$: $hat(phi)(x) = x$, so $h_"up" = S(0)$. The only hedge is to buy and hold one share.
  - $1 < beta < infinity$: $hat(phi)(x) = ((beta - 1) \/ q)^(beta - 1) (x \/ beta)^beta$ for $x <= beta q \/ (beta - 1)$, and $x - q$ above.
  - $beta = infinity$: $hat(phi) = phi$, the Black–Scholes price.
  The value does not depend on $alpha$.
]

#fig("inc_call", [Left: the face-lifted call payoff $hat(phi)$ for several upper bounds $beta$ ($q = 1$). Right: the
  upper hedging price $h_"up"([alpha, beta])$ as a function of $beta$ ($S(0) = 1$, $r = 0.03$, $sigma = 0.25$, $T = 1$). It falls from
  $S(0)$ at $beta = 1$ to the Black–Scholes price as $beta -> infinity$.])

#intuition[
  A call is hedged by holding $Phi(rho_+)$ shares, worth more than the hedger's wealth (the call value):
  the hedge is leveraged, $p = pi \/ X = x partial_x u \/ u > 1$, and this ratio blows up when the call is out of the
  money near expiry. With $p <= beta$, the hedger must start
  richer, so that the needed shares are affordable; $hat(phi)$ is exactly the payoff whose ordinary
  hedge never needs proportions above $beta$. It is the smallest function above $phi$ for which
  $x hat(phi)'(x) <= beta hat(phi)(x)$.
]

#example(title: [Put with bounded short sales, #MMF("5.7.4")])[
  $phi(x) = (q - x)^+$, $K = [alpha, beta]$. Now $hat(phi)$ does not depend on $beta$. If $alpha = 0$ (no short sales), $hat(phi) equiv q$: the
  cheapest hedge of a put without shorting the stock is to hold $e^(-r T) q$ in the money market. If
  $alpha = -infinity$, $hat(phi) = phi$. In between, $hat(phi)(x) = q - x$ for $x <= alpha q \/ (alpha - 1)$ and a power function above.
]

#fig("inc_put", [Face-lifted put payoffs for several short-sale bounds $alpha$. The smaller $|alpha|$, the less
  the hedger can use the stock, and the more the payoff is lifted towards the constant $q$.],
  width: 70%)

// ============================================================
= Summary

#table(
  columns: (auto, 1fr),
  inset: 6pt,
  stroke: 0.4pt + rgb("#bbbbbb"),
  [*Fact*], [*One-line reason*],
  [incompleteness $=$ a constraint], [untraded stocks: $p_(M+1) = dots = p_N = 0$],
  [support function $zeta$], [$p in K <=> zeta(nu) + p' nu >= 0$ for all $nu$],
  [auxiliary market $M_nu$], [penalise feasible positions by $zeta(nu) + p' nu >= 0$],
  [$h_"up" >= u_nu$], [budget constraint in the complete market $M_nu$],
  [$h_"up" = sup_nu u_nu$], [Doob–Meyer of the upper hedging value process + duality],
  [incomplete case], [sup over martingale measures for the traded assets],
  [constant coefficients], [Black–Scholes price of the face-lifted payoff $hat(phi)$],
  [call, $beta = 1$], [buy and hold one share: $h_"up" = S(0)$],
  [put, no short sales], [keep $e^(-r T) q$ in cash],
)

#references
