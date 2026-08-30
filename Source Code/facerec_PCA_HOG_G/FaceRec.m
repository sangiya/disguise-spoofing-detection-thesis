% ------------------------------------------------------------------------
% FACE RECOGNITION MENU
% =====================
% Interactive recognition driver for the HOG + PCA variant:
%   1. Input Image From File  -> read + preprocess + save
%   2. Capture Now            -> live capture a test face
%   3. Recognition            -> run PCA + MDE classification
%   4. Exit
% On recognition, displays the test image next to the matched
% training sample, and flags the face as FAKE when no match is
% found (disguise/spoof detection).
% ------------------------------------------------------------------------

function [ OutputName ] = FaceRec(m, A, Eigenfaces)
cd TestImage;
while (1==1)
    choice=menu('Face Recognition',...
                'Input Image From File',...
                'Capture Now',...
                'Recognition',...
                'Exit');
    if (choice ==1)
       try cd TestImage;close all; end; 
         ChooseFile = imgetfile;
         capcha = imread(ChooseFile);
         capcha = imcrop(capcha,[180,20,280,380]);
         imshow(capcha);
         saveimage(capcha);
    end
    if (choice == 2)
        try cd TestImage;close all; end;
        capturenow;

    end    
    if (choice == 3)
       OutputName=Recognition(m, A, Eigenfaces);
       
    end
     
   if (choice == 4) 
       clc; 
        close all;
        return;
    end    
end

