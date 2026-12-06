// Bai 4.9: pho bien do va pho pha cho cau (a), (f), (g)
clc; clear; clf();
w = linspace(-%pi, %pi, 1001);
// (a) x(n) = u(n) - u(n-6)
n = 0:5;  xa = ones(1, length(n));
// (f) x(n) = 2 - n/2, |n| <= 4
nf = -4:4; xf = 2 - nf/2;
// (g) x(n) = {-2, -1, 0, 1, 2}, goc tai n = 0
ng = -2:2; xg = [-2 -1 0 1 2];

Xa = xa * exp(-%i * n'  * w);
Xf = xf * exp(-%i * nf' * w);
Xg = xg * exp(-%i * ng' * w);

subplot(3,2,1); plot(w, abs(Xa)); xgrid(); xtitle("(a) |X(w)|", "w (rad)", "");
subplot(3,2,2); plot(w, atan(imag(Xa), real(Xa))); xgrid(); xtitle("(a) Pha X(w)", "w (rad)", "rad");
subplot(3,2,3); plot(w, abs(Xf)); xgrid(); xtitle("(f) |X(w)|", "w (rad)", "");
subplot(3,2,4); plot(w, atan(imag(Xf), real(Xf))); xgrid(); xtitle("(f) Pha X(w)", "w (rad)", "rad");
subplot(3,2,5); plot(w, abs(Xg)); xgrid(); xtitle("(g) |X(w)|", "w (rad)", "");
subplot(3,2,6); plot(w, atan(imag(Xg), real(Xg))); xgrid(); xtitle("(g) Pha X(w)", "w (rad)", "rad");
