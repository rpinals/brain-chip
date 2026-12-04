/*
 * Authors: RLP, CFLC
 */

// first file
path_1 = File.openDialog("Select a file (.tiff) for the first stack");
open(path_1);
name_1 = substring(path_1,lastIndexOf(path_1,"\\")+1);

// second file
path_2 = File.openDialog("Select a file (.tiff) for the second stack");
open(path_2);
name_2 = substring(path_2,lastIndexOf(path_2,"\\")+1);

// provide classifier
classifier = File.openDialog("Select the classifier");

// retrieving output directory
outputDir = substring(path_1,0,lastIndexOf(path_1,"\\"));

// wait for user interaction
waitForUser("Waiting for user input", "Please align samples if necessary and select the subset of z-stacks to be considered");

// first file, process image and segment
selectWindow(name_1);
run("Duplicate...", "duplicate");
run("Subtract Background...", "rolling=50 stack");
run("Enhance Contrast...", "saturated=0.35 use");
run("Trainable Weka Segmentation 3D");
wait(2000);
call("trainableSegmentation.Weka_Segmentation.loadClassifier", classifier);
wait(1000);
call("trainableSegmentation.Weka_Segmentation.getResult");

// geometric computation
run("Clear Results");
selectWindow("Classified image");
run("8-bit");
run("3D Manager");
Ext.Manager3D_AddImage();
wait(1000)
Ext.Manager3D_SelectAll();
wait(1000)
Ext.Manager3D_Measure();
wait(1000)
Ext.Manager3D_CloseResult("M");

// estimate intensity
run("3D Intensity Measure", "objects=Classified signal=" + substring(name_1,0,lastIndexOf(name_1,".")));
updateResults();
saveAs("Results", outputDir + "\\intensities_" + name_1 + ".csv");

waitForUser("Waiting for user input", "Please align samples if necessary and select the subset of z-stacks to be considered");

// clean up after image 1
run("Clear Results");
selectWindow("Trainable Weka Segmentation v4.0.0");
close();
selectWindow(substring(name_1,0,lastIndexOf(name_1,".")) + "-1.tif");
close();
selectWindow("Classified image");
close();

// image 2, essentially repeat
selectWindow(name_2);
run("Duplicate...", "duplicate");
run("Subtract Background...", "rolling=50 stack");
run("Enhance Contrast...", "saturated=0.35 use");
run("Trainable Weka Segmentation 3D");
wait(2000);
call("trainableSegmentation.Weka_Segmentation.loadClassifier", classifier);
wait(1000);
call("trainableSegmentation.Weka_Segmentation.getResult");

// intensity computation
run("Clear Results");
selectWindow("Classified image");
run("8-bit");
run("3D Manager");
Ext.Manager3D_AddImage();
wait(1000)
Ext.Manager3D_SelectAll();
wait(1000)
Ext.Manager3D_Measure();

// save result, should contain both image 1 and 2
wait(1000)
Ext.Manager3D_SaveResult("M",outputDir + "\\ObjectDims_" + name_2 + ".csv");
wait(1000)
Ext.Manager3D_CloseResult("M");
run("3D Intensity Measure", "objects=Classified signal=" + substring(name_2,0,lastIndexOf(name_2,".")));
updateResults();
saveAs("Results", outputDir + "\\intensities_" + name_2 + ".csv");

waitForUser("Waiting for user interaction","Please check classification before proceeding");

run("Clear Results");
selectWindow("Trainable Weka Segmentation v4.0.0");
close();
selectWindow(substring(name_2,0,lastIndexOf(name_2,".")) + "-1.tif");
close();
selectWindow("Classified image");
close();