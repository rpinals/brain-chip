# Permeability Analysis Protocol

This protocol describes the quantification of vessel permeability from 3D confocal z-stacks of fluorescent tracer images using Fiji, and custom analysis scripts. Adapted from Hajal et al., *Nature Protocols* (2022).

## 1. Preparation

1. Notes before beginning:
   - Run the analysis on a Windows system or update the macro code as needed based on operating system.
   - Fiji is recommended over ImageJ because many of the required plugins are pre-installed.
   - This analysis is tailored to 3D confocal z-stacks of fluorescent tracer images.
2. Install the 3D ImageJ Suite plugin if it is not already installed.
3. Verify spatial calibration by navigating to **Image > Properties**.
   - Confirm that pixel width, pixel height, and voxel depth are correctly specified in micrometers.
4. Train a classifier using **Trainable Weka Segmentation 3D**, following the instructions in Section 3.1 of the [Vessel Analysis Protocol](./vessel_analysis_protocol.md), but using representative 3D z-stacks rather than 2D maximum-intensity projections.

## 2. Image Pre-processing

1. Open Fiji.
2. Open the confocal z-stack (`.czi` file) for the first time point image.
   - Select **Split channels** in the Bio-Formats Import Options window to import the color channels into separate windows.
3. Repeat step 2 for the second time point image.
4. Keep the fluorescent tracer images open and close the vessel images.
5. Crop both images to the same region of interest (ROI).
   - Draw a rectangular ROI, check that the selection areas match, then crop both images using **Image > Crop**.
6. Trim and align the slices to account for potential microscope drift and remove slices without signal to reduce macro runtime.
   - Scroll through the z-stack to find a slice with clear landmarks or distinguishing features and record the slice number (top left of the image). The bottom of the vessels may be easiest to identify.
   - Match this slice with the corresponding slice in the second image and record slice number.
   - Identify any top or bottom slices in the z-stacks with no signal.
   - Navigate to **Image > Stacks > Tools > Slice Keeper** and trim the top and bottom slices to align the z-stacks based on the matched slices and exclude the slices identified above. Change the default **Interval** from 2 to 1.
   - Check that the resulting z-stacks are aligned and contain the same number of slices.
   - Save each file as `<original filename>_tracer_crop.tiff`.
7. Close all open image windows.

## 3. Permeability Analysis

1. Open `permeabilityAnalysis.ijm` in Fiji.
2. Select **Run**. When prompted, select the following three files in order:
   - Pre-processed image from the first time point.
   - Pre-processed image from the second time point.
   - Trained classifier (`.model` file).
3. Check the classifier using **3D Viewer**.
4. Extract the matrix volume, vessel surface area, and mean fluorescence intensities in the vascular and extravascular (matrix) regions from the macro output.
5. Calculate the time elapsed between image acquisitions (in seconds), the change in mean matrix fluorescence intensity between the two time points, and the initial difference in mean fluorescence intensity between the vessels and matrix.
6. Calculate the permeability coefficient using the equation provided in the SI. A spreadsheet template for this calculation is provided in the SI of Hajal et al., *Nature Protocols* (2022).
