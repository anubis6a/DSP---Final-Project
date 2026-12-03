# Lab P-8 — Section 3.2: Reconstruction of Images

## What This Project Does

When you shrink a digital image by throwing away pixels, you need a way to fill those missing gaps back in when blowing the image back up to its original size. This MATLAB script (`Image_Reconstruction.m`) walks through **Section 3.2** of the DSP First A/D & D/A Lab (Lab P-8) to test two common ways of filling in missing samples:

1. **Zero-Order Hold (ZOH):** Simply copy-pastes each existing pixel value into a block. It is fast and easy, but leaves noticeable square blocks and jagged "staircase" edges.
2. **Linear Interpolation:** Draws straight lines connecting neighboring pixel values. It looks much smoother than blocky repetition, though averaging neighbors creates a slight blurring effect.

By running this code on both a simple 1-D number sequence and the classic `lighthouse` image, you can visually see how each method handles smooth backgrounds, sharp edges, and fine details—and why zooming back in cannot fix aliasing that already happened when the image was shrunk.

---

## What You Need

* **MATLAB** (standard installation; no special toolboxes needed)
* `lighthouse.mat` — The data file containing the original $326 \times 426$ grayscale lighthouse image (`xx`)
* `Image_Reconstruction.m` — The main MATLAB script

---

## How to Run It

1. Put both `Image_Reconstruction.m` and `lighthouse.mat` in the same folder in MATLAB.
2. Open `Image_Reconstruction.m` and click **Run** (or type `Image_Reconstruction` in the Command Window).
3. MATLAB will clear old variables, close any open plots, and pop up **8 figures** showing each step from start to finish.

---

## Step-by-Step Walkthrough

### Setup: Shrinking the Image
* Loads `lighthouse.mat` and extracts the original $326 \times 426$ image (`xx`).
* Shrinks the image by keeping only every 3rd row and every 3rd column (`xx3`), cutting the size down to $109 \times 142$.
* **Figure 1:** Shows the sharp original photo next to the smaller, down-sampled version.

### Part 3.2(a): 1-D Zero-Order Hold (Copy-Pasting in 1-D)
* Starts with a 7-sample sequence `xr1 = (-2).^(0:6)`.
* Uses a simple indexing trick (`nn`) to repeat every number 4 times in a row (`[1 1 1 1 2 2 2 2 ... 7 7 7 7]`). This stretches the signal by an **interpolation factor of 4** (from 7 samples to 28 samples) into a flat staircase shape.
* **Figure 2:** Plots the original 7 points above the 28-point staircase signal.

### Part 3.2(b): Stretching the Image Sideways
* Repeats every column of the shrunk image `xx3` 3 times (`xholdrows`, size $109 \times 426$).
* **Figure 3:** Shows the lighthouse stretched horizontally—the width is back to normal, but the height is still squashed.

### Part 3.2(c): Stretching the Image Vertically (Full 2-D ZOH)
* Repeats every row of `xholdrows` 3 times (`xhold`, size $327 \times 426$).
* **Figure 4:** Restores the proper image shape, where every pixel from the shrunk image is now a $3 \times 3$ square block.

### Part 3.2(d): 1-D Linear Interpolation (Connecting the Dots)
* Evaluates the same 7-point sequence from `0` to `6`, but asks `interp1` to fill in values every `0.1` step (`tti = 0:0.1:6`).
* Taking 10 steps per unit gives an **interpolation factor of 10** (expanding 7 samples to 61 samples) with straight ramps connecting each point.
* **Figure 5:** Plots the smoothly connected 1-D ramp signal.

### Part 3.2(e): 2-D Linear Interpolation
* Smoothly resizes the shrunk image `xx3` by running 1-D linear interpolation in two passes with a step size of `1/3`:
  1. First, it interpolates straight down each column.
  2. Next, it flips the image on its side (transpose `.'`), interpolates across the rows, and flips it back to create `xxlinear` ($325 \times 424$).
* **Figure 6:** Displays the smooth, linearly interpolated lighthouse image.

### Part 3.2(f): Full-Image Comparison & Why Aliasing Stays
* **Figure 7:** Places the **Original**, **Zero-Order Hold**, and **Linear Interpolation** images side by side.
* **What to notice:** `xxlinear` restores the scene's shape and shading cleanly without blocky squares, though it looks slightly softer/blurrier than the original. Crucially, **neither method fixes aliasing**—once fine details were skipped during down-sampling and folded into false wavy patterns, interpolation cannot bring that lost information back.

### Part 3.2(g): Zooming In on the Fence & Edges
* Zooms into rows `180:260` and columns `180:300` to look closely at the picket fence, diagonal brace, and building edges.
* **Figure 8:** Side-by-side zoomed comparison of all three versions.
* **How image detail affects quality:**
  * **Smooth background / sky (Low Frequency):** Brightness changes slowly, so both methods look pretty good—linear interpolation gives smoother shading, while zero-order hold shows faint blocky steps.
  * **Sharp edges like the roofline & diagonal brace (High Frequency):** Brightness jumps abruptly. Zero-order hold turns angled lines into jagged stair-steps, while linear interpolation smooths those steps out at the cost of slight blur.
  * **Picket fence posts (Very High Frequency):** On the left where posts are wider apart, zero-order hold looks blocky and linear interpolation looks like soft stripes. On the right where posts are packed tightly together, down-sampling caused aliasing—so zero-order hold shows chunky squares and linear interpolation blends the pattern into a wavy gray smudge.

---

## Quick Variable Reference

| Variable | Size | What It Is |
| :--- | :--- | :--- |
| `xx` | $326 \times 426$ | Original grayscale `lighthouse` image |
| `xx3` | $109 \times 142$ | Shrunk image (every 3rd row and column kept) |
| `xr1` | $1 \times 7$ | 1-D test signal $(-2)^n$ for $n = 0, \dots, 6$ |
| `xr1hold` | $1 \times 28$ | 1-D zero-order hold output (stretched by $4\times$) |
| `xholdrows` | $109 \times 426$ | Intermediate image stretched sideways by $3\times$ |
| `xhold` | $327 \times 426$ | Full 2-D zero-order hold image ($3 \times 3$ blocks) |
| `xr1linear` | $1 \times 61$ | 1-D linear interpolation output (stretched by $10\times$) |
| `xxlinear` | $325 \times 424$ | Full 2-D linearly interpolated image |