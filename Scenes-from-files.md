# **sceneFromFile**: Converting rgb images into spectral scenes

The function **sceneFromFile** reads an RGB image and converts it into a spectral scene.  The spectrum is created by assuming the RGB image is displayed on a known, calibrated display. We treat the white point of the display as the illumination.

The function can also read multispectral data files that have been saved in ISETCam format.  A few of these are available in the repository within the data/images/multispectral directory.  Others are available for download at the [Stanford Digital Repository](https://searchworks.stanford.edu/view/sm380jb1849).  These multispectral data files can be downloaded using the ISETCam function **ieWebGet**.

Here are two examples.

(StuffedAnimals) <br>
<div style="text-align: center;">
  <img src="https://github.com/user-attachments/assets/aea216ff-0bd2-486c-8a61-5423a17f9288" alt="Stuffed Animals" width="400">
</div>


(CausianMale) <br>
<center>
  <img src="https://github.com/user-attachments/assets/4325352e-7581-4fad-85f3-c577c5331bfe" alt="Caucasian Male" width="400">
</center>

<img src="https://github.com/user-attachments/assets/aea216ff-0bd2-486c-8a61-5423a17f9288" alt="Stuffed Animals" width="400" style="display: block; margin-left: auto; margin-right: auto;">

