# Vessel and Permeability Analysis

This repository contains protocols and Fiji macros for the morphological analysis of vascular networks and quantification of vessel permeability.

## Protocols and analysis scripts

### Vessel Analysis

- [**Vessel Analysis Protocol**](./vessel_analysis_protocol.md): Instructions for image preparation, pre-processing, classifier training and application, and vessel quantification.
- `vesselAnalysis_step1.ijm`: Fiji macro for standardizing image contrast prior to classification.
- `vesselAnalysis_step3.ijm`: Fiji macro for binary mask generation, despeckling, particle analysis, local thickness calculations, skeletonization, and skeleton analysis.

### Permeability Analysis

- [**Permeability Analysis Protocol**](./permeability_analysis_protocol.md): Instructions for image preparation, pre-processing, classifier training, and permeability quantification.
- `permeabilityAnalysis.ijm`: Fiji macro for 3D image segmentation and extraction of morphological and fluorescence intensity parameters for permeability calculations.

## Software requirements

- Fiji
- Trainable Weka Segmentation (2D and 3D)
- BoneJ
- 3D ImageJ Suite

See Figure S8 for representative images of the vessel analysis workflow.
