# TODO

Time to update this page with the ieWebGet() options for the many new types of data available.  Connects to ISET3d.

# Original database

The scene database includes three types of data.

* [Hyperspectral data](Spectral-scene-database#hyperspectral-scene-data) measure from 400 to 900 nm
* [Multispectral data](Spectral-scene-database#multispectral-scene-data) measure from 400 to 700 nm
* [HDR data](Spectral-scene-database#High-dynamic-range-scene-data) were acquired with multiple exposures of a gray-scale camera

## Hyperspectral scene data

These are two-dimensional spectral scenes that you might find useful for testing with ISETCam.  These ISETCam scenes include images of human faces, fruits, objects, and some outdoor scenes (see the montages below).

The hyperspectral scene data were measured from 400-950 nm using a [special hyperspectral camera](https://hyspex.com) from our colleague Torbjorn Skauli in Norway.

The data are stored in the [Stanford digital repository](https://searchworks.stanford.edu/catalog?utf8=%E2%9C%93&op=AND&search=&search_title=ISET&search_author=farrell&subject_terms=&series_search=&pub_search=&isbn_search=&range%5Bpub_year_tisim%5D%5Bbegin%5D=&range%5Bpub_year_tisim%5D%5Bend%5D=&f_inclusive%5Bformat_main_ssim%5D%5B%5D=Dataset&sort=relevance&search_field=advanced&button=) and can be downloaded from these links:

<p align="left">
<img src="https://github.com/iset/isetcam/wiki/images/montage_fruit.jpg" width="422" height="210">
<img src="https://github.com/iset/isetcam/wiki/images/montage_landscape.jpg" width="210" height="210">
<img src="https://github.com/iset/isetcam/wiki/images/montage_faces1m.jpg" width="320" height="320">
<img src="https://github.com/iset/isetcam/wiki/images/montage_faces3m.jpg" width="320" height="320">
</p>

Specific links to the individual data sets
*  [ISET scenes with fruits and calibration charts](https://purl.stanford.edu/tb259jf5957)
*  [ISET hyperspectral scene data for landscapes]( https://purl.stanford.edu/dy318qn9992)
*  [ISET hyperspectral scenes of faces at 3M (low res)](https://purl.stanford.edu/rr512xk8301)
*  [ISET hyperspectral scenes of human faces at 1M distance (high res)](https://purl.stanford.edu/jj361kc0271)

## Multispectral scene data

The multispectral scene data were collected in the visible range (380-700nm) using a variety of different instruments described in the references below.  In some cases we used a variety of color filters in front of a single camera. In some cases we built cameras with multiple LED illuminants.

* **Data:** [ISET multispectral scenes in visible]( https://purl.stanford.edu/sx264cp0814) <br>
**Reference:** [A Database of High Dynamic Range Visible and Near-infrared Multispectral Images](https://web.stanford.edu/~jefarrel/Publications/2000s/2008_Parmar_Imai_Park_Farrell_SPIE2008.pdf)
Manu Parmar, Francisco Imai, Sung Ho Park, and Joyce Farrell <br>
**Montage:**
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/montageCameraFilters.jpg" width="384" height="384">
</p>

* **Data:** [ISET multispectral scenes in visible and near infrared](https://purl.stanford.edu/vp031yb6470)<br>
**Reference:** [A Database of High Dynamic Range Visible and Near-infrared Multispectral Images](https://web.stanford.edu/~jefarrel/Publications/2000s/2008_Parmar_Imai_Park_Farrell_SPIE2008.pdf)
Manu Parmar, Francisco Imai, Sung Ho Park, and Joyce Farrell <br>
**Montage:**
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/montageCameraFiltersNIR.jpg" width="384" height="256">
</p>

* **Data:** [ISET multispectral scenes](https://purl.stanford.edu/mv668yq1424) <br>
**Reference:** [An LED-based lighting system for acquiring multispectral scenes](https://web.stanford.edu/~jefarrel/Publications/2010s/LED_Multispectral_Imaging.pdf) Manu Parmar, Steven Lansel, Joyce Farrell <br>
**Montage:**
<p align="center">
<img src="https://github.com/iset/isetcam/wiki/images/montageMultispectralLED.jpg" width="320" height="320">
</p>

## High dynamic range scene data

The HDR image data are stored in ISETCam scene format in [this Stanford Digital repository collection](https://purl.stanford.edu/sz929jt3255).

The paper describing the image acquisition methods is [High Dynamic Range Imaging of Natural Scenes](http://scarlet.stanford.edu/~brian/papers/pdc/CIC10_Paper88.pdf). F. Xiao, J. DiCarlo, P. Catrysse and B. Wandell In Tenth Color Imaging Conference: Color Science, Systems, and Applications, 2002. Scottsdale, AZ.

The montage shows the types of images in the collection.  Most of the images include objects in direct sun and then shadowed regions, sometimes even shadows within shadows.  There are some images that include bright light sources.

<p align="center">
  <img src="https://github.com/iset/isetcam/wiki/images/montage_hdr.jpg" width="512" height="512">
</p>
