% ------------------------------------------------------------------------
% CAPTURE FRAME
% =============
% Grabs a single snapshot from the video source (vid), converts
% the image from YCbCr to RGB, crops the central face region
% and displays it. Returns the cropped face image (capcha).
% ------------------------------------------------------------------------

function [capcha]= capture(vid)
    capcha=getsnapshot(vid);
    capcha=ycbcr2rgb(capcha);
    capcha=imcrop(capcha,[180,20,280,380]);
    imshow(capcha);
end

