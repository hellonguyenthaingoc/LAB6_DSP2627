A = 1;
tau = 1;
k = -5:5;

F = k / tau;
ck = (2*A/%pi) ./ (1 - 4*k.^2);
P_vach = abs(ck).^2;

scf(41);
clf();
plot2d3(F(:), P_vach(:), style=color("blue"));
xtitle("Bai 4.1(c) - Mat do pho cong suat", ...
       "F (Hz)", "Trong so |c_k|^2");
xgrid();
