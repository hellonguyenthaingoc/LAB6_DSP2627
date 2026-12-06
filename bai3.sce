// Bai 3: pho bien do va pho pha cua x1(n) = 0.1^n u(n), x2(n) = d(n)+d(n-1)+d(n-2)+d(n-3)
clc; clear; clf();
w = linspace(-%pi, %pi, 1001);
X1 = 1 ./ (1 - 0.1*exp(-%i*w));
X2 = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w);

subplot(2,2,1); plot(w, abs(X1)); xgrid(); xtitle("|X1(w)|", "w (rad)", "Bien do");
subplot(2,2,2); plot(w, atan(imag(X1), real(X1))); xgrid(); xtitle("Pha X1(w)", "w (rad)", "rad");
subplot(2,2,3); plot(w, abs(X2)); xgrid(); xtitle("|X2(w)|", "w (rad)", "Bien do");
subplot(2,2,4); plot(w, atan(imag(X2), real(X2))); xgrid(); xtitle("Pha X2(w)", "w (rad)", "rad");
