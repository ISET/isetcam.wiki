[Scene Scripts and tutorials](Scene-tutorials-and-scripts)

***

In isetcam a scene refers to a description of the spectral radiance. A complete description of the light field of a scene describes the rays in every direction every point in the scene. For a simulation like isetbio, the only rays we need to code are the ones that arrive at the corneal surface (sometimes called the plenoptic function and sometimes called the light field). The 3D scene and rendering methods work with this full set of rays.

For many scientific analyses, we use an even simpler set of stimuli - we assume that visible points in the scene send rays equally to all points in the pupil. In that case, we describe the scene spectral radiance as a spectral power distribution at each point, with units of q/s/sr/nm/m2.  The scene structure codes this spectral radiance information along with the depth of each point in a structure.  This scene representation is used for many of the calculations. The sceneEye object extends isetbio for more complex 3D scenes, including non-uniform emissions (bidirectional reflectance distribution functions).





