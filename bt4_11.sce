// Bai 4.11: y(n) co Y(w) = XI(w) + XR(w)e^{j2w}, voi x(n) = {1, 0, -1, 2, 3}, goc tai so 2
clc; clear; clf();
n  = -3:1;
x  = [1 0 -1 2 3];
xr = x($:-1:1);                       // x(-n) tren mien n = -1..3
m  = -3:3;                            // mien chung de tinh phan chan / le
X1 = [x 0 0]; X2 = [0 0 xr];          // x(m) va x(-m) tren m = -3..3
xe = (X1 + X2)/2;                     // phan chan  <-> XR(w)
xo = (X1 - X2)/2;                     // phan le    <-> j XI(w)

// y(n) = xe(n+2) - j xo(n), n = -5..3
ny = -5:3;
y = zeros(1, length(ny));
y(1:7) = y(1:7) + xe;                 // xe(n+2): dich trai 2 mau -> n = -5..1
y(3:9) = y(3:9) - %i*xo;              // -j xo(n): n = -3..3
disp([ny' real(y)' imag(y)']);

subplot(2,1,1); plot2d3(ny, real(y)); xgrid(); xtitle("Re{y(n)}", "n", "");
subplot(2,1,2); plot2d3(ny, imag(y)); xgrid(); xtitle("Im{y(n)}", "n", "");
