% ------------------------------------------------------------------------
% FACE LBP DESCRIPTOR
% ===================
% Computes Local Binary Pattern features for a face image in the
% PCA_LBP pipeline:
%   1. Uniform LBP (8,1) histogram with a u2 mapping
%   2. Basic (default) LBP histogram
%   3. An LBP code image using the fixed 8-neighbour sampling set
% Returns the LBP-coded face (SelectedImage) used as the texture
% feature fed into the PCA + MDE classifier.
% ------------------------------------------------------------------------

function SelectedImage= face_lbp(SelectedImage)

mapping=getmapping(8,'u2'); 
H1=lbp(SelectedImage,1,8,mapping,'h'); %LBP histogram in (8,1) neighborhood using uniform patterns

 H2=lbp(SelectedImage);

 SP=[-1 -1; -1 0; -1 1; 0 -1; -0 1; 1 -1; 1 0; 1 1];
 SelectedImage=lbp(SelectedImage,SP,0,'i');
 end