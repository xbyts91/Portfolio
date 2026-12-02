"""Generate every figure used by the complex-analysis notes.

Usage (from any directory):
    python3 make_figures.py

All figures are written as SVG next to this script. Phase portraits (domain
colourings) are embedded as raster images inside the SVG; everything else is
vector.
"""

from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from matplotlib.colors import hsv_to_rgb
from matplotlib.patches import Polygon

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
        "savefig.dpi": 150,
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


def grid(xmin, xmax, ymin, ymax, n=500):
    x = np.linspace(xmin, xmax, n)
    y = np.linspace(ymin, ymax, n)
    X, Y = np.meshgrid(x, y)
    return X + 1j * Y


def phase_portrait(w):
    """Domain colouring: hue = arg w, brightness steps = log|w| contours."""
    with np.errstate(all="ignore"):
        hue = (np.angle(w) / (2 * np.pi)) % 1.0
        logm = np.log(np.abs(w))
        frac = logm / np.log(2.0) - np.floor(logm / np.log(2.0))  # one band per doubling
        val = 0.72 + 0.28 * frac
        bad = ~np.isfinite(logm)
    val = np.where(bad, 1.0, val)
    hue = np.where(np.isfinite(hue), hue, 0.0)
    sat = np.where(bad, 0.0, 0.85)
    return hsv_to_rgb(np.stack([hue, sat, val], axis=-1))


def show_phase(ax, f, box, n=500, title=None):
    Z = grid(*box, n=n)
    with np.errstate(all="ignore"):
        W = f(Z)
    ax.imshow(phase_portrait(W), extent=box, origin="lower", interpolation="bilinear")
    ax.set_xlabel(r"$\mathrm{Re}\,z$")
    ax.set_ylabel(r"$\mathrm{Im}\,z$")
    if title:
        ax.set_title(title)
    for s in ax.spines.values():
        s.set_visible(True)


# ---------------------------------------------------------------------------
# 01  Holomorphic functions
# ---------------------------------------------------------------------------


def fig_holo_conformal():
    """A square grid and its images under z^2 and exp: right angles survive."""
    fig, axes = plt.subplots(1, 3, figsize=(8.4, 2.9))
    xs = np.linspace(0.2, 1.6, 8)
    ys = np.linspace(0.2, 1.6, 8)
    s = np.linspace(0.2, 1.6, 200)
    maps = [
        (lambda z: z, r"$z$"),
        (lambda z: z**2, r"$z \mapsto z^2$"),
        (lambda z: np.exp(z), r"$z \mapsto e^{z}$"),
    ]
    for ax, (f, title) in zip(axes, maps):
        for x in xs:
            w = f(x + 1j * s)
            ax.plot(w.real, w.imag, color=BLUE, lw=0.8)
        for y in ys:
            w = f(s + 1j * y)
            ax.plot(w.real, w.imag, color=RED, lw=0.8)
        ax.set_aspect("equal")
        ax.set_title(title)
    axes[0].set_xlabel("vertical lines (blue), horizontal lines (red)")
    save(fig, "holo_conformal")


def fig_holo_taylor():
    """Taylor series of 1/(1+x^2) at 0: smooth on R, but radius 1 because of +-i."""
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.0), gridspec_kw={"width_ratios": [1.4, 1]})
    x = np.linspace(-1.6, 1.6, 600)
    ax = axes[0]
    ax.plot(x, 1 / (1 + x**2), color="k", lw=1.6, label=r"$1/(1+x^2)$")
    cols = [ORANGE, GREEN, BLUE, PURPLE]
    for N, c in zip([2, 6, 12, 24], cols):
        S = sum((-1) ** k * x ** (2 * k) for k in range(N + 1))
        ax.plot(x, S, color=c, lw=0.9, label=rf"partial sum to $x^{{{2 * N}}}$")
    ax.axvspan(-1.6, -1, color=GREY, alpha=0.12)
    ax.axvspan(1, 1.6, color=GREY, alpha=0.12)
    ax.set_ylim(-0.6, 1.6)
    ax.set_xlabel("$x$")
    ax.legend(loc="upper center", ncol=2, fontsize=7.5)
    ax.set_title("on the real line")

    ax = axes[1]
    show_phase(ax, lambda z: 1 / (1 + z**2), (-2, 2, -2, 2), n=400, title=r"in $\mathbb{C}$: poles at $\pm i$")
    t = np.linspace(0, 2 * np.pi, 300)
    ax.plot(np.cos(t), np.sin(t), color="k", lw=1.0, ls="--")
    ax.plot([0, 0], [1, -1], "o", ms=4, mfc="white", mec="k")
    ax.plot([-2, 2], [0, 0], color="k", lw=0.6)
    save(fig, "holo_taylor")


def fig_holo_phase():
    """How to read a phase portrait, and the maximum principle."""
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.6))
    f = lambda z: (z - 1) * (z + 1 - 1j) ** 2 / (z + 0.5 + 1.2j)
    show_phase(axes[0], f, (-2.5, 2.5, -2.5, 2.5), title=r"$\frac{(z-1)(z+1-i)^2}{z+0.5+1.2i}$")
    axes[0].annotate("simple zero", (1, 0), (1.3, 1.4), arrowprops=dict(arrowstyle="->"), fontsize=8)
    axes[0].annotate("double zero", (-1, 1), (-2.3, 2.0), arrowprops=dict(arrowstyle="->"), fontsize=8)
    axes[0].annotate("pole", (-0.5, -1.2), (0.6, -2.1), arrowprops=dict(arrowstyle="->"), fontsize=8)

    ax = axes[1]
    r = np.linspace(0, 1, 120)
    th = np.linspace(0, 2 * np.pi, 240)
    R, TH = np.meshgrid(r, th)
    Z = R * np.exp(1j * TH)
    g = lambda z: np.exp(z) + 0.6 * z**3
    cs = ax.contourf(Z.real, Z.imag, np.abs(g(Z)), levels=20, cmap="Blues")
    k = np.argmax(np.abs(g(np.exp(1j * th))))
    zmax = np.exp(1j * th[k])
    ax.plot(zmax.real, zmax.imag, "*", color=RED, ms=12)
    ax.set_aspect("equal")
    ax.set_title(r"$|e^z + 0.6z^3|$ on the unit disc: max on the boundary")
    fig.colorbar(cs, ax=ax, shrink=0.8)
    save(fig, "holo_phase")


# ---------------------------------------------------------------------------
# 02  Meromorphic functions
# ---------------------------------------------------------------------------


def fig_mero_singularities():
    fig, axes = plt.subplots(1, 3, figsize=(8.6, 3.0))
    show_phase(axes[0], lambda z: np.sin(z) / z, (-1, 1, -1, 1), n=400, title=r"removable: $\sin z / z$")
    show_phase(axes[1], lambda z: 1 / z**3, (-1, 1, -1, 1), n=400, title=r"pole of order 3: $1/z^3$")
    show_phase(axes[2], lambda z: np.exp(1 / z), (-0.5, 0.5, -0.5, 0.5), n=700, title=r"essential: $e^{1/z}$")
    for ax in axes[1:]:
        ax.set_ylabel("")
    save(fig, "mero_singularities")


def fig_mero_argument():
    """Argument principle: image of a circle winds around 0 (#zeros - #poles) times."""
    p = lambda z: (z - 0.5) * (z + 0.4 - 0.5j) * (z + 0.3 + 0.6j) / (z - 1.6)
    t = np.linspace(0, 2 * np.pi, 2000)
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.5))
    show_phase(axes[0], p, (-2, 2, -2, 2), n=450, title=r"3 zeros inside $|z|=1$, pole outside")
    axes[0].plot(np.cos(t), np.sin(t), color="k", lw=1.2)
    w = p(np.exp(1j * t))
    ax = axes[1]
    ax.plot(w.real, w.imag, color=BLUE, lw=1.0)
    ax.plot(0, 0, "o", color=RED)
    ax.axhline(0, color=GREY, lw=0.5)
    ax.axvline(0, color=GREY, lw=0.5)
    ax.set_aspect("equal")
    ax.set_title(r"image curve $f(e^{it})$ winds 3 times around $0$")
    k = 300
    ax.annotate("", xy=(w[k + 5].real, w[k + 5].imag), xytext=(w[k].real, w[k].imag),
                arrowprops=dict(arrowstyle="->", color=BLUE, lw=1.4))
    save(fig, "mero_argument")


def fig_mero_rouche():
    """Rouche: dog on a leash. f = z^5, g = f + h with |h| < |f| on |z|=1."""
    t = np.linspace(0, 2 * np.pi, 3000)
    z = np.exp(1j * t)
    f = z**5
    h = 0.7 * np.exp(2j * t) * (0.5 + 0.5 * np.cos(3 * t + 0.4))  # |h| <= 0.7 < 1 = |f|
    fig, ax = plt.subplots(figsize=(4.2, 4.0))
    ax.plot(f.real, f.imag, color=GREY, lw=1.0, label=r"$f(e^{it}) = e^{5it}$")
    ax.plot((f + h).real, (f + h).imag, color=BLUE, lw=0.9, label=r"$(f+h)(e^{it})$, $|h|<|f|$")
    for k in range(0, 3000, 37):
        ax.plot([f[k].real, (f + h)[k].real], [f[k].imag, (f + h)[k].imag], color=ORANGE, lw=0.6)
    ax.plot(0, 0, "o", color=RED)
    ax.set_aspect("equal")
    ax.legend(loc="lower left", fontsize=7.5)
    ax.set_title("leash shorter than distance to 0:\nsame winding number")
    save(fig, "mero_rouche")


# ---------------------------------------------------------------------------
# 03  Picard
# ---------------------------------------------------------------------------


def fig_pic_preimages():
    """Solutions of e^{1/z} = w accumulate at 0 for every w != 0."""
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.5))
    for w, c, mk, lab in [(1 + 1j, BLUE, "o", "1+i"), (-2.0, RED, "s", "-2"), (0.01j, GREEN, "^", "0.01i")]:
        L = np.log(complex(w))
        k = np.arange(-60, 61)
        z = 1 / (L + 2j * np.pi * k)
        axes[0].plot(z.real, z.imag, mk, ms=3, color=c, label=rf"$e^{{1/z}} = {lab}$")
    axes[0].set_xlim(-0.12, 0.08)
    axes[0].set_ylim(-0.2, 0.2)
    axes[0].set_xlabel(r"$\mathrm{Re}\,z$ (stretched)")
    axes[0].legend(loc="upper right", fontsize=7.5)
    axes[0].set_title("preimages pile up at the essential singularity")
    axes[0].plot(0, 0, "+", color="k", ms=10)
    show_phase(axes[1], lambda z: np.exp(1 / z), (-0.08, 0.08, -0.08, 0.08), n=700,
               title=r"$e^{1/z}$ near $0$: every colour, every shade")
    save(fig, "pic_preimages")


def _geodesic(ax, a, b, **kw):
    """Hyperbolic geodesic in the upper half plane between boundary points a, b (b may be inf)."""
    if np.isinf(b):
        ax.plot([a, a], [0, 5], **kw)
        return
    c, r = (a + b) / 2, abs(b - a) / 2
    t = np.linspace(0, np.pi, 200)
    ax.plot(c + r * np.cos(t), r * np.sin(t), **kw)


def fig_pic_farey():
    """Farey tessellation of H: the tiling by Gamma(2)-translates of the lambda-triangle."""
    from fractions import Fraction

    fig, ax = plt.subplots(figsize=(8.2, 3.4))
    # shade the fundamental ideal triangle (0, 1, inf) and its reflection (-1, 0, inf)
    t = np.linspace(0, np.pi, 200)
    ax.fill(np.r_[0, 0.5 - 0.5 * np.cos(t), 1, 1, 0], np.r_[0, 0.5 * np.sin(t), 0, 5, 5], color=BLUE, alpha=0.18)
    ax.fill(np.r_[-1, -0.5 - 0.5 * np.cos(t), 0, 0, -1], np.r_[0, 0.5 * np.sin(t), 0, 5, 5], color=RED, alpha=0.18)
    # Farey neighbours: p/q and r/s adjacent iff |ps - qr| = 1
    fr = set()
    for q in range(1, 13):
        for p in range(-3 * q, 3 * q + 1):
            fr.add(Fraction(p, q))
    fr = sorted(fr)
    for i, a in enumerate(fr):
        for b in fr[i + 1:]:
            if abs(a.numerator * b.denominator - a.denominator * b.numerator) == 1:
                if b.denominator + a.denominator <= 13:
                    _geodesic(ax, float(a), float(b), color="k", lw=0.45)
    for n in range(-3, 4):
        _geodesic(ax, n, np.inf, color="k", lw=0.45)
    ax.set_xlim(-2.6, 2.6)
    ax.set_ylim(0, 1.6)
    ax.set_aspect("equal")
    ax.text(0.5, 1.1, r"$\lambda$ maps this" "\n" "triangle onto one" "\n" "half-plane", ha="center", fontsize=8)
    ax.text(-0.5, 1.1, "...and this one\nonto the other", ha="center", fontsize=8)
    ax.set_xlabel(r"$\mathrm{Re}\,\tau$  (vertices of the tiling are the rationals and $\infty$)")
    ax.set_title(r"The universal cover $\lambda:\mathbb{H}\to\mathbb{C}\setminus\{0,1\}$: tiling by ideal triangles")
    save(fig, "pic_farey")


def fig_pic_montel():
    """Rescaling picture behind Great Picard: f_n(z) = f(z/2^n) on an annulus."""
    fig, axes = plt.subplots(1, 3, figsize=(8.6, 2.9))
    f = lambda z: np.exp(1 / z)
    for ax, n in zip(axes, [3, 4, 5]):
        s = 2.0**-n
        show_phase(ax, lambda z, s=s: f(s * z), (-2, 2, -2, 2), n=450, title=rf"$f_{n}(z) = e^{{2^{{{n}}}/z}}$")
        t = np.linspace(0, 2 * np.pi, 200)
        for r in (0.5, 2.0):
            ax.plot(r * np.cos(t), r * np.sin(t), color="k", lw=0.6, ls="--")
    for ax in axes[1:]:
        ax.set_ylabel("")
    save(fig, "pic_montel")


# ---------------------------------------------------------------------------
# 04  Riemann surfaces
# ---------------------------------------------------------------------------


def fig_rs_sheets():
    """The Riemann surfaces of sqrt(z) and log(z) as graphs over the plane."""
    fig = plt.figure(figsize=(8.6, 3.6))
    r = np.linspace(0.05, 1.5, 40)

    ax = fig.add_subplot(1, 2, 1, projection="3d")
    th = np.linspace(0, 4 * np.pi, 240)
    R, TH = np.meshgrid(r, th)
    X, Y = R * np.cos(TH), R * np.sin(TH)
    Zs = np.sqrt(R) * np.cos(TH / 2)  # Re sqrt along continuous branch
    ax.plot_surface(X, Y, Zs, facecolors=plt.cm.twilight((TH % (4 * np.pi)) / (4 * np.pi)),
                    rstride=4, cstride=2, linewidth=0, antialiased=True, shade=False)
    ax.set_title(r"$\mathrm{Re}\sqrt{z}$: two sheets, one surface")
    ax.view_init(24, -60)
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_zticks([])

    ax = fig.add_subplot(1, 2, 2, projection="3d")
    th = np.linspace(-3 * np.pi, 3 * np.pi, 300)
    R, TH = np.meshgrid(r, th)
    X, Y = R * np.cos(TH), R * np.sin(TH)
    ax.plot_surface(X, Y, TH, facecolors=plt.cm.twilight((TH % (2 * np.pi)) / (2 * np.pi)),
                    rstride=4, cstride=2, linewidth=0, antialiased=True, shade=False)
    ax.set_title(r"$\mathrm{Im}\log z$: infinitely many sheets")
    ax.view_init(18, -60)
    ax.set_xticks([])
    ax.set_yticks([])
    ax.set_zticks([])
    save(fig, "rs_sheets")


def fig_rs_monodromy():
    """Continuing sqrt(z(z-1)(z-2)) around one vs two branch points."""
    fig, ax2 = plt.subplots(2, 2, figsize=(8.4, 4.6), gridspec_kw={"height_ratios": [1, 2.6]})
    axes = ax2[1]
    br = np.array([0, 1, 2])
    loops = [
        (lambda t: 0.45 * np.exp(1j * t), "around $0$: $w$ returns as $-w$"),
        (lambda t: 0.5 + 0.85 * np.cos(t) + 0.5j * np.sin(t), "around $0$ and $1$: $w$ returns"),
    ]
    for ax, ins, (gam, title) in zip(axes, ax2[0], loops):
        t = np.linspace(0, 2 * np.pi, 4000)
        z = gam(t)
        w2 = z * (z - 1) * (z - 2)
        w = np.empty_like(w2)
        w[0] = np.sqrt(w2[0])
        for k in range(1, len(t)):
            c = np.sqrt(w2[k])
            w[k] = c if abs(c - w[k - 1]) < abs(c + w[k - 1]) else -c
        ax.plot(w.real, w.imag, color=BLUE, lw=1.1)
        k = len(t) // 3
        ax.annotate("", xy=(w[k + 20].real, w[k + 20].imag), xytext=(w[k].real, w[k].imag),
                    arrowprops=dict(arrowstyle="->", color=BLUE, lw=1.3))
        ax.plot(w[0].real, w[0].imag, "o", color=GREEN, ms=7, label="start")
        ax.plot(w[-1].real, w[-1].imag, "s", mfc="none", mec=RED, ms=9, mew=1.5, label="end")
        ax.plot(0, 0, "+", color="k", ms=8)
        ax.set_aspect("equal")
        ax.set_xlabel(title)
        ax.legend(loc="center", fontsize=7.5)
        ins.plot(z.real, z.imag, color="k", lw=0.8)
        ins.plot(br, 0 * br, "x", color=RED)
        ins.set_aspect("equal")
        ins.set_xticks([])
        ins.set_yticks([])
        ins.set_xlim(-0.6, 2.4)
        ins.set_ylim(-0.7, 0.7)
        ins.set_title("loop in the $z$-plane (branch points marked)", fontsize=8.5)
        for sp in ins.spines.values():
            sp.set_visible(False)
    save(fig, "rs_monodromy")


# ---------------------------------------------------------------------------
# 05  Complex tori
# ---------------------------------------------------------------------------


def lattice_sum_wp(Z, w1, w2, M=25):
    """Weierstrass p by truncated (symmetric) lattice sum. Good enough for pictures."""
    P = 1 / Z**2
    for m in range(-M, M + 1):
        for n in range(-M, M + 1):
            if m == 0 and n == 0:
                continue
            w = m * w1 + n * w2
            P = P + 1 / (Z - w) ** 2 - 1 / w**2
    return P


def g2g3(w1, w2, M=200):
    m, n = np.meshgrid(np.arange(-M, M + 1), np.arange(-M, M + 1))
    w = (m * w1 + n * w2).ravel()
    w = w[w != 0]
    return 60 * np.sum(w**-4), 140 * np.sum(w**-6)


def fig_tor_lattice():
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.6))
    ax = axes[0]
    w1, w2 = 1.0, 0.35 + 0.9j
    pts = np.array([m * w1 + n * w2 for m in range(-3, 4) for n in range(-2, 3)])
    ax.plot(pts.real, pts.imag, "o", color="k", ms=3)
    P = np.array([0, w1, w1 + w2, w2])
    ax.add_patch(Polygon(np.c_[P.real, P.imag], closed=True, fc=BLUE, alpha=0.25, ec=BLUE))
    ax.annotate("", xy=(w1, 0), xytext=(0, 0), arrowprops=dict(arrowstyle="->", color=RED, lw=1.5))
    ax.annotate("", xy=(w2.real, w2.imag), xytext=(0, 0), arrowprops=dict(arrowstyle="->", color=GREEN, lw=1.5))
    ax.text(0.5, -0.18, r"$\omega_1$", color=RED, ha="center")
    ax.text(0.05, 0.5, r"$\omega_2$", color=GREEN)
    # glue arrows on opposite sides
    for a, b, c in [(0, w1, RED), (w2, w1 + w2, RED)]:
        mid = (a + b) / 2
        ax.annotate("", xy=(mid.real + 0.08, mid.imag), xytext=(mid.real - 0.08, mid.imag),
                    arrowprops=dict(arrowstyle="-|>", color=c))
    for a, b, c in [(0, w2, GREEN), (w1, w1 + w2, GREEN)]:
        mid = (a + b) / 2
        d = (b - a) / abs(b - a) * 0.08
        ax.annotate("", xy=((mid + d).real, (mid + d).imag), xytext=((mid - d).real, (mid - d).imag),
                    arrowprops=dict(arrowstyle="-|>", color=c))
    ax.set_aspect("equal")
    ax.set_xlim(-2.2, 2.8)
    ax.set_ylim(-1.9, 1.9)
    ax.set_title(r"$\Lambda = \mathbb{Z}\omega_1 + \mathbb{Z}\omega_2$; glue opposite sides")

    Z = grid(-0.3, 2.3, -0.3, 2.0, n=420)
    W = lattice_sum_wp(Z, w1, w2, M=18)
    show_phase(axes[1], lambda z: W, (-0.3, 2.3, -0.3, 2.0), title=r"$\wp(z)$: doubly periodic, double poles at $\Lambda$")
    P2 = np.array([0, w1, w1 + w2, w2, 0])
    axes[1].plot(P2.real, P2.imag, color="k", lw=0.8)
    save(fig, "tor_lattice")


def fig_tor_cubic():
    """Real points of y^2 = 4x^3 - g2 x - g3 for two lattices, and the chord law."""
    fig, axes = plt.subplots(1, 2, figsize=(8.4, 3.4))
    cases = [
        ((1.0, 1j), r"square lattice $\mathbb{Z}+i\mathbb{Z}$"),
        ((1.0, 0.5 + 0.9j), r"lattice $\mathbb{Z} + (0.5+0.9i)\mathbb{Z}$"),
    ]
    for ax, ((w1, w2), title) in zip(axes, cases):
        g2, g3 = g2g3(w1, w2)
        g2, g3 = g2.real, g3.real
        x = np.linspace(-9, 13, 40000)
        rhs = 4 * x**3 - g2 * x - g3
        ok = rhs >= 0
        y = np.sqrt(np.where(ok, rhs, np.nan))
        ax.plot(x, y, color=BLUE, lw=1.2)
        ax.plot(x, -y, color=BLUE, lw=1.2)
        ax.axhline(0, color=GREY, lw=0.5)
        ax.set_title(title + rf", $g_2\approx{g2:.1f}$, $g_3\approx{g3:.1f}$", fontsize=8.5)
        ax.set_xlim(-9, 13)
        ax.set_ylim(-75, 75)
        ax.set_xlabel("$x = \\wp(z)$")
        ax.set_ylabel("$y = \\wp'(z)$")
    # chord-tangent law on the second curve
    ax = axes[0]
    g2, g3 = [v.real for v in g2g3(1.0, 1j)]
    roots = np.sort(np.roots([4, 0, -g2, -g3]).real)
    xP, xQ = roots[0] + 2.0, roots[-1] + 1.0
    yP = np.sqrt(4 * xP**3 - g2 * xP - g3)
    yQ = -np.sqrt(4 * xQ**3 - g2 * xQ - g3)
    m = (yQ - yP) / (xQ - xP)
    xR = m**2 / 4 - xP - xQ
    yR = yP + m * (xR - xP)
    xx = np.linspace(-9, 13, 10)
    ax.plot(xx, yP + m * (xx - xP), color=ORANGE, lw=0.9)
    ax.plot([xP, xQ, xR], [yP, yQ, yR], "o", color=RED, ms=4)
    ax.plot([xR, xR], [yR, -yR], ls="--", color=GREY, lw=0.8)
    ax.plot(xR, -yR, "o", color=GREEN, ms=5)
    ax.annotate("$P$", (xP, yP), (xP + 0.3, yP + 4), fontsize=9)
    ax.annotate("$Q$", (xQ, yQ), (xQ + 0.3, yQ), fontsize=9)
    ax.annotate("$P+Q$", (xR, -yR), (xR + 0.4, -yR - 9), fontsize=9, color=GREEN)
    ax.annotate("$R$", (xR, yR), (xR + 0.4, yR + 3), fontsize=9)
    save(fig, "tor_cubic")


def fig_tor_moduli():
    """Fundamental domain of SL2(Z) acting on H, with a few translates."""
    fig, ax = plt.subplots(figsize=(7.6, 3.6))
    t = np.linspace(0, np.pi, 400)
    # the standard fundamental domain
    th = np.linspace(np.pi / 3, 2 * np.pi / 3, 100)
    bx = np.r_[0.5, 0.5, np.cos(th), -0.5, -0.5]
    by = np.r_[3, np.sin(th[0]), np.sin(th), np.sin(th[-1]), 3]
    ax.fill(bx, by, color=BLUE, alpha=0.25)
    # genuine SL2(Z)-translates of the boundary of the fundamental domain
    bnd = np.r_[0.5 + 1j * np.linspace(40, np.sqrt(3) / 2, 400), np.exp(1j * th),
                -0.5 + 1j * np.linspace(np.sqrt(3) / 2, 40, 400)]
    mats = {(1, 0, 0, 1)}
    gens = [(1, 1, 0, 1), (1, -1, 0, 1), (0, -1, 1, 0)]
    frontier = set(mats)
    for _ in range(9):
        new = set()
        for (a, b, c, d) in frontier:
            for (p, q, r, s_) in gens:
                m = (a * p + b * r, a * q + b * s_, c * p + d * r, c * q + d * s_)
                if max(map(abs, m)) <= 12 and m not in mats:
                    new.add(m)
        mats |= new
        frontier = new
    for (a, b, c, d) in mats:
        im = (a * bnd + b) / (c * bnd + d)
        ax.plot(im.real, im.imag, color="k", lw=0.4)
    rho = np.exp(2j * np.pi / 3)
    for pt, lab in [(1j, "$i$"), (rho, r"$\rho$"), (rho + 1, r"$\rho+1$")]:
        ax.plot(pt.real, pt.imag, "o", color=RED, ms=4)
        ax.annotate(lab, (pt.real, pt.imag), (pt.real + 0.05, pt.imag + 0.08), fontsize=9)
    ax.text(0, 1.7, r"$|\tau|\geq 1,\ |\mathrm{Re}\,\tau|\leq 1/2$", ha="center", fontsize=9)
    ax.set_xlim(-2.2, 2.2)
    ax.set_ylim(0, 2.2)
    ax.set_aspect("equal")
    ax.set_xlabel(r"$\mathrm{Re}\,\tau$")
    ax.set_title(r"Moduli of elliptic curves: $\mathbb{H}/\mathrm{SL}_2(\mathbb{Z})$ (shaded fundamental domain)")
    save(fig, "tor_moduli")


if __name__ == "__main__":
    fig_holo_conformal()
    fig_holo_taylor()
    fig_holo_phase()
    fig_mero_singularities()
    fig_mero_argument()
    fig_mero_rouche()
    fig_pic_preimages()
    fig_pic_farey()
    fig_pic_montel()
    fig_rs_sheets()
    fig_rs_monodromy()
    fig_tor_lattice()
    fig_tor_cubic()
    fig_tor_moduli()
