// Bai 4.2: pho cua xa(t) = A e^{-at}u(t) va xa(t) = A e^{-a|t|}  (chon A = 1, a = 1)
clc; clear; clf();
A = 1; a = 1;
F = linspace(-2, 2, 1001);
Xa = A ./ (a + %i*2*%pi*F);
Xb = 2*a*A ./ (a^2 + (2*%pi*F).^2);

subplot(2,2,1); plot(F, abs(Xa)); xgrid(); xtitle("(a) |Xa(F)|", "F (Hz)", "Bien do");
subplot(2,2,2); plot(F, atan(imag(Xa), real(Xa))); xgrid(); xtitle("(a) Pha Xa(F)", "F (Hz)", "rad");
subplot(2,2,3); plot(F, abs(Xb)); xgrid(); xtitle("(b) |Xa(F)|", "F (Hz)", "Bien do");
subplot(2,2,4); plot(F, zeros(1, length(F))); xgrid(); xtitle("(b) Pha Xa(F)", "F (Hz)", "rad");
