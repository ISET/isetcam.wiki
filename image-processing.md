The image processing pipeline is critical for transforming sensor voltages into display images. The pipeline accounts for the sensor properties and the display properties, linking these two critical hardware devices.

The ISETCam image Processing  structure (ip) is organized like the other important ISETCam structures.  But in some ways it is profoundly different. Whereas the other main structures are connected to physics, optics, or hardware, the ip is connected only to software. For many ISETCam users the image processing steps in the cameras they use are entirely within their control. 

The ip methods in ISETCam are mainly useful as a way to organize and carefully label the critical image processing steps. The ip routines also support many of the image quality metrics people use to measure the spatial and color quality of images.

The key ip routines are the same as for the other structures, ipCreate, ipCompute, ipSet/Get, ipWindow, and ipPlot.  We summarize the key concepts of the ip pipeline and the structure here.  For a deeper dive, go to the [Image Processing Methods](Image-Processing-Methods) page. There are many examples of using the ip methds on the page [tutorials and scripts for image processing](Image-processing-tutorials-and-scripts).

## IP data

## IP algorithm overview

## Displays and image quality metrics



