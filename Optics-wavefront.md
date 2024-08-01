
* [Wavefront tutorial](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/master/tutorials/optics/t_wvfOverview.html)
* [Zernike tutorial](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/master/tutorials/optics/t_wvfZernike.html)
***

## Background

Many ISETCam calculations use a shift-invariant optical calculation. Shift invariance means that the image created by a point in the scene is spread by the same amount in the image, no matter the position of the point. The ISETCam shift-invariant calculations allow that this image, called the point spread function (PSF), depends on the wavelength of the point, but not its position. (The term _isoplanatic_ describes the image region over which shift-invariance is a good approximation for a given lens). 

This approximation is only appropriate for a subset of conditions because the point spread function typically depends on both where the point is in the scene and, most importantly, the distance to the point.  Thus, the approximation makes sense when we are modeling scenes with a modest field of view and when all the objects are at approximately the same distance (in a plane) or sufficiently far away so that changes in the distance do not impact the point spread (distant scene).  This distance beyond which the PSF no longer changes significantly depends on the lens. For the human eye or for the classical double Gauss lens, the distance is 10-20 focal lengths.



## Wavefronts

Wavefront aberrations are described using the international standard Zernike polynomial representations, which includes aberrations with specific labels such as defocus, coma, and different types of astigmatism.

In the spectral irradiance calculations, wavefront aberrations are converted into a point spread function. The PSF is convolved with the spectral radiance. The implementation requires paying attention to the details of the sampling rate for the scene spectral radiance. There are many tutorials and examples of these calculations in the ISETCam toolbox.  

