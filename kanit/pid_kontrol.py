"""Örnek modelin bağımsız RK4 ve analitik çözüm karşılaştırması. Python 3."""
from math import cos, exp, sin, sqrt


def adim(x, h, kp, ki, kd):
    def turev(z):
        y, v, integral = z
        hata = 1 - y
        u = kp * hata + ki * integral - kd * v
        return (v, u - 2 * v - y, hata)

    def guncelle(k, dt):
        return tuple(a + dt * b for a, b in zip(x, k))

    k1 = turev(x)
    k2 = turev(guncelle(k1, h / 2))
    k3 = turev(guncelle(k2, h / 2))
    k4 = turev(guncelle(k3, h))
    return guncelle([(a + 2*b + 2*c + d) / 6 for a, b, c, d in zip(k1, k2, k3, k4)], h)


def denetle(ad, katsayilar, referans):
    x = (0., 0., 0.)
    h = 0.01
    yanit = [x[0]]
    for _ in range(1200):
        x = adim(x, h, *katsayilar)
        yanit.append(x[0])
    fark = max(abs(y - referans(i*h)) for i, y in enumerate(yanit))
    if fark >= 1e-6:
        raise ValueError(f"{ad} farkı fazla: {fark}")
    tepe = max(yanit)
    print(f"{ad} | y(12 s) = {yanit[-1]:.6f} | tepe = {tepe:.6f} | "
          f"t = {yanit.index(tepe)*h:.2f} s | aşım = {100*max(0, tepe-1):.2f} % | "
          f"en büyük mutlak fark = {fark:.3e}")


if __name__ == "__main__":
    denetle("P", (3, 0, 0), lambda t: 0.75*(1-exp(-t)*(cos(sqrt(3)*t)+sin(sqrt(3)*t)/sqrt(3))))
    denetle("PID", (3, 2, 1), lambda t: 1+exp(-t)*(1-2*cos(t)-sin(t)))
