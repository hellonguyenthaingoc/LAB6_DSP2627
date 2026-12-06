tau = 1;
z = linspace(-4, 4, 4001);  // z = F*tau
F = z / tau;

bien_do = tau * ones(1, length(F));
khac_0 = find(abs(z) > 1e-12);
bien_do(khac_0) = tau * ...
    (sin(%pi*z(khac_0)) ./ (%pi*z(khac_0))).^2;

pha = zeros(1, length(F));
m = round(z);
diem_triet = find((m <> 0) & (abs(z - m) < 1e-12));
bien_do(diem_triet) = 0;
pha(diem_triet) = %nan;

scf(43);
clf();

subplot(2, 1, 1);
plot(F, bien_do, "b");
xtitle("Bai 4.3(a) - Pho bien do", "F (Hz)", "|Xa(F)|");
xgrid();

subplot(2, 1, 2);
plot(F, pha, "r");
xtitle("Bai 4.3(a) - Pho pha", "F (Hz)", "Pha (rad)");
truc = gca();
truc.data_bounds = [min(F), -0.5; max(F), 0.5];
xgrid();
