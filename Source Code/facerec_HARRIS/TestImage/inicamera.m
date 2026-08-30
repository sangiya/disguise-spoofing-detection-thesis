% ------------------------------------------------------------------------
% INITIALIZE CAMERA
% =================
% Starts a live preview of the video source (vid) so the user
% can frame the face before capturing. The camera is a MATLAB
% videoinput object created in capturenow.
% ------------------------------------------------------------------------

function [] = inicamera(vid)
preview(vid);

end