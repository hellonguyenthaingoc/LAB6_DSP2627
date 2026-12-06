// Bai 4.5: x(n) = 2 + 2cos(pi n/4) + cos(pi n/2) + 0.5cos(3pi n/4), chu ky N = 8
clc; clear; clf();
N = 8; n = 0:N-1;
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);
c = fft(x)/N;                 // he so chuoi Fourier c_k, k = 0..N-1
Sxx = abs(c).^2;              // mat do pho cong suat
P = sum(Sxx)                  // cong suat (Parseval)
Pt = sum(x.^2)/N              // kiem tra trong mien thoi gian

plot2d3(0:N-1, Sxx); xgrid(); xtitle("Mat do pho cong suat |c_k|^2", "k", "|c_k|^2");
