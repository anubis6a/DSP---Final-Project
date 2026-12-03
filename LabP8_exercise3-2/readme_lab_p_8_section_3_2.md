# Lab P-8 — Section 3.2: Reconstruction of Images

## Overview
This MATLAB script implements **Section 3.2 (Reconstruction of Images)** from the DSP First A/D & D/A Lab (Lab P-8). It demonstrates how down-sampled 1-D discrete signals and 2-D grayscale images are reconstructed back toward their original dimensions using two fundamental interpolation methods:

1. **Zero-Order Hold (ZOH)** — Piecewise-constant sample repetition via ceiling index mapping.
2. **Linear Interpolation** — Piecewise-linear ramp estimation via MATLAB's `interp1`.

The script also evaluates how reconstruction quality depends on **local spatial frequency** (low-frequency background vs. high-frequency edges and fence posts) and demonstrates why **spatial aliasing** introduced during down-sampling cannot be removed by post-processing interpolation.

---

## Requirements & Files
- **MATLAB** (Base installation; no extra toolboxes required)
- `lighthouse.mat` — Input dataset containing the $326 \times 426$ grayscale image matrix `xx` (must be located in the same working directory or on the MATLAB path)
- `Image_Reconstuction.m` — Main script executing parts **3.2(a)** through **3.2(g)**

---

## How to Run
1. Place both `Image_Reconstuction.m` and `lighthouse.mat` in your active MATLAB folder.
2. Open `Image_Reconstuction.m` in MATLAB and click **Run** (or type `Q3_2` in the Command Window).
3. The script clears the workspace, closes existing figures, and generates **8 figure windows** corresponding to setup and parts **(a)** through **(g)**.

---

## Code Breakdown by Section

### Setup: Image Loading & Down-Sampling
- Loads `lighthouse.mat` into a struct `ww` and extracts the $326 \times 426$ grayscale image matrix `xx = ww.xx`.
- Down-samples `xx` by a factor of $3$ along both rows and columns (`xx3 = xx(1:3:end, 1:3:end)`), yielding a $109 \times 142$ image.
- **Figure 1:** Side-by-side display of the original image (`xx`) and the down-sampled image (`xx3`).

### Part 3.2(a): 1-D Zero-Order Hold
- Creates a 7-sample discrete signal `xr1 = (-2).^(0:6)`.
- Builds a ceiling-rounded index vector `nn = ceil((0.999:1:4*L)/4)` (`[1 1 1 1 2 2 2 2 ... 7 7 7 7]`) to repeat each sample $4$ times (**interpolation factor = 4**), expanding the signal to $28$ samples (`xr1hold`).
- **Figure 2:** Two-panel stem plot comparing `xr1` and the staircase-interpolated `xr1hold`.

### Part 3.2(b): 2-D Zero-Order Hold Along Rows (Horizontal Stretch)
- Repeats each column of `xx3` $3$ times using `nn_cols = ceil((0.999:1:3*N3)/3)` to form `xholdrows` ($109 \times 426$).
- **Figure 3:** Displays `xholdrows`, showing horizontal stretching while vertical resolution remains compressed.

### Part 3.2(c): 2-D Zero-Order Hold Along Columns (Full 2-D ZOH)
- Repeats each row of `xholdrows` $3$ times using `nn_rows = ceil((0.999:1:3*M3)/3)` to form `xhold` ($327 \times 426$).
- **Figure 4:** Displays `xhold`, where each sample in `xx3` becomes a uniform $3 \times 3$ pixel block.

### Part 3.2(d): 1-D Linear Interpolation
- Evaluates `xr1 = (-2).^n1` (`n1 = 0:6`) over a fine query grid `tti = 0:0.1:6` using `interp1`.
- Because each unit step ($\Delta n = 1$) is subdivided into $0.1$ increments, the **interpolation factor is 10** ($7 \to 61$ samples).
- **Figure 5:** Stem plot of `xr1linear` showing straight-line ramps connecting original sample vertices.

### Part 3.2(e): 2-D Linear Interpolation
- Performs separable two-pass 1-D linear interpolation on `double(xx3)` with step size `1/3`:
  1. **Column pass:** Interpolates down the columns (`temp`).
  2. **Row pass:** Applies non-conjugate transpose (`.'`), interpolates across columns, and transposes back to produce `xxlinear` ($325 \times 424$).
- **Figure 6:** Displays the linearly reconstructed lighthouse image (`xxlinear`).

### Part 3.2(f): Full-Image Comparison & Aliasing Evaluation
- **Figure 7:** Three-panel comparison of `Original (xx)`, `Zero-Order Hold (xhold)`, and `Linear Interp (xxlinear)`.
- **Key Observation:** `xxlinear` restores scene geometry with smooth tonal transitions (acting as a mild low-pass filter), whereas `xhold` introduces visible $3 \times 3$ blocking. Neither method removes the Moiré/aliasing distortion introduced when `xx` was down-sampled without an anti-aliasing pre-filter.

### Part 3.2(g): Zoomed Patch & Spatial Frequency Analysis
- Crops rows `180:260` and columns `180:300` focusing on the picket fence, diagonal brace, and building edges.
- **Figure 8:** Three-panel zoomed comparison (`Patch: Original`, `Patch: ZOH`, `Patch: Linear`).
- **Frequency-Dependent Behavior:**
  - **Low-frequency regions (sky/smooth background):** Both methods preserve overall shading; `xxlinear` yields smooth gradients while `xhold` shows subtle step bands.
  - **High-frequency edges (roofline, tower outline, diagonal brace):** `xhold` creates jagged "staircase" artifacts along angled boundaries, whereas `xxlinear` smooths the stair-stepping at the cost of slight edge blur.
  - **Very high-frequency / aliased regions (picket fence):** Widely spaced posts on the left appear blocky in `xhold` and softly striped in `xxlinear`. Tightly spaced posts on the right exceed the down-sampled Nyquist limit—`xhold` breaks the aliased pattern into coarse squares while `xxlinear` blends it into a wavy gray smudge.

---

## Summary of Key Variables

| Variable | Dimensions | Description |
| :--- | :--- | :--- |
| `xx` | $326 \times 426$ | Original grayscale `lighthouse` image matrix |
| `xx3` | $109 \times 142$ | Down-sampled image (kept every 3rd row and column) |
| `xr1` | $1 \times 7$ | 1-D test signal $(-2)^n$ for $n = 0, \dots, 6$ |
| `xr1hold` | $1 \times 28$ | 1-D ZOH signal up-sampled by factor $4$ |
| `xholdrows` | $109 \times 426$ | Intermediate ZOH image stretched horizontally by $3\times$ |
| `xhold` | $327 \times 426$ | Full 2-D ZOH reconstructed image ($3 \times 3$ pixel blocks) |
| `xr1linear` | $1 \times 61$ | 1-D linearly interpolated signal up-sampled by factor $10$ |
| `xxlinear` | $325 \times 424$ | Full 2-D linearly interpolated image |