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
			prepImageFile(input, output, list[i]);
		}
		
	}

}

function prepImageFile(input, output, file) {
  	print(file);
  	open(input + File.separator + file);
  	run("8-bit");
	run("Enhance Contrast", "saturated=0.35");
	run("Apply LUT");
  	
  	fileName = substring(file,0,lengthOf(file)-4);
  	saveAs("Tiff" , output + File.separator + fileName + "_preSegmented_image.tif");
  	close("*");
}