% ------------------------------------------------------------------------
% CAPTURE NOW MENU
% ================
% Creates a videoinput object for the webcam and presents a menu:
%   1. Initialize Camera -> inicamera (live preview)
%   2. Capture Image     -> capture   (grab a frame)
%   3. Save Image        -> saveimage (persist the frame)
%   4. Exit
% Releases the video object when the user exits.
% ------------------------------------------------------------------------

function []=capturenow
try close figure 1;end;
vid=videoinput('winvideo',1,'YUY2_640x480');
while (1==1)
    choice=menu('Capture Now',...
                  'Intialize Camera',...
                  'Capture Image',...
                  'Save Image',...
		          'Exit');
    if (choice ==1)
        inicamera(vid);
    end
    if (choice == 2)
        capcha=capture(vid);
    end
    if (choice == 3)
        saveimage(capcha);
    end   
    if (choice == 4)
        delete(vid);
        clc;
        close all;
        return;
    end    
end
end