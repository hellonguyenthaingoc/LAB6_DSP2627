// Bai 4: y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)  ->  H(w) = 1/(1 + 0.1e^{-jw} + 0.2e^{-j2w})
clc; clear; clf();
w = linspace(-%pi, %pi, 1001);
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));

subplot(2,1,1); plot(w, abs(H)); xgrid(); xtitle("|H(w)|", "w (rad)", "Bien do");
subplot(2,1,2); plot(w, atan(imag(H), real(H))); xgrid(); xtitle("Pha H(w)", "w (rad)", "rad");
