# A Combined Feature-Based Framework for Disguise and Spoofing Detection in Face Recognition Systems

Original MSc thesis research (University of Colombo School of Computing, 2019),
published to arXiv in August 2026: https://arxiv.org/abs/2608.08521

## Overview

A combined, handcrafted feature-based framework that detects **disguise** and
**spoofing** attempts against face recognition systems. The framework fuses five
classical computer-vision descriptors to approach the problem from multiple
viewpoints, then decides whether a presented face is genuine, disguised, or a
spoof (for example a photograph, video, or printed image presented to the camera).

Each pipeline combines a local feature descriptor with Principal Component
Analysis (PCA) plus a Minimum Distance Estimator (MDE) classifier — a modular
design that lets the same recognition core be reused with different feature heads.

## Feature Descriptors

The framework evaluates the same recognition core against five feature heads:

| Code | Descriptor | Feature head |
|------|-----------|--------------|
| `PCA`    | Raw intensity (PCA on pixel vectors)   | PCA + MDE |
| `PCA_LBP`| Local Binary Patterns histogram        | LBP + PCA + MDE |
| `PCA_HOG`| Histogram of Oriented Gradients        | HOG + PCA + MDE |
| `SURF`   | Speeded-Up Robust Features keypoints   | SURF + MDE |
| `HARRIS` | Harris corner detector keypoints       | HARRIS + MDE |

- **LBP**, **HOG**, and **PCA** are holistic/statistical descriptors: they model
  the global appearance or texture of the face.
- **SURF** and **HARRIS** are keypoint (local feature) detectors: they model
  stable interest points and their descriptors, which is where disguises such as
  beards, glasses, or makeup most visibly alter the face.

Cross-checking these complementary views is what lets the framework flag a face
as disguised (structural change) or spoofed (re-presentation artifact).

## Repository Layout

```
disguise-spoofing-detection-thesis/
├── Source Code/
│   ├── facerec_PCA/                 Generic PCA + MDE recognition
│   ├── facerec_PCA_G/               PCA (bulk/batch test-image mode)
│   ├── facerec_PCA_LBP/             LBP + PCA + MDE
│   ├── facerec_PCA_LBP_G/           LBP (bulk/batch test-image mode)
│   ├── facerec_PCA_HOG/             HOG + PCA + MDE
│   ├── facerec_PCA_HOG_G/           HOG (bulk/batch test-image mode)
│   ├── facerec_SURF/                SURF keypoint matching + MDE
│   ├── facerec_SURF_G/              SURF (bulk/batch test-image mode)
│   ├── facerec_HARRIS/              Harris corner matching + MDE
│   └── facerec_HARRIS _G/           Harris (bulk/batch test-image mode)
├── User Manual.pdf                  Step-by-step operating guide
└── README.md                        This document
```

Each folder is a self-contained MATLAB project. The `_G` suffixed folders are
**bulk/batch** variants that process every image in the test folder automatically
and report a recognition-success percentage, while the non-`_G` folders use an
interactive GUI (`FaceRec.m`) for live or single-image recognition.

## Pipeline / Code Flow

Every variant follows the same five-stage workflow:

1. **Create database** — `main.m` → `CreateDatabase.m`
   Organizes the subject folders (`s1`, `s2`, ...) inside `TrainDatabase/`.
   Each subject folder holds the genuine face samples used for training.
2. **Add samples** — `main.m` → `addfolder.m` / `addimage.m`
   Adds a new subject folder or a new image to an existing subject folder.
   Optionally acquires images live from a camera (`inicamera.m`, `capture.m`,
   `capturenow.m`) or from a saved file (`saveimage.m`).
3. **Train** — `main.m` → `Trainit.m` → `TrainDatabase.m` → `EigenfaceCore.m`
   Reads every training image, converts it to a gray-scale vector, and builds
   the feature model. `EigenfaceCore.m` applies PCA to the centered image
   matrix and returns the mean vector `m`, the centered matrix `A`, and the
   Eigenface basis `Eigenfaces`. Feature-head folders additionally run
   `face_lbp.m` (PCA_LBP), `extractHOGFeatures` (PCA_HOG), or `extractFeatures`
   with SURF/Harris keypoints.
4. **Recognize** — `main.m` → `FaceRec.m` / `Recognition.m`
   Projects the test image into the model space and finds the nearest training
   subject using the minimum Euclidean distance (MDE).
5. **Decide** — genuine vs. disguised vs. spoofed
   A large distance (above the learned threshold) indicates the presentation is
   not a match — i.e. a disguise or a spoof — and the image is flagged; small
   distances identify the genuine subject.

## Key Source Files

| File | Role |
|------|------|
| `main.m`       | Interactive menu (Create DB / Delete DB / Train / Recognize / Exit) |
| `CreateDatabase.m` | Initializes the `TrainDatabase/` subject folders |
| `DeleteDatabase.m` | Removes a subject folder from `TrainDatabase/` |
| `TrainDatabase.m`  | Loads all training images into a single column-vector matrix |
| `EigenfaceCore.m`  | PCA core — computes mean, centered matrix, and Eigenfaces |
| `Trainit.m`        | Orchestrates training and persists the model (`train.mat`) |
| `Recognition.m`    | Batch recognition + success-rate calculation |
| `FaceRec.m`        | Interactive / single-image recognition GUI |
| `lbp.m`, `getmapping.m`, `face_lbp.m` | LBP descriptor library (PCA_LBP) |
| `inicamera.m`, `capture.m`, `capturenow.m`, `saveimage.m` | Camera / file image capture |

## Requirements

- MATLAB with the Image Processing Toolbox and Computer Vision Toolbox
  (`detectSURFFeatures`, `detectHarrisFeatures`, `extractHOGFeatures`,
  `matchFeatures`, `showMatchedFeatures`).
- A webcam for live capture routines.
- A set of genuine face images per subject.

## Running

1. Open the variant folder you wish to run (e.g. `facerec_PCA_LBP`).
2. Run `main.m`.
3. From the menu: create the database, add subject samples, train the system,
   then recognize.
4. The `_G` (bulk) variants accept a whole test folder and print the final
   recognition-success percentage.

For detailed step-by-step instructions see `User Manual.pdf`.

## Citation

If you use this work, please cite:

```bibtex
@misc{pararajasingham2026combined,
      title={A Combined Feature-Based Framework for Disguise and Spoofing Detection in Face Recognition Systems},
      author={Pararajasingham, Sangiya},
      year={2026},
      eprint={2608.08521},
      archivePrefix={arXiv},
      primaryClass={cs.CV}
}
```

## Usage & Copyright

This repository is the author's own thesis research and is published for
**reference and evaluation only**. **All Rights Reserved.**

No license is granted to reuse, copy, modify, redistribute, or commercially
use any part of this repository — including the source code and the face
image datasets — without the author's explicit prior written permission.
See [LICENSE](LICENSE) for the full terms.

If you cite or reference this work (for example per the [arXiv
publication](https://arxiv.org/abs/2608.08521)), please use the citation
below.
