# ECE 6530 Final Project: Chirp Aliasing and Image Reconstruction

Author: Eric Ayers  
Group 3: Ryan Zarekarizi (Down-Sampling), Eric Ayers (Chirps and Aliasing), Devon Higgs (Triangle Waves), Hieu Nguyen (Image Reconstruction)

## Problem Statement

Our project looks at sampling, aliasing, and signal reconstruction across both 2D images and 1D signals. When an image is down-sampled without a lowpass filter, fine textures like the picket fence in the lighthouse image exceed the spatial Nyquist limit and alias into wide, false stripes known as moire fringes. Once those high frequencies fold down during sampling, reconstruction methods like zero-order hold or linear interpolation cannot undo the error because the interpolator simply connects the already corrupted samples.

My portion of the project (Lab S-8, Exercise 2.1) isolates that same aliasing and folding behavior in 1D time-frequency space. By generating a linear-FM chirp that sweeps far past the Nyquist frequency and analyzing it with a short-time Fourier transform (STFT) spectrogram, we can watch frequency folding happen directly and see why reconstruction  builds the wrong signal.

## Theory

A linear-FM chirp is a cosine whose instantaneous frequency increases linearly with time. Its phase and instantaneous frequency are defined as:

$$\psi(t) = 2\pi\mu t^2 + 2\pi f_0 t + \varphi$$

$$f_i(t) = \frac{1}{2\pi}\frac{d\psi(t)}{dt} = 2\mu t + f_0$$

For a chirp starting at $f_1 = 1000\text{ Hz}$ at $t = 0\text{ s}$ and ending at $f_2 = 11000\text{ Hz}$ at $t = 4\text{ s}$, the initial frequency is $f_0 = 1000\text{ Hz}$ and the frequency slope is:

$$2\mu = \frac{11000 - 1000}{4 - 0} = 2500\text{ Hz/s} \implies \mu = 1250\text{ Hz/s}^2$$

This gives the phase function $\psi(t) = 2500\pi t^2 + 2000\pi t + \varphi$, which we sample at $f_s = 4000\text{ Hz}$. According to the Sampling Theorem, the highest  frequency this sampler can represent is the folding frequency $f_s/2 = 2000\text{ Hz}$. The chirp crosses $2000\text{ Hz}$ at $t = 0.4\text{ s}$.

After $0.4\text{ s}$, two effects force the observed frequency to bounce between $0\text{ Hz}$ and $2000\text{ Hz}$ instead of climbing to $11000\text{ Hz}$. First, discrete-time sampling repeats the spectrum every integer multiple of $f_s = 4000\text{ Hz}$, shifting higher frequencies back toward baseband via $f_i(t) - k f_s$. Second, because the chirp is a real cosine, its spectrum has symmetric $+f_i(t)$ and $-f_i(t)$ components. As the positive frequency exits above $2000\text{ Hz}$, the shifted negative copy $k f_s - f_i(t)$ enters the $[0, 2000\text{ Hz}]$ band heading downward. This produces a periodic zig-zag every $4000 / 2500 = 1.6\text{ s}$ and puts the end at $|11000 - 3(4000)| = 1000\text{ Hz}$ at $t = 4\text{ s}$.

Just as a D/A converter reconstructing these samples outputs a bouncing triangle wave instead of an upward sweep, a 2D image reconstructor working on an aliased image outputs false low-frequency patterns because the high-frequency data is mathematically indistinguishable from low frequency content after sampling.

## Implementation

Everything is contained in `LabS8_Exercise2_1.m` using core MATLAB only, with no Signal Processing Toolbox functions. However let me explain my implementation:

To generate the spectrogram, I wrote a `plotspec(xx, fsamp, Lsect)` function at the bottom of the script. It splits the signal into short frames using $L_{\text{SECT}} = 128$ samples ($T_{\text{SECT}} = 32\text{ ms}$) with 75% overlap (`hop = floor(Lsect / 4)`). A short section length is important here because the chirp sweeps at $2500\text{ Hz/s}$, moving $80\text{ Hz}$ per window. A longer window would smear the turnaround corners at $0\text{ Hz}$ and $2000\text{ Hz}$, while $128$ samples keeps the time tracking crisp with a $31.25\text{ Hz}$ window resolution. Each frame is multiplied by a manual Hamming window (`0.54 - 0.46*cos(...)`) to reduce spectral leakage, zero-padded to a 512-point FFT to smooth the plotted frequency grid, normalized by the window sum, and displayed with `imagesc`.

## Results

Running the script prints the derived parameters to the Command Window:

```text
mu = 1250.0 Hz/s^2, f0 = 1000.0 Hz
L_SECT = 128 samples, T_SECT = 0.0320 s
```

### STFT Spectrogram

![Aliased Chirp Spectrogram](LabS8_Exercise2_1_01.png)

The spectrogram starts at $1000\text{ Hz}$, hits the $2000\text{ Hz}$ Nyquist boundary at $t = 0.4\text{ s}$, and folds downward to $0\text{ Hz}$ at $t = 1.2\text{ s}$. It repeats this cycle every $1.6\text{ s}$ with peaks at $0.4$, $2.0$, and $3.6\text{ s}$, valleys at $1.2$ and $2.8\text{ s}$, and ends at $1000\text{ Hz}$ at $t = 4\text{ s}$. The tips at $0\text{ Hz}$ and $2000\text{ Hz}$ appear brighter because the positive and folded negative components overlap inside the same $32\text{ ms}$ window and add together.

### Theoretical Trajectory vs. Aliased Path

![True vs. Aliased Instantaneous Frequency](LabS8_Exercise2_1_02.png)

This plot compares the true unaliased frequency $f_i(t) = 2500t + 1000$ against the folded frequency $|f_i(t) - k f_s|$ below the $2\text{ kHz}$ Nyquist line. The folded teal curve matches the measured spectrogram ridge across all $4\text{ seconds}$, confirming that the frequency bounces are a direct result of undersampling rather than a bug in the chirp synthesis.

## How to Run

### Requirements

* MATLAB (tested on MATLAB R2026b on Linux and MATLAB Online)
* No additional toolboxes required

### Execution

1. Download or clone this directory and set it as your current folder in MATLAB.
2. Run the script directly to compute the signal and open both figures:
   ```matlab
   LabS8_Exercise2_1
   ```
3. To generate the published HTML report with inline code and figures:
   ```matlab
   opts = struct('format', 'html', 'useNewFigure', false);
   publish('LabS8_Exercise2_1.m', opts);
   ```

Setting `useNewFigure` to `false` lets MATLAB capture the numbered figure windows cleanly during HTML publishing.
