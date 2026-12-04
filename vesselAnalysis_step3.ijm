/*
 * Authors: RLP, CFLC
 */

#@ File (label = "Input directory", style = "directory") input
#@ File (label = "Output directory", style = "directory") output
#@ String (label = "File suffix", value = ".tif") suffix

processFolder(input);

// process files with the specified suffix
function processFolder(input) {
	list = getFileList(input);
	list = Array.sort(list);

	for (i = 0; i < list.length; i++) {
		if(endsWith(list[i], suffix)){
			processImages(input, output, list[i]);
		}
	}
}

function processImages(input, output, file) {
	saveDir = output + File.separator + file;
	File.makeDirectory(saveDir);
	open(input + File.separator + file);
	saveAs("Tiff", output + File.separator + file + File.separator + "classified_image.tif");
	run("8-bit");
	setAutoThreshold("Default no-reset");
	run("Convert to Mask");
	run("Despeckle");
	run("Despeckle");
	saveAs("Tiff" , output + File.separator + file + File.separator + "segmented_image.tif");
	
	// measure area
	run("Measure");
	saveAs("Results", output + File.separator + file + File.separator + "area_measurements.csv");
	close("Results");
	
	//boneJ particle analyser
	run("Particle Analyser", "surface_area enclosed_volume moments euler thickness ellipsoids min=0.000 max=Infinity surface_resampling=2 show_particle surface=Gradient split=0.000 volume_resampling=2");
	saveAs("Results", output + File.separator + file + File.separator + "particle_measurements.csv");
	selectImage("segmented_image_parts");
	saveAs("Tiff", output + File.separator + file + File.separator + "particle_parts.tif");
	close("Results");
	
	//get local thickness histogram
	selectImage("segmented_image.tif");
	run("Local Thickness (complete process)", "threshold=128");
	
	//calculate histogram and make a results table
	nBins = 256;
	getHistogram(value, count, 256);
	for (i=0; i<nBins; i++){
	  setResult("Value", i, value[i]);
	  setResult("Count", i, count[i]);
	}
	updateResults();
	saveAs("Results", output + File.separator + file + File.separator +  "Histogram of segmented_image_LocThk.csv");
	close();
	
	//skeletonize
	selectImage("segmented_image.tif");
	run("Skeletonize (2D/3D)");
	saveAs("Tiff", output+ File.separator + file +File.separator  + "skeletonize.tif");
	
	//analyze and save skeleton
	run("Analyze Skeleton (2D/3D)", "prune=none calculate show display");
	
	selectWindow("Branch information");
	saveAs("Results", output + File.separator + file + File.separator + "branch_information.csv");
	close("branch_information.csv");
	selectWindow("Results");
	saveAs("Results", output + File.separator + file + File.separator + "network_information.csv");
	close("Results");
	
	close("*");
	
}