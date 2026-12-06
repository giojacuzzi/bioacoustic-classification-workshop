# Bioacoustic Classification Workshop: From audio recordings to species detections

This repository contains materials for a hands-on workshop demonstrating the bioacoustic classification for species detections from passive acoustic monitoring data. Created by [Giordano Jacuzzi](https://www.giojacuzzi.com/), PhD (Chorus Bioacoustics Research LLC).

> This repository contains open source software originally developed by Jacuzzi, G., Olden, J.D., 2025. "Few-shot transfer learning enables robust acoustic monitoring of wildlife communities at the landscape scale". _Ecological Informatics_ 90, 103294 [doi.org/10.1016/j.ecoinf.2025.103294](https://doi.org/10.1016/j.ecoinf.2025.103294). Please cite the original publication in your references if you repurpose these materials for your own work.
>
> Example audio data are provided by the Washington State Department of Natural Resources, recorded at the Olympic Experimental State Forest for OESF Research and Monitoring ([Minkova et al., 2020](https://dnr.wa.gov/sites/default/files/2025-03/lm_oesf_pac_sp.pdf)).

### Overview

Are you interested in using passive acoustic monitoring ("PAM") to conduct wildlife surveys at scale? This hands-on workshop will demystify the process of translating raw audio recordings into species detections using bioacoustic classification, and will equip you with the tools needed to implement PAM yourself.

Together, we will walk through an accessible pipeline to automatically analyze PAM data with a bioacoustic classifier and convert species predictions into robust species presence-absence histories. Using openly-available software and example data from the Olympic Experimental State Forest, you will learn to: work with audio data, analyze data using a bioacoustic classifier (including both BirdNET and a custom model), understand challenges to classifier accuracy, and evaluate classifier performance to ensure accurate species detections for ecological inference. We will also touch on the benefits of using passive acoustic monitoring for wildlife surveys, and how to design a successful PAM program.

*Because this is a hands-on workshop, please ensure you have downloaded and installed the materials listed below under "Prerequisites".*

Workshop overview:

1. The "what" and "why" of PAM and bioacoustic classifiers
2. Working with audio data
3. Analyze audio files with a classifier to produce species predictions 
4. What is a classifier prediction? Challenges to classifier accuracy
5. Evaluating classifier performance
6. Converting predictions into putative detections
7. Using a custom classifier
8. PAM study design fundamentals

---

### Prerequisites

- Windows 11+, macOS 14+ (Intel Macs not supported)
- [Raven Annotate](https://www.ravensoundsoftware.com/software/raven-workbench/raven-annotate/) or [Raven Lite](https://www.ravensoundsoftware.com/software/raven-lite/) software
- [BirdNET-Analyzer GUI](https://birdnet.cornell.edu/analyzer/) software
- [RStudio Desktop](https://docs.posit.co/ide/user/download.html) programming environment
- [Workshop materials](https://github.com/giojacuzzi/bioacoustic-classification-workshop/releases) (i.e., this repository and accompanying release assets)

### Contents

- `data` - example audio and annotation data
- `demos` - R demo scripts for data processing
- `slides.qmd` (and associated `yml` and `css` files) - presentation slides and styling

To run R scripts provided under `demos`, first open this repository root directory as a project in R Studio. The scripts follow the workshop sections and can be run independently.

| Script | Section |
|--------|---------|
| `prediction_qc.R`           | 3.7 Prediction data: quality check |
| `prediction_summary.R`      | 3.8 Prediction data: summary |
| `evaluate_performance.R`    | 6.4 How to evaluate performance |
| `threshold_probabilistic.R` | 7.3-4 Probabilistic thresholding |

### For presenter

Presentation slides are written using Quarto Markdown. To run the presentation in your browser, open slides.qmd and click "Render" in R Studio. Note that the introduction uses [Mentieter](https://www.mentimeter.com/) for dynamic audience questions.

| Key | Action |
|-----|--------|
| ← → | Previous / next section |
| ↑ ↓ | Previous / next slide within a section |
| Space | Next slide, in order |
| M | Slide menu |
| O / Esc | Grid of every slide |
| S | Speaker view |
| F | Fullscreen |
| E | Print view (then print to PDF) |
