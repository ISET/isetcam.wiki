[Scripts for image processing](Image-processing-tutorials-and-scripts)

***
## Overview

The image processing pipeline is critical for transforming the sensor voltage into display images.  The pipeline must account for the sensor properties and the display properties, linking the two critical hardware devices.

This image processing (IP) structure is organized like the other important ISETCam structure, but in some ways it is profoundly different.  All of the properties of the ip are software decisions and for many ISETCam users the image processing steps are entirely in their control and proprietary. Thus the ip in ISETCam is mainly useful as a way to organize and carefully label the critical image processing steps.  It is also a place that supports many of the image quality metrics people use to measure the spatial and color quality of images.

The core routines are the same as for the other structures, iPCreate, ipCompute, ipSet/Get, ipWindow, and ipPlot.  The concepts of the ip struct are sufficiently different that we only summarize them here and then break out into longer discussions from the sections below.

## IP data

## IP algorithm overview

## Displays and image quality metrics



