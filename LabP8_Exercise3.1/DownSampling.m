%% Lab: Sampling, Aliasing and Reconstruction
%  Section 3.1 Down-Sampling (lighthouse picture, down-sampled by 2)

ww = load ('lighthouse.mat');       % loads variable ww
yy = ww.xx;                         % extract xx into yy
yp = yy(1:2:end, 1:2:end);          % downsample yy into yp
figure;                             % plotting from here on
subplot(1,2,1);
imagesc(yy);  colormap(gray);  axis image;  title('Original');
subplot(1,2,2);
imagesc(yp);  colormap(gray);  axis image;  title('Down-sampled by 2');


%% 3.1(a) Describe how the aliasing appears visually. Compare the original
%  to the downsampled image. Which parts of the image show the aliasing
%  effects most dramatically?
%
% ANSWER:
% The down-sampled image keeps sharp edges, but it
% contains patterns that are not in the original, so this is aliasing.
%
% The picket fence shows the most dramatic aliasing. In the original the
% pickets are clean and evenly spaced, and they get closer together toward
% the right. In the down-sampled image the pickets have uneven widths and
% spacing, with alternating thick/thin and light/dark bands,
% especially toward the middle and right where the pickets are
% closest together.
%
% The smooth regions (sky, the gray wall, the ground) look essentially
% unchanged, because they have little high-frequency content to alias.


%% 3.1(b) Explain why the aliasing happens in the lighthouse image using a
%  "frequency domain" explanation. Estimate the frequency of the features
%  that are being aliased, in cycles per pixel. (The fence is a "spatial
%  chirp" whose spatial frequency increases from left to right.) Can you
%  relate your frequency estimate to the Sampling Theorem?
%
% ANSWER:
% The original image is sampled at 1 sample/pixel, so it can represent
% spatial frequencies up to 0.5 cycles/pixel (its Nyquist limit).
% Down-sampling by 2 lowers the sampling rate to 0.5 samples/pixel (one
% sample per 2 original pixels), so the highest frequency that can be
% represented correctly drops to 0.25 cycles/pixel, measured in
% original-pixel units.
%
% The fence is a spatial chirp: its picket frequency increases from left to
% right. Measured in the original image, the pickets at the far left are
% about 4 pixels apart, a frequency of f = 0.25 cycles/pixel, right
% at the new limit. Moving right the pickets get closer together and the
% frequency rises above 0.25 cycles/pixel, so the aliasing
% builds up from left to right.
%
% Sampling Theorem: a signal can be reconstructed without error only if it
% is sampled at more than twice its highest frequency. After down-sampling
% by 2 the fence content above 0.25 cycles/pixel violates this condition,
% so it is not lost but folds back as a false, lower frequency. For a true
% frequency f between 0.25 and 0.5 cycles/pixel, the alias appears at
% 0.5 - f cycles/pixel (original-pixel units).
%
% In the down-sampled image's own pixel units the same 4-pixel spacing is
% 2 down-sampled pixels, or 0.5 cycles/pixel, the Nyquist limit of the
% down-sampled grid. The original image shows no aliasing because its
% content stays below its own limit of 0.5 cycles/pixel.

