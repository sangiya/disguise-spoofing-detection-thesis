# Read Me

## Introduction

This module is used for spoofing and disguise face recognition using the HM (HARRIS + MDE) method on bulk test images at a time.

## Steps for running the code

1. Run the main.m file
2. Choose the wanted option:
   i.  Create Databases of Faces
       a. Add an Image - add an image to the training dataset
       b. Add a Folder - add a folder to the training dataset
       c. Exit
   ii. Delete Database
       a. Delete an Image - delete an image from the training dataset
       b. Delete a Folder - delete a folder from the training dataset
       c. Exit
   iii. Train System - train the system on the training dataset
   iv. Face Recognition
   a. Recognition - recognize the bulk test dataset; select a folder of images
   b. Exit
   v. Exit

## Result

1. After training, the system generates feature/value .mat files
   (e.g. F11001.mat, V11001.mat).
2. Returns the recognition result, flagging spoofed / disguised faces.
