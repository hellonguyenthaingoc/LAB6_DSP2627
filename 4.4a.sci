x_chu_ky = [3, 2, 1, 0, 1, 2];
N = length(x_chu_ky);

n = -6:6;
x = x_chu_ky(pmodulo(n, N) + 1);

k = -3:3;
omega = 2*%pi*k/N;
ck = (3 + 4*cos(omega) + 2*cos(2*omega)) / N;
ck(find(abs(ck) < 1e-12)) = 0;
co_pha = find(abs(ck) > 0);

scf(44);
clf();

subplot(3, 1, 1);
plot2d3(n(:), x(:), style=color("black"));
xtitle("Bai 4.4(a) - Tin hieu tuan hoan", "n", "x(n)");
xgrid();

subplot(3, 1, 2);
plot2d3(k(:), abs(ck(:)), style=color("black"));
xtitle("Pho bien do", "k (omega_k = k*pi/3)", "|c_k|");
xgrid();

subplot(3, 1, 3);
plot(k(co_pha), zeros(1, length(co_pha)), "ro");
xtitle("Pho pha - Khong xac dinh tai k = +/-2", "k", "Pha (rad)");
truc = gca();
truc.data_bounds = [-3.25, -0.5; 3.25, 0.5];
xgrid();

// Parseval: chi tinh k = 0, 1, ..., 5 de dung mot chu ky.
omega_1_chu_ky = 2*%pi*(0:(N-1))/N;
ck_1_chu_ky = (3 + 4*cos(omega_1_chu_ky) ...
                 + 2*cos(2*omega_1_chu_ky)) / N;

P_thoi_gian = sum(abs(x_chu_ky).^2) / N;
P_tan_so = sum(abs(ck_1_chu_ky).^2);

mprintf("P thoi gian = %.6f\n", P_thoi_gian);
mprintf("P tan so    = %.6f\n", P_tan_so);
