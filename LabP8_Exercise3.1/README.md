# Image Down-Sampling and Aliasing (Lighthouse)

A MATLAB script for the lab section on sampling, aliasing and reconstruction. It loads the `lighthouse` image, down-samples it by a factor of 2, and shows the original and down-sampled images side by side so the aliasing can be observed and explained.

## Requirements

* MATLAB
* `lighthouse.mat` in the same folder as `DownSampling.m` (or on the MATLAB path)

## Usage

1. Put `DownSampling.m` and `lighthouse.mat` in the same folder.
2. In MATLAB, `cd` to that folder.
3. Run the script:

```matlab
   DownSampling
   ```

To produce a published report, use **Publish as HTML** in the MATLAB Editor. The `%%` section headers in `DownSampling.m` become the report headings.

## What the script does

1. Loads `lighthouse.mat`. The file stores the image in a variable named `xx`, so the script reads it as `ww.xx` and assigns it to `yy`.
2. Down-samples by 2 by keeping every other row and column:

```matlab
   yp = yy(1:2:end, 1:2:end);
   ```

3. Prints the original and down-sampled image sizes with `size()`.
4. Displays both images in one figure (original on the left, down-sampled on the right).
5. Plots a single row of the original image across the picket fence, so the picket period can be read from the peak spacing.

## Output

* Console: the size of the original and down-sampled images.
* Figure 1: the original and down-sampled images side by side.
* Figure 2: intensity along one row of the original image. Change the `row` variable at the end of `DownSampling.m` so the row crosses the fence.

## Results summary

* **Size:** each dimension is roughly halved, and the aspect ratio is preserved.
* **Visual aliasing:** the picket fence shows the strongest aliasing, with uneven widths and spacing and moire-like bands that are not in the original. Fine siding and stone texture show milder effects, and diagonal edges look jagged. Smooth regions (sky, walls, ground) are essentially unchanged.
* **Not blur:** edges stay sharp because pixels are discarded without any smoothing.

## Frequency explanation

|Image|Sampling rate|Highest representable frequency|
|-|-|-|
|Original|1 sample/pixel|0.5 cycles/pixel|
|Down-sampled by 2|0.5 samples/pixel|0.25 cycles/pixel (original-pixel units)|

The fence is a spatial chirp: its picket frequency rises from left to right. Content above 0.25 cycles/pixel violates the Sampling Theorem after down-sampling, so it folds back as a false, lower frequency. For a true frequency `f` between 0.25 and 0.5 cycles/pixel, the alias appears at `0.5 - f`.

## Files

|File|Description|
|-|-|
|`DownSampling.m`|Main script with the code and the written answers for 3.1(a) and 3.1(b)|
|`lighthouse.mat`|Image data (provided with the lab)|
|`README.md`|This file|

## 

