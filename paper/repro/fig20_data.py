"""Input for paper Fig. 20: x_n = 0.7 x_{n-1} + eta_n (Gaussian, unit variance), measured
as s_n = x_n^3, 2000 samples, with an artefact at samples 200-220 (1-based). The paper gives
the process and the artefact's location only; the artefact here is a constant 80, the level of
the plateau in the published upper trace. Standard library only, fixed seed, so every build
gets the same file.  python3 fig20_data.py > ar.dat; also writes exclude.dat (200..220)."""
import random
r = random.Random(1999)
x, out = 0.0, []
for _ in range(1000):          # transient
    x = 0.7 * x + r.gauss(0.0, 1.0)
for n in range(1, 2001):
    x = 0.7 * x + r.gauss(0.0, 1.0)
    out.append(80.0 if 200 <= n <= 220 else x ** 3)
print("\n".join(f"{v:.6f}" for v in out))
with open("exclude.dat", "w") as f:
    f.write("\n".join(str(n) for n in range(200, 221)) + "\n")
