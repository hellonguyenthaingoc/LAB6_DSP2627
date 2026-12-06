// Bai 5: h(n) = d(n) + d(n-1), x(n) = 0.5^n u(n)  ->  Y(w) = H(w)X(w)
clc; clear; clf();
w = linspace(-%pi, %pi, 1001);
H = 1 + exp(-%i*w);
X = 1 ./ (1 - 0.5*exp(-%i*w));
Y = H .* X;

subplot(2,1,1); plot(w, abs(Y)); xgrid(); xtitle("|Y(w)|", "w (rad)", "Bien do");
subplot(2,1,2); plot(w, atan(imag(Y), real(Y))); xgrid(); xtitle("Pha Y(w)", "w (rad)", "rad");
