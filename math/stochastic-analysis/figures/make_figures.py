"""Generate every figure used by the stochastic-analysis notes.

Usage (from any directory):
    python3 make_figures.py

All figures are written as SVG next to this script. Each figure is driven by a
fixed seed so that the notes are reproducible.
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


def bm(n, T=1.0, rng=None, size=None):
    rng = rng or np.random.default_rng()
    shape = (n,) if size is None else (size, n)
    dW = rng.normal(0.0, np.sqrt(T / n), shape)
    W = np.concatenate([np.zeros(shape[:-1] + (1,)), np.cumsum(dW, axis=-1)], axis=-1)
    t = np.linspace(0, T, n + 1)
    return t, W


# ---------------------------------------------------------------------------
# 01  Brownian motion
# ---------------------------------------------------------------------------


def fig_bm_scaling():
    rng = np.random.default_rng(3)
    N = 2**14
    steps = rng.choice([-1.0, 1.0], size=N)
    fig, axes = plt.subplots(1, 3, figsize=(8.2, 2.5), sharey=True)
    for ax, n in zip(axes, [16, 256, N]):
        # coarse-grain the same underlying walk: group N/n steps together
        block = steps.reshape(n, N // n).sum(axis=1)
        S = np.concatenate([[0], np.cumsum(block)]) / np.sqrt(N)
        t = np.linspace(0, 1, n + 1)
        ax.plot(t, S, color=BLUE, lw=0.9 if n < N else 0.5, drawstyle="default")
        if n <= 256:
            ax.plot(t, S, "o", ms=2 if n == 16 else 0.8, color=BLUE)
        ax.set_title(rf"$n={n}$ steps, scaled by $1/\sqrt{{n}}$")
        ax.set_xlabel("$t$")
        ax.axhline(0, color=GREY, lw=0.5)
    axes[0].set_ylabel(r"$S_{\lfloor nt \rfloor}/\sqrt{n}$")
    save(fig, "bm_scaling")


def fig_bm_zoom():
    rng = np.random.default_rng(7)
    n = 2**18
    t, W = bm(n, rng=rng)
    fig, axes = plt.subplots(1, 3, figsize=(8.2, 2.5))
    for ax, c, col in zip(axes, [1.0, 0.04, 0.0016], [BLUE, PURPLE, RED]):
        m = int(n * c)
        tt = t[: m + 1] / c
        WW = W[: m + 1] / np.sqrt(c)
        ax.plot(tt, WW, color=col, lw=0.5)
        ax.set_title(rf"zoom: $[0,{c:g}]$, rescaled $W_{{ct}}/\sqrt{{c}}$")
        ax.set_xlabel("$t$")
        ax.axhline(0, color=GREY, lw=0.5)
    save(fig, "bm_zoom")


def fig_bm_variation():
    rng = np.random.default_rng(11)
    n = 2**20
    _, W = bm(n, rng=rng)
    ks = np.arange(2, 21)
    tv, qv = [], []
    for k in ks:
        Wk = W[:: n // 2**k]
        d = np.diff(Wk)
        tv.append(np.abs(d).sum())
        qv.append((d**2).sum())
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.7))
    m = 2.0**ks
    axes[0].loglog(m, tv, "o-", color=RED, ms=3, label=r"$\sum |\Delta W|$")
    axes[0].loglog(m, np.sqrt(2 / np.pi) * np.sqrt(m), "--", color=GREY, lw=0.8,
                   label=r"$\sqrt{2n/\pi}$")
    axes[0].set_xlabel("number of subintervals $n$")
    axes[0].set_title("first variation: diverges like $\\sqrt{n}$")
    axes[0].legend()
    axes[1].semilogx(m, qv, "o-", color=BLUE, ms=3, label=r"$\sum (\Delta W)^2$")
    axes[1].axhline(1.0, color=GREY, ls="--", lw=0.8, label="$T=1$")
    axes[1].set_xlabel("number of subintervals $n$")
    axes[1].set_title("quadratic variation: converges to $T$")
    axes[1].set_ylim(0, 2)
    axes[1].legend()
    save(fig, "bm_variation")


def fig_bm_reflection():
    rng = np.random.default_rng(5)
    b = 0.8
    while True:
        t, W = bm(4000, T=2.0, rng=rng)
        idx = np.argmax(W >= b)
        if W.max() >= b and 0.4 < t[idx] < 1.0 and W[-1] > b + 0.3:
            break
    R = W.copy()
    R[idx:] = 2 * b - W[idx:]
    fig, ax = plt.subplots(figsize=(6.0, 2.9))
    ax.plot(t, W, color=BLUE, lw=0.8, label="$W$")
    ax.plot(t[idx:], R[idx:], color=RED, lw=0.8, label=r"reflected path $\tilde W$")
    ax.axhline(b, color=GREY, ls="--", lw=0.8)
    ax.axvline(t[idx], color=GREY, ls=":", lw=0.8)
    ax.text(0.02, b + 0.06, "level $b$", color=GREY)
    ax.text(t[idx] + 0.02, -0.9, r"$T_b$", color=GREY)
    ax.set_xlabel("$t$")
    ax.legend(loc="lower right")
    save(fig, "bm_reflection")


def fig_bm_lil():
    rng = np.random.default_rng(2)
    T = 1e5
    n = 2**18
    t, W = bm(n, T=T, rng=rng, size=6)
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    for w in W:
        ax.plot(t, w, lw=0.5, alpha=0.8)
    tt = t[t > np.e**2]
    env = np.sqrt(2 * tt * np.log(np.log(tt)))
    ax.plot(tt, env, color="k", lw=1.2, label=r"$\pm\sqrt{2t\log\log t}$")
    ax.plot(tt, -env, color="k", lw=1.2)
    ax.plot(t, np.sqrt(t), color=GREY, ls="--", lw=0.9, label=r"$\pm\sqrt{t}$")
    ax.plot(t, -np.sqrt(t), color=GREY, ls="--", lw=0.9)
    ax.set_xlabel("$t$")
    ax.legend(loc="upper left")
    save(fig, "bm_lil")


def fig_bm_zeros():
    rng = np.random.default_rng(21)
    n = 2**20
    t, W = bm(n, rng=rng)
    zeros = t[1:][np.sign(W[1:]) != np.sign(W[:-1])]
    fig, axes = plt.subplots(2, 1, figsize=(6.4, 3.0), sharex=True,
                             gridspec_kw={"height_ratios": [3, 1]})
    axes[0].plot(t, W, color=BLUE, lw=0.4)
    axes[0].axhline(0, color=GREY, lw=0.5)
    axes[0].set_ylabel("$W_t$")
    axes[1].vlines(zeros, 0, 1, color=RED, lw=0.3)
    axes[1].set_yticks([])
    axes[1].set_ylabel("zeros", rotation=0, ha="right", va="center")
    axes[1].set_xlabel("$t$")
    axes[1].spines["left"].set_visible(False)
    save(fig, "bm_zeros")


# ---------------------------------------------------------------------------
# 02  Filtrations
# ---------------------------------------------------------------------------


def fig_filt_txi():
    rng = np.random.default_rng(1)
    xi = np.concatenate([rng.normal(size=9), [0.0]])
    t = np.linspace(0, 1, 50)
    fig, ax = plt.subplots(figsize=(5.0, 2.7))
    for x in xi:
        col = RED if x > 0 else (BLUE if x < 0 else "k")
        ax.plot(t, x * t, color=col, lw=0.9)
    ax.plot([0], [0], "ko", ms=4)
    ax.axvspan(0, 0.08, color=ORANGE, alpha=0.15)
    ax.text(0.085, 1.6, r"any window $[0,\varepsilon]$ reveals $\xi$", color=ORANGE)
    ax.set_xlabel("$t$")
    ax.set_ylabel(r"$X_t = t\,\xi$")
    save(fig, "filt_txi")


def fig_filt_bridge():
    rng = np.random.default_rng(4)
    n = 1000
    t, W = bm(n, rng=rng, size=40)
    # Brownian bridges to level 1 built from the same paths
    B = W - t * W[:, -1:] + t * 1.0
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.7), sharey=True)
    for w in W:
        axes[0].plot(t, w, color=BLUE, lw=0.4, alpha=0.5)
    axes[0].set_title(r"$W$ w.r.t. $\mathcal{F}^W_t$: future increments unpredictable")
    for b in B:
        axes[1].plot(t, b, color=RED, lw=0.4, alpha=0.5)
    axes[1].plot(t, t, "k--", lw=0.8)
    axes[1].set_title(r"$W$ w.r.t. $\mathcal{G}_t=\mathcal{F}^W_t\vee\sigma(W_1)$, here $W_1=1$")
    for ax in axes:
        ax.set_xlabel("$t$")
    save(fig, "filt_bridge")


# ---------------------------------------------------------------------------
# 03  Stochastic integration
# ---------------------------------------------------------------------------


def fig_int_sums():
    rng = np.random.default_rng(8)
    n = 2**20
    t, W = bm(n, rng=rng)
    ks = np.arange(2, 21)
    L, R, M = [], [], []
    for k in ks:
        step = n // 2**k
        Wk = W[::step]
        d = np.diff(Wk)
        L.append((Wk[:-1] * d).sum())
        R.append((Wk[1:] * d).sum())
        # midpoint evaluation W_{(t_i+t_{i+1})/2}
        Wm = W[step // 2 :: step][: len(d)] if step > 1 else 0.5 * (Wk[:-1] + Wk[1:])
        M.append((Wm * d).sum())
    WT = W[-1]
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    m = 2.0**ks
    ax.semilogx(m, R, "o-", ms=3, color=RED, label=r"right point $W_{t_{i+1}}$")
    ax.semilogx(m, M, "o-", ms=3, color=GREEN, label=r"midpoint $W_{(t_i+t_{i+1})/2}$")
    ax.semilogx(m, L, "o-", ms=3, color=BLUE, label=r"left point $W_{t_i}$ (Itô)")
    for val, lab, col in [((WT**2 + 1) / 2, r"$\frac{1}{2}(W_1^2+1)$", RED),
                          (WT**2 / 2, r"$\frac{1}{2}W_1^2$", GREEN),
                          ((WT**2 - 1) / 2, r"$\frac{1}{2}(W_1^2-1)$", BLUE)]:
        ax.axhline(val, color=col, ls="--", lw=0.7)
        ax.text(m[-1] * 1.4, val, lab, color=col, va="center")
    ax.set_xlabel("number of subintervals $n$")
    ax.set_ylabel(r"$\sum_i W_{\tau_i}(W_{t_{i+1}}-W_{t_i})$")
    ax.legend(loc="upper center", bbox_to_anchor=(0.45, -0.2), ncol=3)
    ax.set_xlim(m[0] / 1.5, m[-1] * 6)
    save(fig, "int_sums")


def fig_int_strict_local():
    rng = np.random.default_rng(9)
    ts = np.linspace(0.01, 5, 200)
    exact = 2 * norm.cdf(1 / np.sqrt(ts)) - 1  # E[1/|B_t|], B_0=(1,0,0)
    # Monte Carlo check
    N = 200000
    tmc = np.array([0.25, 0.5, 1, 2, 3, 4, 5])
    mc = []
    for s in tmc:
        X = rng.normal(0, np.sqrt(s), size=(N, 3))
        X[:, 0] += 1
        mc.append(np.mean(1 / np.linalg.norm(X, axis=1)))
    fig, ax = plt.subplots(figsize=(5.4, 2.7))
    ax.plot(ts, exact, color=RED, label=r"$\mathbb{E}[1/|B_t|]=2\Phi(1/\sqrt{t})-1$")
    ax.plot(tmc, mc, "o", color="k", ms=3, label="Monte Carlo")
    ax.axhline(1, color=GREY, ls="--", lw=0.8, label="value a martingale would keep")
    ax.set_ylim(0, 1.1)
    ax.set_xlabel("$t$")
    ax.legend(loc="lower left")
    save(fig, "int_strict_local")


def fig_int_tanaka():
    rng = np.random.default_rng(12)
    n = 2**18
    t, W = bm(n, T=4.0, rng=rng)
    dW = np.diff(W)
    sgn = np.where(W[:-1] > 0, 1.0, -1.0)
    I = np.concatenate([[0], np.cumsum(sgn * dW)])
    L = np.abs(W) - I  # = L_t (symmetric local time, Tanaka)
    eps = 0.01
    occ = np.concatenate([[0], np.cumsum((np.abs(W[:-1]) < eps) * (4.0 / n))]) / (2 * eps)
    fig, ax = plt.subplots(figsize=(6.4, 3.0))
    ax.plot(t, np.abs(W), color=BLUE, lw=0.6, label=r"$|W_t|$")
    ax.plot(t, I, color=GREEN, lw=0.6, label=r"$\int_0^t \mathrm{sgn}(W_s)\,dW_s$")
    ax.plot(t, L, color=RED, lw=1.4, label=r"$L_t=|W_t|-\int_0^t\mathrm{sgn}(W_s)\,dW_s$")
    ax.plot(t, occ, color="k", ls=":", lw=1.0,
            label=r"$\frac{1}{2\varepsilon}\,\mathrm{Leb}\{s\leq t:|W_s|<\varepsilon\}$")
    ax.set_xlabel("$t$")
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.18), ncol=2)
    save(fig, "int_tanaka")


def fig_int_dds():
    rng = np.random.default_rng(13)
    n = 20000
    T = 4.0
    t, W = bm(n, T=T, rng=rng)
    sigma = 0.3 + 1.7 * (np.sin(2.0 * t[:-1]) ** 2)
    M = np.concatenate([[0], np.cumsum(sigma * np.diff(W))])
    QV = np.concatenate([[0], np.cumsum(sigma**2 * (T / n))])
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.7))
    axes[0].plot(t, M, color=PURPLE, lw=0.6)
    ax2 = axes[0].twinx()
    ax2.fill_between(t[:-1], 0, sigma, color=ORANGE, alpha=0.15)
    ax2.set_ylim(0, 6)
    ax2.set_yticks([])
    ax2.spines["right"].set_visible(False)
    axes[0].set_title(r"$M_t=\int_0^t\sigma_s\,dW_s$ in real time (shade: $\sigma_t$)")
    axes[0].set_xlabel("$t$")
    axes[1].plot(QV, M, color=PURPLE, lw=0.6)
    axes[1].set_title(r"the same path against its own clock $\langle M\rangle_t$")
    axes[1].set_xlabel(r"$\langle M\rangle_t=\int_0^t\sigma_s^2\,ds$")
    save(fig, "int_dds")


# ---------------------------------------------------------------------------
# 04  Girsanov
# ---------------------------------------------------------------------------


def fig_gir_tilt():
    mu = 1.0
    x = np.linspace(-4, 5, 400)
    fig, ax = plt.subplots(figsize=(5.8, 2.7))
    ax.plot(x, norm.pdf(x), color=BLUE, label=r"density of $Z$ under $P$: $\mathcal{N}(0,1)$")
    ax.plot(x, norm.pdf(x, mu), color=RED, label=r"density under $Q$: $\mathcal{N}(\mu,1)$")
    ax2 = ax.twinx()
    ax2.plot(x, np.exp(mu * x - mu**2 / 2), color=GREEN, ls="--", lw=0.9)
    ax2.set_ylabel(r"$dQ/dP=e^{\mu Z-\mu^2/2}$", color=GREEN)
    ax2.set_ylim(0, 8)
    ax2.spines["right"].set_visible(True)
    ax.set_xlabel("$z$")
    ax.legend(loc="upper left")
    save(fig, "gir_tilt")


def fig_gir_reweight():
    rng = np.random.default_rng(17)
    mu, T, n, N = 1.0, 1.0, 200, 4000
    t, W = bm(n, T=T, rng=rng, size=N)
    Z = np.exp(mu * W[:, -1] - 0.5 * mu**2 * T)
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.8))
    idx = np.argsort(Z)[:: N // 60]
    zmax = Z[idx].max()
    for i in idx:
        axes[0].plot(t, W[i], color=RED, lw=0.6, alpha=min(1, 0.05 + 0.95 * Z[i] / zmax))
    axes[0].plot(t, mu * t, "k--", lw=0.8)
    axes[0].set_title(r"same paths, opacity $\propto Z_T=e^{\mu W_T-\mu^2T/2}$")
    axes[0].set_xlabel("$t$")
    bins = np.linspace(-4, 5, 50)
    axes[1].hist(W[:, -1], bins=bins, density=True, color=BLUE, alpha=0.35, label="$W_T$ under $P$")
    axes[1].hist(W[:, -1], bins=bins, weights=Z / Z.sum() / np.diff(bins)[0] * 1.0,
                 color=RED, alpha=0.35, label="$W_T$ reweighted by $Z_T$")
    x = np.linspace(-4, 5, 300)
    axes[1].plot(x, norm.pdf(x, mu * T, np.sqrt(T)), color=RED, lw=1)
    axes[1].plot(x, norm.pdf(x, 0, np.sqrt(T)), color=BLUE, lw=1)
    axes[1].legend(loc="upper left")
    axes[1].set_xlabel("$x$")
    save(fig, "gir_reweight")


def fig_gir_lln():
    rng = np.random.default_rng(23)
    mu, T, n = 0.5, 400.0, 40000
    t, W = bm(n, T=T, rng=rng, size=5)
    fig, ax = plt.subplots(figsize=(6.0, 2.7))
    tt = t[1:]
    for w in W:
        ax.plot(tt, w[1:] / tt, color=BLUE, lw=0.6, alpha=0.8)
        ax.plot(tt, (w[1:] + mu * tt) / tt, color=RED, lw=0.6, alpha=0.8)
    ax.axhline(0, color=BLUE, ls="--", lw=0.8)
    ax.axhline(mu, color=RED, ls="--", lw=0.8)
    ax.set_ylim(-1, 1.5)
    ax.set_xscale("log")
    ax.set_xlabel("$t$ (log scale)")
    ax.set_ylabel("$X_t/t$")
    ax.text(30, 0.75, r"drift $\mu$: $X_t/t\to\mu$", color=RED)
    ax.text(30, -0.45, r"no drift: $X_t/t\to 0$", color=BLUE)
    save(fig, "gir_lln")


def fig_gir_passage():
    b = 1.0
    t = np.linspace(1e-3, 8, 800)
    fig, ax = plt.subplots(figsize=(6.0, 2.8))
    for mu, col in [(1.0, RED), (0.0, "k"), (-0.5, BLUE)]:
        dens = b / np.sqrt(2 * np.pi * t**3) * np.exp(-((b - mu * t) ** 2) / (2 * t))
        mass = np.exp(mu * b - abs(mu * b))
        ax.plot(t, dens, color=col,
                label=rf"$\mu={mu:g}$: $P^{{(\mu)}}[T_b<\infty]={mass:.3f}$")
    ax.set_xlabel("$t$")
    ax.set_ylabel(r"$P^{(\mu)}[T_b\in dt]/dt$")
    ax.set_title("first passage to $b=1$ of $W_t+\\mu t$")
    ax.legend()
    save(fig, "gir_passage")


def fig_gir_vol():
    rng = np.random.default_rng(31)
    n = 2**18
    _, W = bm(n, rng=rng)
    ks = np.arange(2, 19)
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.7))
    t = np.linspace(0, 1, n + 1)
    for s, col in [(1.0, BLUE), (1.3, RED)]:
        axes[0].plot(t, s * W, color=col, lw=0.4, label=rf"$\sigma={s}$")
        qv = [((np.diff((s * W)[:: n // 2**k])) ** 2).sum() for k in ks]
        axes[1].semilogx(2.0**ks, qv, "o-", ms=3, color=col, label=rf"$\sigma={s}$")
        axes[1].axhline(s**2, color=col, ls="--", lw=0.7)
    axes[0].set_title(r"$\sigma W$: look alike to the eye")
    axes[0].legend()
    axes[0].set_xlabel("$t$")
    axes[1].set_title(r"$\sum(\Delta X)^2\to\sigma^2$: distinguishable from ONE path")
    axes[1].set_xlabel("number of subintervals $n$")
    axes[1].legend()
    save(fig, "gir_vol")


# ---------------------------------------------------------------------------
# 05  Weak solutions
# ---------------------------------------------------------------------------


def fig_weak_tanaka():
    rng = np.random.default_rng(41)
    n = 2**14
    t, X = bm(n, T=2.0, rng=rng)
    sgn = np.where(X[:-1] > 0, 1.0, -1.0)
    W = np.concatenate([[0], np.cumsum(sgn * np.diff(X))])
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.8))
    axes[0].plot(t, X, color=BLUE, lw=0.6, label="$X$")
    axes[0].plot(t, -X, color=RED, lw=0.6, label="$-X$")
    axes[0].plot(t, np.abs(X), color="k", lw=0.9, label="$|X|$ (shared)")
    axes[0].set_title("two solutions driven by the same $W$")
    axes[0].legend(loc="lower left")
    axes[0].set_xlabel("$t$")
    axes[1].plot(t, W, color=GREEN, lw=0.6, label=r"$W=\int\mathrm{sgn}(X)\,dX$")
    axes[1].plot(t, np.abs(X), color="k", lw=0.6, alpha=0.6, label="$|X|$")
    axes[1].set_title(r"$W$ is computed from $|X|$ alone")
    axes[1].legend(loc="lower left")
    axes[1].set_xlabel("$t$")
    save(fig, "weak_tanaka")


def fig_weak_peano():
    rng = np.random.default_rng(43)
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.8), sharey=True)
    t = np.linspace(0, 2, 400)
    for c in [0.0, 0.4, 0.8, 1.2]:
        x = np.where(t > c, ((t - c) / 2) ** 2 * 4 / 4, 0.0)
        x = np.where(t > c, (t - c) ** 2 / 4, 0.0)
        axes[0].plot(t, x, color=RED, lw=0.9)
        axes[0].plot(t, -x, color=BLUE, lw=0.9)
    axes[0].plot(t, 0 * t, "k", lw=1.4)
    axes[0].set_title(r"ODE $\dot x=\mathrm{sgn}(x)\sqrt{|x|}$, $x_0=0$: infinitely many")
    axes[0].set_xlabel("$t$")
    n, T, eps = 4000, 2.0, 0.05
    dt = T / n
    for k in range(14):
        X = np.zeros(n + 1)
        dW = rng.normal(0, np.sqrt(dt), n)
        for i in range(n):
            X[i + 1] = X[i] + np.sign(X[i]) * np.sqrt(abs(X[i])) * dt + eps * dW[i]
        axes[1].plot(np.linspace(0, T, n + 1), X, color=RED if X[-1] > 0 else BLUE, lw=0.6)
    axes[1].set_title(r"SDE $dX=\mathrm{sgn}(X)\sqrt{|X|}\,dt+\varepsilon\,dW$: noise chooses")
    axes[1].set_xlabel("$t$")
    save(fig, "weak_peano")


def fig_weak_bang():
    rng = np.random.default_rng(47)
    n, T, N = 2000, 10.0, 3000
    dt = T / n
    X = np.zeros(N)
    paths = np.zeros((5, n + 1))
    for i in range(n):
        X = X - np.sign(X) * dt + rng.normal(0, np.sqrt(dt), N)
        paths[:, i + 1] = X[:5]
    t = np.linspace(0, T, n + 1)
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 2.7))
    for p in paths:
        axes[0].plot(t, p, lw=0.5)
    axes[0].set_title(r"$dX=-\mathrm{sgn}(X)\,dt+dW$")
    axes[0].set_xlabel("$t$")
    x = np.linspace(-3, 3, 300)
    axes[1].hist(X, bins=60, density=True, color=BLUE, alpha=0.4, label=f"$X_{{{T:g}}}$, {N} paths")
    axes[1].plot(x, np.exp(-2 * np.abs(x)), color=RED, label=r"$e^{-2|x|}$ (stationary)")
    axes[1].legend()
    axes[1].set_xlabel("$x$")
    save(fig, "weak_bang")


if __name__ == "__main__":
    fig_bm_scaling()
    fig_bm_zoom()
    fig_bm_variation()
    fig_bm_reflection()
    fig_bm_lil()
    fig_bm_zeros()
    fig_filt_txi()
    fig_filt_bridge()
    fig_int_sums()
    fig_int_strict_local()
    fig_int_tanaka()
    fig_int_dds()
    fig_gir_tilt()
    fig_gir_reweight()
    fig_gir_lln()
    fig_gir_passage()
    fig_gir_vol()
    fig_weak_tanaka()
    fig_weak_peano()
    fig_weak_bang()
