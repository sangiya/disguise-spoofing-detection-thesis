% ------------------------------------------------------------------------
% SAVE SAMPLE IMAGE
% =================
% Persists a captured or selected face image (capcha) into a
% chosen subject folder as JPG. The filename is derived from
% the number of existing images in the destination folder so
% samples are numbered sequentially per subject.
% ------------------------------------------------------------------------

function [ ] = saveimage( capcha )
imwrite(capcha,'InputImage.jpg');

end

