% ------------------------------------------------------------------------
% ADD SUBJECT SAMPLE IMAGE
% ========================
% Interactive menu to add a single face sample to the training
% database, either by choosing a file from disk or by capturing
% one live from the camera (capturenow). The chosen image is
% saved with saveimage.
% ------------------------------------------------------------------------

function []=addimage
while (1==1)
    choice=menu('Add an Image',...
                  'Choose From File',...
                  'Capture Now',...
		  'Exit');
    if (choice ==1)
      ChooseFile=imgetfile
      capcha=imread(ChooseFile);
      capcha=imcrop(capcha,[180,40,280,380]);
      imshow(capcha);
      saveimage(capcha);
    end
    if (choice == 2)
        capturenow;
    end
    if (choice == 3)
        clc;
        close all;
        return;
    end    
end
end