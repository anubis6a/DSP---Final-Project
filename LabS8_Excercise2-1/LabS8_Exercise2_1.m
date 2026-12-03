%% ECE 6530 - Final Project
% Author: Eric Ayers
% Team Members: Devon, Hieu, Ryan 
%
% Synthesizes a linear-FM chirp sweeping from 1000 Hz to 11000 Hz over 4 s
% sampled at fs = 4000 Hz, plots its STFT spectrogram using a home grown
% plotspec() function/implementation
%
% How to run:
% In the Command Window run:
%   opts = struct('format', 'html', 'useNewFigure', false);
%   publish('LabS8_Exercise2-1.m', opts);

clear; close all; clc;

% Color palette
C = struct( ...
    'base',     [30, 30, 46]   / 255, ... % #1e1e2e
    'mantle',   [24, 24, 37]   / 255, ... % #181825
    'surface0', [49, 50, 68]   / 255, ... % #313244
    'surface1', [69, 71, 90]   / 255, ... % #45475a
    'overlay0', [108, 112, 134]/ 255, ... % #6c7086
    'subtext0', [166, 173, 200]/ 255, ... % #a6adc8
    'text',     [205, 214, 244]/ 255, ... % #cdd6f4
    'blue',     [137, 180, 250]/ 255, ... % #89b4fa
    'teal',     [148, 226, 213]/ 255, ... % #94e2d5
    'green',    [166, 227, 161]/ 255, ... % #a6e3a1
    'yellow',   [249, 226, 175]/ 255, ... % #f9e2af
    'peach',    [250, 179, 135]/ 255, ... % #fab387
    'red',      [243, 139, 168]/ 255, ... % #f38ba8
    'mauve',    [203, 166, 247]/ 255  ... % #cba6f7
);

style_axes = @(ax) set(ax, ...
    'Color', C.mantle, ...
    'XColor', C.subtext0, ...
    'YColor', C.subtext0, ...
    'GridColor', C.surface1, ...
    'GridAlpha', 0.5, ...
    'FontSize', 10, ...
    'Box', 'on');

% Non-uniform colormap for figure 1
pos   = [0.00, 0.05, 0.16, 0.30, 0.44, 0.56, 0.78, 1.00];
stops = [ ...
    C.mantle;   ... 
    C.surface0; ... 
    C.mauve;    ... 
    C.blue;     ... 
    C.teal;     ... 
    C.yellow;   ... 
    C.peach;    ... 
    C.red       ... 
    ];
cmap_mocha = interp1(pos, stops, linspace(0, 1, 256));

%% Part 2.1(a)
% Instantaneous frequency is fi(t) = 2*mu*t + f0.
% Starting at f1 = 1000 Hz (t = 0) and ending at f2 = 11000 Hz (t = 4):
%   f0 = 1000 Hz
%   2*mu = (11000 - 1000) / (4 - 0) = 2500 Hz/s  ->  mu = 1250 Hz/s^2
%   psi(t) = 2*pi*(1250)*t^2 + 2*pi*(1000)*t + phi
%
% Sampling at fs = 4000 Hz gives a Nyquist limit of fs/2 = 2000 Hz.
% Once fi(t) hits 2000 Hz at t = 0.4 s, the signal aliases.

fSamp  = 4000;
dt     = 1 / fSamp;
tStart = 0;
tStop  = 4;
tt     = tStart:dt:tStop;

f1    = 1000;
f2    = 11000;
fzero = f1;
mu    = (f2 - f1) / (2 * (tStop - tStart)); % 1250 Hz/s^2
phi   = 2 * pi * rand;

psi = 2 * pi * mu * (tt.^2) + 2 * pi * fzero * tt + phi;
cc  = real(7.7 * exp(1j * psi));

%% Part 2.1(b)
% L_SECT = 128 samples -> T_SECT = 128 / 4000 = 0.032 s (32 ms).
% A shorter section gives finer time resolution so the 2500 Hz/s sweep and its
% sharp points at 0 Hz and 2000 Hz are well defined.

L_SECT = 128;
T_SECT = L_SECT / fSamp;
fprintf('mu = %.1f Hz/s^2, f0 = %.1f Hz\n', mu, fzero);
fprintf('L_SECT = %d samples, T_SECT = %.4f s\n', L_SECT, T_SECT);

f1_fig = figure(1);
set(f1_fig, 'Color', C.base, 'Position', [100, 100, 860, 520]);
plotspec(cc, fSamp, L_SECT);
ax1 = gca;
colormap(ax1, cmap_mocha);
cb = colorbar;
set(cb, 'Color', C.subtext0);
cb.Label.String = 'Magnitude';
cb.Label.Color = C.text;
grid on;
style_axes(ax1);
set(ax1, 'Layer', 'top');
title('Aliased Chirp', 'Color', C.text);
xlabel('Time (s)', 'Color', C.text);
ylabel('Frequency (Hz)', 'Color', C.text);

%% Part 2.1(c)
% The spectrogram bounces between 0 Hz and fs/2 = 2000 Hz due to two reasons:
% 1. Aliasing from discrete-time sampling repeats the spectrum every fs = 4000 Hz,
%    mapping higher frequencies back into the chirp via fi(t) - k*fs.
% 2. Folding from symmetry occurs because cos(psi(t)) has both +fi
%    and -fi components. When +fi crosses 2000 Hz going up, the shifted negative
%    copy k*fs - fi enters [0, 2000 Hz] going down, producing the zig-zag
%    bounce in the spectrogra every 1.6 s (ending at |11000 - 3*4000| = 1000 Hz at t = 4 s).

fi      = 2 * mu * tt + fzero;
f_fold  = fSamp / 2;
f_alias = abs(mod(fi + f_fold, fSamp) - f_fold);

f2_fig = figure(2);
set(f2_fig, 'Color', C.base, 'Position', [150, 150, 860, 520]);
ax2 = axes('Parent', f2_fig);
plot(tt, fi / 1000, '--', 'Color', C.peach, 'LineWidth', 1.4); hold on;
plot(tt, f_alias / 1000, '-', 'Color', C.teal, 'LineWidth', 1.6);
yline(f_fold / 1000, ':', 'Color', C.red, 'LineWidth', 1.2); hold off;
grid on; style_axes(ax2);
xlabel('Time (s)', 'Color', C.text);
ylabel('Frequency (kHz)', 'Color', C.text);
title('True vs. Aliased', 'Color', C.text);
leg = legend({'True f_i(t)', 'Aliased f_{alias}(t)', 'f_s/2 = 2 kHz'}, 'Location', 'northwest');
set(leg, 'TextColor', C.text, 'Color', C.mantle, 'EdgeColor', C.surface0);

%% plotspec.m
function him = plotspec(xx, fsamp, Lsect)
% PLOTSPEC  Compute and plot a short-time Fourier transform spectrogram.
% Author: Eric Ayers (Group 3: Eric, Devon, Hieu, Ryan)
%
% Usage:
%   him = plotspec(xx, fsamp, Lsect)
%
% Inputs:
%   xx    - input signal vector (real -> 0 to fs/2, complex -> -fs/2 to fs/2)
%   fsamp - sampling rate in Hz
%   Lsect - window length in samples (default: 256)
%
% Output:
%   him   - handle to the rendered image object

if nargin < 3 || isempty(Lsect)
    Lsect = 256;
end

xx = xx(:);
N = length(xx);
assert(Lsect >= 2 && Lsect <= N, 'Lsect must be between 2 and length(xx).'); % Catch easy error

% Time axis overlap
hop = max(1, floor(Lsect / 4));
n_frames = floor((N - Lsect) / hop) + 1;

% Zero-pad to smooth spectrogram (4x points plotted, no actual new data)
nfft = max(512, 2^nextpow2(Lsect));

% Hamming Window
n = (0:Lsect - 1)';
win = 0.54 - 0.46 * cos(2 * pi * n / (Lsect - 1));
win_sum = sum(win);

tt = zeros(1, n_frames);

if isreal(xx)
    n_bins = nfft / 2 + 1;
    ff = (0:n_bins - 1) * (fsamp / nfft);
    S = zeros(n_bins, n_frames);

    for m = 1:n_frames
        idx = (m - 1) * hop + 1;
        frame = xx(idx : idx + Lsect - 1) .* win;
        X = fft(frame, nfft);
        S(:, m) = abs(X(1:n_bins)) / win_sum;
        tt(m) = (idx - 1 + Lsect / 2) / fsamp;
    end
else
    ff = (-nfft / 2 : nfft / 2 - 1) * (fsamp / nfft);
    S = zeros(nfft, n_frames);

    for m = 1:n_frames
        idx = (m - 1) * hop + 1;
        frame = xx(idx : idx + Lsect - 1) .* win;
        X = fftshift(fft(frame, nfft));
        S(:, m) = abs(X) / win_sum;
        tt(m) = (idx - 1 + Lsect / 2) / fsamp;
    end
end

him = imagesc(tt, ff, S);
axis xy;
xlabel('Time (s)');
ylabel('Frequency (Hz)');
end
