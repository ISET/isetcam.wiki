[Scripts for image processing](Image-processing-tutorials-and-scripts)

***
## Overview

The image processing pipeline is critical for transforming sensor voltages into display images.  The pipeline must account for the sensor properties and the display properties, linking these two critical hardware devices.

The Image Processing (ip) structure is organized like the other important ISETCam structures, but in some ways it is profoundly different.  All of the properties of the ip are determined by software (including firmware) and for many ISETCam users those image processing steps are entirely within their control and often considered proprietary. Thus, the ip in ISETCam is mainly useful as a way to organize and carefully label the critical image processing steps. It also supports many of the image quality metrics people use to measure the spatial and color quality of images.

The core ip routines are the same as for the other structures, ipCreate, ipCompute, ipSet/Get, ipWindow, and ipPlot.  The concepts of the ip struct are sufficiently different that we only summarize them here and then break out into longer discussions in the sections below.

## IP data

## IP algorithm overview

## Displays and image quality metrics



