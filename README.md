# Vessel Analysis

This repository contains a protocol and Fiji macros for the analysis of vascular networks.

## Protocol and analysis scripts

- [**Vessel Analysis Protocol**](./vessel_analysis_protocol.md): Instructions for image preparation, pre-processing, classifier training and application, and vessel quantification.
- `vesselAnalysis_step1.ijm`: Fiji macro for standardizing image contrast prior to classification.
- `vesselAnalysis_step3.ijm`: Fiji macro for binary mask generation, despeckling, particle analysis, local thickness calculations, skeletonization, and skeleton analysis.

## Software requirements

- Fiji
- Trainable Weka Segmentation
- BoneJ

See Figure S8 for representative images of the vessel analysis workflow.
