%% Setup: Load image and down-sample by 3
clear;close all;  clc;
ww = load("lighthouse.mat");

xx = ww.xx;                  % Grab the image matrix from ww
xx3 = xx(1:3:end, 1:3:end);  % Keep every 3rd row and column

figure();
subplot(1,2,1);
imagesc(xx); colormap(gray(256)); axis image;
title('Original Lighthouse');
subplot(1,2,2);
imagesc(xx3); colormap(gray(256)); axis image;
title('Down Sampling by 3');
%% 3.2(a): 1-D Zero-Order Hold
xr1 = (-2).^(0:6);
L = length(xr1);
nn = ceil((0.999:1:4*L)/4); % Makes [1 1 1 1 2 2 2 2 ...]
xr1hold = xr1(nn);

figure;
subplot(2,1,1);
stem(xr1);

subplot(2,1,2);
stem(xr1hold);
title('3.2(a): 1-D Zero-Order Hold (Factor = 4)');



%% 3.2(b): Zero-Order Hold along rows (stretch width by 3)
[M3, N3] = size(xx3);
nn_cols = ceil((0.999:1:3*N3)/3);
xholdrows = xx3(:, nn_cols);

figure;
imagesc(xholdrows); colormap(gray(256)); axis image;
title('3.2(b): ZOH Along Rows');

%% 3.2(c): Zero-Order Hold along columns (stretch height by 3)
nn_rows = ceil((0.999:1:3*M3)/3);
xhold = xholdrows(nn_rows, :);

figure;
imagesc(xhold); colormap(gray(256)); axis image;
title('3.2(c): Full 2-D ZOH (xhold)');

%% 3.2(d): 1-D Linear Interpolation (step 0.1 -> factor = 10)
n1 = 0:6;
xr1 = (-2).^n1;
tti = 0:0.1:6;
xr1linear = interp1(n1, xr1, tti);

figure;
stem(tti, xr1linear);
title('3.2(d): 1-D Linear Interpolation (Factor = 10)');

%% 3.2(e): 2-D Linear Interpolation on xx3
y_in = 1:M3;
y_out = 1:(1/3):M3;
temp = interp1(y_in, double(xx3), y_out); % Interpolate down columns

x_in = 1:N3;
x_out = 1:(1/3):N3;
xxlinear = interp1(x_in, temp.', x_out).'; % Transpose, interpolate rows, transpose back

figure;
imagesc(xxlinear); colormap(gray(256)); axis image;
title('3.2(e): 2-D Linear Interpolation (xxlinear)');

%% 3.2(f) : Compare Original (xx), ZOH (xhold), and Linear (xxlinear)

% 1. Full-image comparison (part f)
figure;
subplot(1, 3, 1);
imagesc(xx); colormap(gray(256)); axis image off;
title('Original (xx)');

subplot(1, 3, 2);
imagesc(xhold); colormap(gray(256)); axis image off;
title('Zero-Order Hold (xhold)');

subplot(1, 3, 3);
imagesc(xxlinear); colormap(gray(256)); axis image off;
title('Linear Interp (xxlinear)');

%% 3.2(g): Zoomed-in patch Compare Original (xx), ZOH (xhold), and Linear (xxlinear)

rows = 180:260;
cols = 180:300;

figure;
subplot(1, 3, 1);
imagesc(xx(rows, cols)); colormap(gray(256)); axis image off;
title('Patch: Original');

subplot(1, 3, 2);
imagesc(xhold(rows, cols)); colormap(gray(256)); axis image off;
title('Patch: ZOH (xhold)');

subplot(1, 3, 3);
imagesc(xxlinear(rows, cols)); colormap(gray(256)); axis image off;
title('Patch: Linear (xxlinear)');