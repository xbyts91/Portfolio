"""Generate every figure used by the methods-of-finance notes.

Usage (from any directory):
    python3 make_figures.py

All figures are written as SVG next to this script. Every simulation uses a
fixed seed, so the notes are reproducible.
"""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy.stats import norm

OUT = Path(__file__).resolve().parent

plt.rcParams.update(
    {
        "font.family": "serif",
        "mathtext.fontset": "cm",
        "font.size": 10,
        "axes.spines.top": False,
        "axes.spines.right": False,
        "axes.titlesize": 10,
        "legend.frameon": False,
        "legend.fontsize": 8.5,
        "svg.fonttype": "path",
        "figure.dpi": 100,
    }
)

BLUE = "#1a4f8a"
RED = "#b23a3a"
GREEN = "#2f7a4f"
ORANGE = "#c27c0e"
PURPLE = "#6b3fa0"
GREY = "#888888"


def save(fig, name):
    fig.tight_layout()
    fig.savefig(OUT / f"{name}.svg", bbox_inches="tight")
    plt.close(fig)
    print("wrote", name)


# ---------------------------------------------------------------------------
# Black-Scholes helpers (with continuous dividend yield delta)
# ---------------------------------------------------------------------------


def bs_call(s, x, q, r, d, sig):
    """u^{EC}(s, x; q) of (2.4.11): time to maturity s."""
    s = np.maximum(s, 1e-12)
    rp = (np.log(x / q) + (r - d + 0.5 * sig**2) * s) / (sig * np.sqrt(s))
    rm = rp - sig * np.sqrt(s)
    return x * np.exp(-d * s) * norm.cdf(rp) - q * np.exp(-r * s) * norm.cdf(rm)


def bs_put(s, x, q, r, d, sig):
    return bs_call(s, x, q, r, d, sig) - x * np.exp(-d * s) + q * np.exp(-r * s)


def bs_delta(s, x, q, r, d, sig):
    rp = (np.log(x / q) + (r - d + 0.5 * sig**2) * s) / (sig * np.sqrt(s))
    return np.exp(-d * s) * norm.cdf(rp)


# ---------------------------------------------------------------------------
# 01  The market model
# ---------------------------------------------------------------------------


def fig_mm_doubling():
    """Example 1.2.3: G(T) = alpha a.s. using I(t) = int (T-u)^{-1/2} dW."""
    rng = np.random.default_rng(7)
    T, n, alpha = 1.0, 200_000, 1.0
    t = np.linspace(0, T, n + 1)
    dt = T / n
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0), gridspec_kw={"width_ratios": [1.5, 1]})
    mins = []
    for k in range(400):
        dW = rng.normal(0, np.sqrt(dt), n)
        I = np.concatenate([[0], np.cumsum(dW / np.sqrt(T - t[:-1]))])
        hit = np.argmax(I >= alpha) if np.any(I >= alpha) else n
        G = I.copy()
        G[hit:] = I[hit] if hit < n else I[-1]
        mins.append(G.min())
        if k < 6:
            axes[0].plot(t[: hit + 1], G[: hit + 1], lw=0.7, color=[BLUE, RED, GREEN, ORANGE, PURPLE, GREY][k])
            axes[0].plot(t[hit:], G[hit:], lw=0.7, color=[BLUE, RED, GREEN, ORANGE, PURPLE, GREY][k], ls=":")
    axes[0].axhline(alpha, color="k", lw=0.8, ls="--")
    axes[0].text(0.02, alpha + 0.15, r"target $\alpha = 1$", fontsize=8.5)
    axes[0].set_xlabel("$t$")
    axes[0].set_ylabel("gains $G(t)$")
    axes[0].set_title(r"$G(t) = \int_0^{t\wedge\tau_\alpha} (T-u)^{-1/2}\,dW(u)$")
    mins = np.array(mins)
    axes[1].hist(mins, bins=np.linspace(-12, 1, 40), color=BLUE, alpha=0.6)
    axes[1].set_xlabel(r"$\min_{t\leq T} G(t)$ over 400 paths")
    axes[1].set_title("the price: unbounded losses on the way")
    save(fig, "mm_doubling")


# ---------------------------------------------------------------------------
# 02  Arbitrage and viability
# ---------------------------------------------------------------------------


def fig_arb_bessel():
    """The non-viable market of Section 1.4: b = 1/Q, Q a Bessel-type process."""
    rng = np.random.default_rng(11)
    n = 20_000
    dt = 1.0 / n
    t = np.linspace(0, 1, n + 1)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    P = 300
    Q = np.empty((n + 1, P))
    Q[0] = 1.0
    for i in range(n):
        dW = rng.normal(0, np.sqrt(dt), P)
        Q[i + 1] = np.abs(Q[i] + (1 / Q[i] - 2) * dt + dW)  # reflected Euler step
    G = Q + 2 * t[:, None] - 1
    G1 = G[-1]
    for k in range(8):
        axes[0].plot(t, G[:, k], lw=0.7)
    axes[0].axhline(-1, color=RED, lw=0.8, ls="--")
    axes[0].axhline(1, color=GREEN, lw=0.8, ls="--")
    axes[0].text(0.01, -0.9, r"credit line $G \geq -1$", color=RED, fontsize=8.5)
    axes[0].set_xlabel("$t$")
    axes[0].set_title(r"$G(t) = Q(t) + 2t - 1$ for $\pi \equiv 1$")
    axes[1].hist(G1, bins=40, color=GREEN, alpha=0.6)
    axes[1].axvline(1, color="k", lw=0.8, ls="--")
    axes[1].set_xlabel(r"$G(1)$ over 300 paths: always $\geq 1$")
    axes[1].set_title("an arbitrage: no risk, sure gain")
    save(fig, "arb_bessel")


def fig_arb_measures():
    """P vs P0 for one stock, and the state-price density as a function of S(T)."""
    S0, b, r, sig, T = 1.0, 0.12, 0.03, 0.25, 1.0
    x = np.linspace(0.3, 2.6, 500)
    th = (b - r) / sig

    def lognorm_pdf(x, mu):
        m = np.log(S0) + (mu - 0.5 * sig**2) * T
        return norm.pdf((np.log(x) - m) / (sig * np.sqrt(T))) / (x * sig * np.sqrt(T))

    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    axes[0].plot(x, lognorm_pdf(x, b), color=BLUE, label=r"under $P$ (drift $b$)")
    axes[0].plot(x, lognorm_pdf(x, r), color=RED, label=r"under $P_0$ (drift $r$)")
    axes[0].set_xlabel("$S(T)$")
    axes[0].set_title("same paths, reweighted")
    axes[0].legend()
    # Z0(T) as a function of S(T): W(T) = (log(S/S0) - (b - sig^2/2) T)/sig
    W = (np.log(x / S0) - (b - 0.5 * sig**2) * T) / sig
    Z = np.exp(-th * W - 0.5 * th**2 * T)
    axes[1].plot(x, np.exp(-r * T) * Z, color=PURPLE)
    axes[1].set_xlabel("$S(T)$")
    axes[1].set_title(r"state-price density $H_0(T) = e^{-rT} Z_0(T)$")
    axes[1].axhline(np.exp(-r * T), color=GREY, lw=0.6, ls="--")
    axes[1].text(2.0, np.exp(-r * T) + 0.05, r"$e^{-rT}$", color=GREY)
    save(fig, "arb_measures")


# ---------------------------------------------------------------------------
# 03  Completeness
# ---------------------------------------------------------------------------


def fig_cmp_example():
    """Example 1.6.5: B = 2 + I(tau) has a tame representation from y = 2, but E B = 1."""
    rng = np.random.default_rng(5)
    T, n = 1.0, 100_000
    dt = T / n
    t = np.linspace(0, T, n + 1)
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    cols = [BLUE, RED, GREEN]
    for k in range(3):
        dW1 = rng.normal(0, np.sqrt(dt), n)
        dW2 = rng.normal(0, np.sqrt(dt), n)
        I = np.concatenate([[0], np.cumsum(dW1 / np.sqrt(T - t[:-1]))])
        W2 = np.concatenate([[0], np.cumsum(dW2)])
        E = np.exp(W2 - t / 2)
        hit = np.argmax(2 + I <= E) if np.any(2 + I <= E) else n
        ax.plot(t[: hit + 1], 2 + I[: hit + 1], color=cols[k], lw=0.8)
        ax.plot(t[: hit + 1], E[: hit + 1], color=cols[k], lw=0.8, ls="--")
        ax.plot(t[hit], E[hit], "o", color=cols[k], ms=4)
    ax.plot([], [], color="k", lw=0.8, label=r"$2 + I(t)$ (tame wealth, starts at $y=2$)")
    ax.plot([], [], color="k", lw=0.8, ls="--", label=r"$\exp(W^{(2)}(t) - t/2)$ (mean 1)")
    ax.legend(fontsize=8, loc="upper left")
    ax.set_xlabel("$t$")
    ax.set_title(r"Example 1.6.5: the curves meet at $\tau<T$; then $B = $ both values")
    ax.set_ylim(0, 6)
    save(fig, "cmp_example")


# ---------------------------------------------------------------------------
# 04  European claims
# ---------------------------------------------------------------------------


def fig_eu_bs():
    q, r, d, sig = 1.0, 0.03, 0.0, 0.25
    x = np.linspace(0.4, 1.8, 400)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    axes[0].plot(x, np.maximum(x - q, 0), color="k", lw=1.2, label="payoff $(x-q)^+$")
    for s, c in zip([0.1, 0.5, 1.0, 2.0], [ORANGE, GREEN, BLUE, PURPLE]):
        axes[0].plot(x, bs_call(s, x, q, r, d, sig), color=c, lw=1.0, label=f"$T-t = {s}$")
        axes[1].plot(x, bs_delta(s, x, q, r, d, sig), color=c, lw=1.0)
    axes[0].set_xlabel("stock price $x$")
    axes[0].set_title(r"call value $u^{EC}(T-t, x; q)$")
    axes[0].legend(fontsize=7.5)
    axes[1].set_xlabel("stock price $x$")
    axes[1].set_title(r"shares held $\partial u / \partial x$ (the delta)")
    save(fig, "eu_bs")


def fig_eu_hedge():
    """Discrete delta hedging: P&L spread ~ n^{-1/2}, and independent of the drift b."""
    rng = np.random.default_rng(1)
    S0, q, r, sig, T = 1.0, 1.0, 0.03, 0.25, 1.0
    M = 20_000
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    ns = [12, 52, 252, 1000]
    stds = {}
    for b in (0.03, 0.20):
        stds[b] = []
        for n in ns:
            dt = T / n
            S = np.full(M, S0)
            V0 = bs_call(T, S0, q, r, 0.0, sig)
            delta = bs_delta(T, S, q, r, 0.0, sig)
            cash = V0 - delta * S
            for i in range(1, n + 1):
                Z = rng.normal(size=M)
                S = S * np.exp((b - 0.5 * sig**2) * dt + sig * np.sqrt(dt) * Z)
                cash *= np.exp(r * dt)
                if i < n:
                    nd = bs_delta(T - i * dt, S, q, r, 0.0, sig)
                    cash -= (nd - delta) * S
                    delta = nd
            pnl = cash + delta * S - np.maximum(S - q, 0)
            stds[b].append(pnl.std())
            if b == 0.20 and n in (12, 252):
                axes[0].hist(pnl, bins=80, range=(-0.12, 0.12), alpha=0.55, density=True,
                             color=ORANGE if n == 12 else BLUE, label=f"{n} rebalancings")
    axes[0].set_xlabel("hedging error at $T$")
    axes[0].set_title("discrete delta hedge of a call")
    axes[0].legend()
    axes[1].loglog(ns, stds[0.03], "o-", color=GREEN, label=r"drift $b = r$")
    axes[1].loglog(ns, stds[0.20], "s--", color=RED, label=r"drift $b = 0.20$")
    axes[1].loglog(ns, stds[0.20][0] * (np.array(ns) / ns[0]) ** -0.5, color=GREY, lw=0.8, ls=":", label=r"$\propto n^{-1/2}$")
    axes[1].set_xlabel("rebalancings $n$")
    axes[1].set_ylabel("std of hedging error")
    axes[1].legend()
    axes[1].set_title("error vanishes; drift does not matter")
    save(fig, "eu_hedge")


def lookback_formula(S0, r, sig, T):
    nu = r / sig - sig / 2
    bb = np.linspace(0, 40, 400_001)  # integrands decay like a Gaussian tail
    db = bb[1] - bb[0]
    i1 = np.exp(sig * bb) * norm.sf((bb - nu * T) / np.sqrt(T))
    i2 = np.exp(bb * (2 * nu + sig)) * norm.sf((bb + nu * T) / np.sqrt(T))
    f1 = (i1.sum() - 0.5 * (i1[0] + i1[-1])) * db
    f2 = (i2.sum() - 0.5 * (i2[0] + i2[-1])) * db
    return np.exp(-r * T) * S0 * (1 + sig * f1 + sig * f2)


def fig_eu_lookback():
    """Example 2.4.5: value of the look-back option max S(t); formula vs Monte Carlo."""
    rng = np.random.default_rng(3)
    S0, r, T = 1.0, 0.03, 1.0
    sigs = np.linspace(0.05, 0.6, 12)
    form = [lookback_formula(S0, r, s, T) for s in sigs]
    mc, se = [], []
    n, M = 2000, 4000
    dt = T / n
    for s in sigs:
        Z = rng.normal(size=(M, n))
        logS = np.cumsum((r - 0.5 * s**2) * dt + s * np.sqrt(dt) * Z, axis=1)
        mx = np.exp(np.maximum(logS.max(axis=1), 0.0))
        v = np.exp(-r * T) * S0 * mx
        mc.append(v.mean())
        se.append(v.std() / np.sqrt(M))
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    axes[0].plot(sigs, form, color=BLUE, label="closed form (MMF Ex. 2.4.5)")
    axes[0].errorbar(sigs, mc, yerr=2 * np.array(se), fmt="o", ms=3, color=RED, label=r"Monte Carlo, $\pm 2$ s.e.")
    axes[0].plot(sigs, [S0 + bs_call(T, S0, S0, r, 0, s) for s in sigs], color=GREY, ls=":",
                 label=r"$S(0)$ + at-the-money call")
    axes[0].set_xlabel(r"volatility $\sigma$")
    axes[0].set_title(r"$V^{LBO}(0)$ for $C(T) = \max_{t \leq T} S(t)$")
    axes[0].legend(fontsize=7.5)
    # a sample path with running maximum
    n2 = 1000
    t = np.linspace(0, T, n2 + 1)
    Z = rng.normal(size=n2)
    S = S0 * np.exp(np.concatenate([[0], np.cumsum((r - 0.08) * T / n2 + 0.4 * np.sqrt(T / n2) * Z)]))
    axes[1].plot(t, S, color=BLUE, lw=0.8, label="$S(t)$")
    axes[1].plot(t, np.maximum.accumulate(S), color=RED, lw=1.2, label=r"$\max_{u\leq t} S(u)$")
    axes[1].set_xlabel("$t$")
    axes[1].legend()
    axes[1].set_title("path dependence: the payoff remembers the peak")
    save(fig, "eu_lookback")


# ---------------------------------------------------------------------------
# 05  American claims
# ---------------------------------------------------------------------------


def crr_american_put(x_grid, q, r, d, sig, T, n=2000):
    """CRR tree; returns American put value at t=0 on x_grid (by interpolation) and boundary c(tau)."""
    dt = T / n
    u = np.exp(sig * np.sqrt(dt))
    p = (np.exp((r - d) * dt) - 1 / u) / (u - 1 / u)
    disc = np.exp(-r * dt)
    vals = []
    for x in x_grid:
        j = np.arange(n + 1)
        S = x * u ** (2 * j - n)
        V = np.maximum(q - S, 0)
        for i in range(n - 1, -1, -1):
            j = np.arange(i + 1)
            S = x * u ** (2 * j - i)
            V = np.maximum(disc * (p * V[1:] + (1 - p) * V[:-1]), q - S)
        vals.append(V[0])
    return np.array(vals)


def crr_boundary(q, r, d, sig, Tmax, n=4000):
    """Exercise boundary c(tau) of the American put for tau in (0, Tmax], from one tree."""
    dt = Tmax / n
    u = np.exp(sig * np.sqrt(dt))
    p = (np.exp((r - d) * dt) - 1 / u) / (u - 1 / u)
    disc = np.exp(-r * dt)
    x = q
    j = np.arange(n + 1)
    S = x * u ** (2 * j - n)
    V = np.maximum(q - S, 0)
    taus, cs = [], []
    for i in range(n - 1, -1, -1):
        j = np.arange(i + 1)
        S = x * u ** (2 * j - i)
        cont = disc * (p * V[1:] + (1 - p) * V[:-1])
        ex = q - S
        V = np.maximum(cont, ex)
        exer = (ex >= cont) & (ex > 0)
        if exer.any():
            taus.append((n - i) * dt)
            cs.append(S[exer].max())
    return np.array(taus), np.array(cs)


def perpetual_put_boundary(q, r, d, sig):
    nu = (r - d) / sig - sig / 2
    g = (-nu - np.sqrt(nu**2 + 2 * r)) / sig
    return g * q / (g - 1)


def fig_am_put():
    q, r, d, sig, T = 1.0, 0.06, 0.0, 0.3, 1.0
    x = np.linspace(0.4, 1.6, 61)
    am = crr_american_put(x, q, r, d, sig, T, n=800)
    eu = bs_put(T, x, q, r, d, sig)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.1))
    ax = axes[0]
    ax.plot(x, np.maximum(q - x, 0), color="k", lw=1.0, label=r"intrinsic $(q-x)^+$")
    ax.plot(x, am, color=BLUE, lw=1.3, label="American $p(T,x)$")
    ax.plot(x, eu, color=RED, lw=1.0, ls="--", label="European $u^{EP}(T,x)$")
    taus, cs = crr_boundary(q, r, d, sig, T, n=3000)
    cT = cs[np.argmin(abs(taus - T))]
    ax.axvline(cT, color=GREY, lw=0.7, ls=":")
    ax.text(cT - 0.02, 0.5, "$c(T)$", ha="right", color=GREY)
    ax.set_xlabel("stock price $x$")
    ax.set_title("exercise region $x \\leq c(T)$, smooth fit at $c(T)$")
    ax.legend(fontsize=7.5)
    ax.set_ylim(-0.02, 0.62)
    ax = axes[1]
    for dd, col, lab in [(0.0, BLUE, r"$\delta = 0 \leq r$: $c(0+) = q$"), (0.1, ORANGE, r"$\delta = 0.1 > r$: $c(0+) = rq/\delta$")]:
        taus, cs = crr_boundary(q, r, dd, sig, 3.0, n=6000)
        ax.plot(taus, cs, color=col, lw=1.2, label=lab)
        ax.axhline(perpetual_put_boundary(q, r, dd, sig), color=col, lw=0.7, ls="--")
    ax.set_xlabel("time to maturity $T$")
    ax.set_ylabel("$c(T)$")
    ax.set_title("free boundary; dashed: perpetual limit")
    ax.legend(fontsize=7.5)
    save(fig, "am_put")


def fig_am_call():
    """Perpetual American call with dividends (Theorem 2.6.7): g(x) and threshold b."""
    q, r, sig = 1.0, 0.05, 0.3
    x = np.linspace(0.01, 3.5, 500)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    for d, c in [(0.005, BLUE), (0.02, GREEN), (0.045, ORANGE)]:
        nu = (r - d) / sig - sig / 2
        g = (-nu + np.sqrt(nu**2 + 2 * r)) / sig
        bnd = g * q / (g - 1)
        val = np.where(x < bnd, (bnd - q) * (x / bnd) ** g, x - q)
        axes[0].plot(x, val, color=c, lw=1.1, label=rf"$\delta = {d}$, $b = {bnd:.2f}$")
        axes[0].plot(bnd, bnd - q, "o", color=c, ms=4)
    axes[0].plot(x, np.maximum(x - q, 0), color="k", lw=0.9)
    axes[0].plot(x, x, color=GREY, lw=0.8, ls=":", label=r"$\delta = 0$: value $= x$")
    axes[0].set_xlim(0, 3.5)
    axes[0].set_ylim(0, 3)
    axes[0].set_xlabel("stock price $x$")
    axes[0].set_title("perpetual American call $g(x)$")
    axes[0].legend(fontsize=7.5)
    ds = np.linspace(0.002, 0.0495, 200)
    bs = []
    for d in ds:
        nu = (r - d) / sig - sig / 2
        g = (-nu + np.sqrt(nu**2 + 2 * r)) / sig
        bs.append(g * q / (g - 1))
    axes[1].plot(ds, bs, color=PURPLE)
    axes[1].set_yscale("log")
    axes[1].set_xlabel(r"dividend rate $\delta$")
    axes[1].set_title(r"threshold $b$ for $0 < \delta < r$; $b \to \infty$ as $\delta \to 0$")
    save(fig, "am_call")


# ---------------------------------------------------------------------------
# 06  Incomplete and constrained markets
# ---------------------------------------------------------------------------


def phi_hat_call(x, q, beta):
    if np.isinf(beta):
        return np.maximum(x - q, 0)
    x0 = beta * q / (beta - 1)
    return np.where(x <= x0, ((beta - 1) / q) ** (beta - 1) * (x / beta) ** beta, x - q)


def fig_inc_call():
    """Example 5.7.3: call with portfolio proportion constrained to [alpha, beta]."""
    q, r, sig, T, S0 = 1.0, 0.03, 0.25, 1.0, 1.0
    x = np.linspace(0.01, 2.5, 400)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0))
    for beta, c in [(1.0, RED), (1.5, ORANGE), (2.0, GREEN), (4.0, BLUE), (np.inf, "k")]:
        y = x if beta == 1.0 else phi_hat_call(x, q, beta)
        lab = r"$\beta = \infty$: $(x-q)^+$" if np.isinf(beta) else rf"$\beta = {beta:g}$"
        axes[0].plot(x, y, color=c, lw=1.0, label=lab)
    axes[0].set_xlabel("$x$")
    axes[0].set_ylim(0, 2)
    axes[0].set_title(r"modified payoff $\widehat\varphi$")
    axes[0].legend(fontsize=7.5)
    # price h_up as function of beta via Monte Carlo-free quadrature
    z = np.linspace(-8, 8, 4001)
    w = norm.pdf(z) * (z[1] - z[0])
    ST = S0 * np.exp((r - 0.5 * sig**2) * T + sig * np.sqrt(T) * z)
    betas = np.linspace(1.02, 8, 120)
    h = [np.exp(-r * T) * np.sum(phi_hat_call(ST, q, b) * w) for b in betas]
    axes[1].plot(betas, h, color=BLUE)
    axes[1].axhline(S0, color=RED, lw=0.8, ls="--")
    axes[1].axhline(bs_call(T, S0, q, r, 0, sig), color="k", lw=0.8, ls=":")
    axes[1].text(5.5, S0 - 0.07, r"$\beta \downarrow 1$: $S(0)$", color=RED, fontsize=8.5)
    axes[1].text(5.5, bs_call(T, S0, q, r, 0, sig) + 0.03, "Black–Scholes", fontsize=8.5)
    axes[1].set_xlabel(r"upper bound $\beta$ on the stock proportion")
    axes[1].set_title(r"upper hedging price $h_{up}([\alpha,\beta])$")
    save(fig, "inc_call")


def fig_inc_put():
    """Example 5.7.4: put with short-selling bounded by alpha <= 0."""
    q = 1.0
    x = np.linspace(0.01, 3.0, 400)
    fig, ax = plt.subplots(figsize=(5.4, 3.0))
    for a, c in [(0.0, RED), (-0.5, ORANGE), (-1.0, GREEN), (-3.0, BLUE)]:
        if a == 0:
            y = np.full_like(x, q)
            lab = r"$\alpha = 0$ (no short sales): $\widehat\varphi \equiv q$"
        else:
            x0 = a * q / (a - 1)
            y = np.where(x <= x0, q - x, (abs(a - 1) / q) ** (a - 1) * (x / abs(a)) ** a)
            lab = rf"$\alpha = {a:g}$"
        ax.plot(x, y, color=c, lw=1.0, label=lab)
    ax.plot(x, np.maximum(q - x, 0), color="k", lw=1.0, label=r"$\alpha = -\infty$: $(q-x)^+$")
    ax.set_xlabel("$x$")
    ax.set_ylim(0, 1.1)
    ax.set_title(r"put: modified payoff $\widehat\varphi$ under $p(\cdot) \geq \alpha$")
    ax.legend(fontsize=7.5)
    save(fig, "inc_put")


if __name__ == "__main__":
    fig_mm_doubling()
    fig_arb_bessel()
    fig_arb_measures()
    fig_cmp_example()
    fig_eu_bs()
    fig_eu_hedge()
    fig_eu_lookback()
    fig_am_put()
    fig_am_call()
    fig_inc_call()
    fig_inc_put()
