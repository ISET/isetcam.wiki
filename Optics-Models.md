* [OI scripts and tutorials](OI-tutorials-and-scripts)

***

The ISETCam repository includes three types of optical models.  These are designed to work with planar surfaces, or equivalently objects at a relatively far distance. For more complex optical computations, that include depth of field and complex multi-element lenses, we use [ISET3d](https://github.com/ISET/iset3d/wiki). For many applications and experiments, the optical models in ISETCam are sufficient.  They are also almost always useful approximations.

The most commonly used optical model (wvf) approximates the lens as shift-invariant, and the point spread function is defined by a wavefront aberration function.  A second model (ray trace) incorporates shift-varying point spread functions and geometric distortion.  We also include diffraction limited model (diffraction limited).  The diffraction limited model is shift invariant and corresponds to the case of an aberration free wavefront model. We retain this model because it is fast, but it is (slightly) less accurate.  The difference matters for high dynamic range scenes (e.g., nighttime driving).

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

Deviations from ideal are typically described by the optics' wavefront aberrations, and ISETCam implements shift-invariant optics using wavefront aberrations. There are a large number of functions to create, set, get, and plot the wavefront representations (wvf<functions>), and these are at the heart of the shift-invariant optical calculations. The wavefront aberrations are described using the international standard Zernike polynomial representations, which includes aberrations with specific labels such as defocus, coma, and different types of astigmatism.

In the spectral irradiance calculations, wavefront aberrations are converted into a point spread function. The PSF is convolved with the spectral radiance. The implementation requires paying attention to the details of the sampling rate for the scene spectral radiance. There are many tutorials and examples of these calculations in the ISETCam toolbox.  

Wavefront aberrations are particularly helpful when modeling the properties of the human eye, on axis. Many investigators use adaptive optics to measure these aberrations, and we take advantage of these data in the [ISETBio toolbox](https://github.com/isetbio/isetbio/wiki).

Read more on the [Wavefront optics page](Optics-wavefront).

### Shift-variant optics - Ray tracing

For many optical systems, the point spread function varies significantly with both wavelength and position in the visual field.  We have a computational method ('ray trace') that works for these lenses when we have a lens description.  Typically, these can be obtaine from lens designer programs, such as Code V or Zemax.  For example, we have a Zemax macro that produces a large number of point spread functions along with a description of the geometric distortion and the relative illumination of the model lens.  ISETCam (rtImagePSFFieldHeight) imports these data into the optics and uses them for the oiCompute calculation.  We have validated that the ISETCam import of the Zemax data produces a rendered image that matches the one calculated using Zemax directly.  And recently, we have built a similar macro for Code V.

Read more on the [Ray trace optics page](Optics-raytrace).

### Shift-invariant optics - diffraction

Many evaluations use a simple approximation of the scene and optics. The scene is modeled as a two-dimensional plane, and for each wavelength the optics is modeled as a shift-invariant linear system. In this way the calculation from the scene radiance to the optical image is no more than a set of convolutions, one for each wavelength. The convolution kernel, called the **point spread function (PSF)**, varies with wavelength but (in this case) not with position in the visual field. Even systems that are not completely shift-invariant, are approximately shift-invariant over some region (isoplanatic).

There is an important special case of shift-invariant optics: the perfect lens. These are called diffraction-limited optics. [See this Airy Disk tutorial](https://htmlpreview.github.io/?https://github.com/ISET/isetcam/blob/master/tutorials/optics/t_opticsAiryDisk.html).  The wavelength-dependent point spread function (PSF) of a diffraction-limited lens can be calculated directly using a formula. The f-number (ratio of focal length to aperture diameter) is the only critical number for defining the diffraction-limited lens properties. As you can see from the code and image above, by default when you use oiCreate() you are returned a diffraction limited optics with an f-number of 4.

Read more on the [Diffraction limited optics page](Optics-diffractionlimited).
