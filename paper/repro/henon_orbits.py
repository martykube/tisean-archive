"""Exact periodic orbits of the Hénon map (a = 1.4, b = 0.3), periods 1-6.

Ground truth for the upo reproduction (paper Fig. 8). Written as x[n+1] = 1 - a x[n]^2 + b x[n-1],
the scalar form TISEAN's henon program outputs, a period-p orbit is a root of p equations
x[i+1] = 1 - a x[i]^2 + b x[i-1] (indices mod p). Found by Newton's method from a grid of
starting points on the attractor; orbits are reported once, as cyclic sequences, rotated to
start at their largest x, with prime period and the largest eigenvalue magnitude of the
orbit's Jacobian (the "stability" upo prints is this magnitude).

Usage: python3 henon_orbits.py [maxperiod]
"""
import sys
import numpy as np

A, B = 1.4, 0.3


def residual(x):
    p = len(x)
    return np.array([x[(i + 1) % p] - (1 - A * x[i] ** 2 + B * x[i - 1]) for i in range(p)])


def jac(x):
    p = len(x)
    J = np.zeros((p, p))
    for i in range(p):
        J[i, (i + 1) % p] += 1
        J[i, i] += 2 * A * x[i]
        J[i, (i - 1) % p] -= B
    return J


def newton(x, steps=60):
    for _ in range(steps):
        r = residual(x)
        if np.max(np.abs(r)) < 1e-13:
            return x
        try:
            x = x - np.linalg.solve(jac(x), r)
        except np.linalg.LinAlgError:
            return None
        if np.max(np.abs(x)) > 10:
            return None
    return x if np.max(np.abs(residual(x))) < 1e-10 else None


def prime_period(x):
    p = len(x)
    for d in range(1, p + 1):
        if p % d == 0 and np.allclose(x, np.roll(x, d), atol=1e-8):
            return d
    return p


def canonical(x):
    k = int(np.argmax(x))
    return np.roll(x, -k)


def stability(x):
    """Largest |eigenvalue| of the product of the 2x2 map Jacobians along the orbit."""
    M = np.eye(2)
    for i in range(len(x)):
        M = np.array([[-2 * A * x[i], B], [1.0, 0.0]]) @ M
    return max(abs(np.linalg.eigvals(M)))


def orbits(maxp=6, seed=1):
    rng = np.random.default_rng(seed)
    # starting points: segments of a long trajectory on the attractor
    n = 20000
    t = np.zeros(n)
    t[0], t[1] = 0.1, 0.1
    for i in range(1, n - 1):
        t[i + 1] = 1 - A * t[i] ** 2 + B * t[i - 1]
    t = t[1000:]
    found = {}
    for p in range(1, maxp + 1):
        for s in rng.integers(0, len(t) - p, 4000):
            x = newton(t[s:s + p].copy())
            if x is None:
                continue
            q = prime_period(x)
            c = canonical(x[:q])
            key = (q, tuple(np.round(c, 6)))
            found.setdefault(key, c)
    return sorted(found.items(), key=lambda kv: (kv[0][0], -kv[1][0]))


if __name__ == "__main__":
    maxp = int(sys.argv[1]) if len(sys.argv) > 1 else 6
    for (q, _), c in orbits(maxp):
        print(q, f"{stability(c):.6f}", " ".join(f"{v:.9f}" for v in c))
