* [OI scripts and tutorials](OI-tutorials-and-scripts).
* [Wavefront optics page](Optics-wavefront).
* [Ray trace optics page](Optics-raytrace).
* [Diffraction limited optics page](Optics-diffractionlimited).

***

The ISETCam repository includes three types of optical models.  These are designed to work with planar surfaces, or equivalently objects at a relatively far distance. For more complex optical computations, that include depth of field and complex multi-element lenses, we use [ISET3d](https://github.com/ISET/iset3d/wiki). For many applications and experiments, the optical models in ISETCam are sufficient and almost always useful approximations.

The most commonly used ISETCam optical model (wvf) approximates the lens as shift-invariant, and the point spread function is defined by a wavefront aberration function.  A second model (ray trace) incorporates shift-varying point spread functions and geometric distortion.  We also include diffraction limited model (diffraction limited).  The diffraction limited model is shift invariant and corresponds to the case of an aberration free wavefront model. We retain this model because it is fast, but its implementation is (slightly) less accurate. The difference matters for high dynamic range scenes (e.g., nighttime driving).

## Optics
The optics of the imaging lens transforms the scene radiance into the irradiance at the sensor surface. We call this the optical image (oi). The oi structure contains information about the optical image and the optics.
```
>> scene = sceneCreate; oi = oiCreate('wvf'); oi = oiCompute(oi,scene,'crop',true);
>> oi

oi = 

  struct with fields:

             type: 'opticalimage'
             name: 'Macbeth (D65)'
         metadata: []
         diffuser: [1×1 struct]
         spectrum: [1×1 struct]
           optics: [1×1 struct]
    computeMethod: 'opticspsf'
         wAngular: 10.0321
             data: [1×1 struct]
         depthMap: [80×120 double]

>> 
```
The information about the imaging lens optics is in oi.optics. Here is the optics slot for this wavefront defined, shift-invariant optics

```
>> oi.optics

ans = 

  struct with fields:

             type: 'optics'
             name: 'wvf'
          offaxis: 'cos4th'
       vignetting: 0
              wvf: [1×1 struct]
            model: 'shiftinvariant'
          fNumber: 4.0000
      focalLength: 0.0039
              OTF: [1×1 struct]
    transmittance: [1×1 struct]
           cos4th: [1×1 struct]
```

To access the parameters of the optics, you can use oiGet('<optics parameter name>'), such as

```
>> oiGet(oi,'optics f number')

ans =

     4
```

### Shift-invariant optics - wavefront aberrations

ISETCam implements shift-invariant optics by specifying wavefront aberrations of the lens at a circular exit pupil. These are represented using the classical [Zernike polynomial representation](https://en.wikipedia.org/wiki/Zernike_polynomials) over the disk.  

There are a large number of functions to create, set, get, and plot the wavefront representations (wvf<functions>), and these are at the heart of the shift-invariant optical calculations. The wavefront aberrations are described using the international standard Zernike polynomial representations, which includes aberrations with specific labels such as defocus, coma, and different types of astigmatism.

In the spectral irradiance calculations, wavefront aberrations are converted into a point spread function. The PSF is convolved with the spectral radiance. The implementation requires paying attention to the details of the sampling rate for the scene spectral radiance. There are many tutorials and examples of these calculations in the ISETCam toolbox.  

Wavefront aberrations are particularly helpful when modeling the properties of the human eye, on axis. Many investigators use adaptive optics to measure these aberrations, and we take advantage of these data in the [ISETBio toolbox](https://github.com/isetbio/isetbio/wiki).

* [Wavefront optics page](Optics-wavefront).

### Shift-variant optics - Ray tracing

When analyzing a real lens, the point spread function varies both with wavelength and visual field position.  These variations will be present even when imaging a planar surface. To account for these variations, we use the ray trace lens model.

The 'ray trace' is usually applied when we have a lens description in a lens designer programs, such as Code V or Zemax. We have a Zemax macro that produces a large number of point spread functions as well as the geometric distortion and relative illumination of the lens model. ISETCam (rtImagePSFFieldHeight) imports the output data from the Zemax macro into the ISETCam optics ray trace structure. The oiCompute function uses these parameters for the computation. We have validated that the ISETCam import of the Zemax data produces a rendered image that matches the one calculated using Zemax directly.  Recently, we have built a similar macro for Code V.

* [Zemax and Code V Macros](Zemax-CodeV-Macros)
* [Ray trace optics page](Optics-raytrace).

### Shift-invariant optics - diffraction

Many evaluations use a simple approximation of the scene and optics. The scene is modeled as a two-dimensional plane, and for each wavelength the optics is modeled as a shift-invariant linear system. In this way the calculation from the scene radiance to the optical image is no more than a set of convolutions, one for each wavelength. The convolution kernel, called the **point spread function (PSF)**, varies with wavelength but (in this case) not with position in the visual field. Even systems that are not completely shift-invariant, are approximately shift-invariant over some region (isoplanatic).

There is an important special case of the perfect, shift-invariant lens with a circular aperture.  Perfect optics is called diffraction-limited optics.  The wavelength-dependent point spread function (PSF) of a diffraction-limited lens with circular optics can be calculated from a formula that depends only on the f-number (ratio of focal length to aperture diameter).  This PSF is called the Airy Disk.  This lens model is often used for fast, approximate, calculations.

* [Diffraction limited optics page](Optics-diffractionlimited).
* [Airy Disk tutorial](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/master/tutorials/optics/t_opticsAiryDisk.html)
