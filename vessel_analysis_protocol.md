# Vessel Analysis Protocol

This protocol describes the segmentation and quantitative analysis of vessels in single-channel, 2D maximum-intensity projection images using Fiji, Trainable Weka Segmentation, and custom analysis scripts.

## 1. Preparation

1. Notes before beginning:
   - Run the analysis on a Windows system or update the macro code as needed based on operating system.
   - Fiji is recommended over ImageJ because many of the required plugins are pre-installed.
   - This analysis is tailored to 2D maximum-intensity projections of a single image channel (vessels).
2. Open an image from the dataset.
3. Verify spatial calibration by navigating to **Analyze > Set Scale**.
   - Confirm the conversion from pixels to micrometers for each image or set of identically calibrated images.
4. Check measurement settings by navigating to **Analyze > Set Measurements**.
   - Ensure that **Area** and **Area Fraction** are selected.
5. Check threshold settings by navigating to **Image > Adjust > Threshold**.
   - Ensure that **Dark background** is selected.
6. Crop images to the same region-of-interest (ROI) size, if necessary.
   - Draw a rectangular ROI using the rectangle selection tool.
   - Select **Image > Crop**.
7. Install the BoneJ plugin if it is not already installed.

## 2. Data Pre-processing

1. Assemble the cropped image files for a batch in one folder named `batchYYMMDD`, where `YYMMDD` denotes the batch date.
2. Create a folder named `vesselImages`.
3. Within this folder, create three subfolders:

   ```text
   batchYYMMDD/
   vesselImages/
   ├── batchYYMMDD_Contrasted/
   ├── batchYYMMDD_Classified/
   └── batchYYMMDD_Processed/
   ```

4. In Fiji, open and run the `vesselAnalysis_step1.ijm` macro file.
   - This step standardizes image contrast and saves the contrasted images to the output folder.
   - Select `batchYYMMDD` as the input folder and `vesselImages/batchYYMMDD_Contrasted` as the output folder.
   - Verify that the output images have the expected dimensions and spatial calibration.

## 3. Classification

### 3.1. Training a classifier

Train a classifier on representative images from your dataset, accounting for imaging conditions and vessel features.

1. Open a representative contrast-processed image and launch Trainable Weka Segmentation by navigating to **Plugins > Segmentation > Trainable Weka Segmentation**.
2. Identify representative regions containing vessels and regions without vessels.
   - Select regions using the freehand selection (lasso) tool and add them to **Class 1** (vessels) or **Class 2** (background), respectively.
   - To remove an incorrectly annotated region, double-click its trace in the corresponding class list.
3. Select **Save data** to export the training data as an `.arff` file.
   - These files contain the extracted pixel-feature vectors, not the annotated ROIs.
4. Repeat the annotation process for several representative images from the dataset, using identical class definitions, feature settings, and pre-processing.
5. Combine the `.arff` training datasets into a single compatible `.arff` file, preserving the feature definitions, attribute order, and class labels. Load the combined file using **Load data**.
6. Select **Train classifier** and then **Save classifier**. Use a versioned file name for the saved classifier (`.model`).
   - Note: training may require substantial memory.
7. Evaluate the classifier on representative images not used for training before applying it to the full dataset.

### 3.2. Applying a trained classifier

1. Open a representative contrast-processed image and launch Trainable Weka Segmentation (**Plugins > Segmentation > Trainable Weka Segmentation**).
   - The image used to initialize the plugin does not determine which images will be analyzed during batch classification.
2. Select **Load classifier** and choose the classifier trained in Section 3.1.
   - The trained classifier may be large and require substantial memory to load.
   - If loading remains unsuccessful, the classifier can be applied directly after training within the same session.
3. Select **Apply classifier** and select all images in `vesselImages/batchYYMMDD_Contrasted`.
   - When prompted to save results directly to disk, select **Yes** and choose `vesselImages/batchYYMMDD_Classified` as the output folder.
   - When prompted to generate a probability map, select **No** to generate class-label images.
   - The program will classify the contrast-processed images and save the results.
4. Check the output classified images by comparing them with their corresponding input images.
   - Verify that vessels and background are correctly identified.
   - Confirm that the class-label encoding is compatible with the binary conversion in the next macro and that spatial calibration is retained or correctly restored.
   - Use a consistent classifier across comparable experimental groups.

## 4. Image Post-Processing and Quantification

1. In Fiji, open and run the `vesselAnalysis_step3.ijm` macro file.
   - Select `vesselImages/batchYYMMDD_Classified` as the input folder and `vesselImages/batchYYMMDD_Processed` as the output folder.
   - This macro converts the classified images into binary masks, applies despeckling, and performs particle analysis, local thickness calculations, skeletonization, and skeleton analysis.
   - The macro may take some time to run and will open images in Fiji during processing.
2. Inspect representative binary masks and skeletonized images to confirm that the vessel foreground is correctly assigned and that post-processing does not introduce artifacts.
3. Verify that the expected CSV output files are generated and that measurements use the appropriate spatial units.

## 5. Example Images

See Figure S8 for representative images of the vessel analysis workflow.
