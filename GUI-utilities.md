To simplify certain types of data analysis, and to help with code debugging, ISETCam includes various plotting and data selection routines.  We describe some of these here.

## Data in the plot windows

ISETCam has many utilities to support plots.  Each of the major types of structures has an interface program with multiple options (e.g., scenePlot, oiPlot, sensorPlot, ipPlot).  These options 

Explain the set(gcf,'userdata',udata);

get(gcf,'udata') examples.  Make those behave in a regular way in scenePlot, oiPlot, sensorPlot, ipPlot.

## Macbeth color checker (MCC)

The Macbeth Color Checker (MCC) also called the Gretag color checker, is widely used in color analysis and calibration. ISETCam has a number of utilities that simplify the task of finding the 24 patches and analyzing the data in those patches.  These routines work with MCC data in the sensor and ip windows.  We are now extending these routines to the scene and optical image window.

The MCC utilities can be located as macbeth<TAB>.  There are many, including macbethSelect, macbethChartCreate and macbethDrawRects.

## ROI selection

## Spatial resolution with the slanted bar 




