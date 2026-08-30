% ------------------------------------------------------------------------
% FACE RECOGNITION MENU
% =====================
% Interactive recognition driver for the LBP + PCA variant:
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
       im=imread('InputImage.jpg');

       if OutputName==-1
           subplot(121);
           imshow(im)
           title('Test Image');
           disp('Fake Face');
       else
           count=1;
           n=0;
           cd ..;
           TrainDatabasePath='TrainDatabase';
           S = dir(TrainDatabasePath);
           no_folder=sum([S(~ismember({S.name},{'.','..'})).isdir])

           for i = 1 : no_folder
                stk = int2str(i);
                stk = strcat('\s',stk,'\*jpg');
                folder_content = dir ([TrainDatabasePath,stk]);
                nface = size (folder_content,1);
            for j = 1 :  nface
                if count==OutputName
                    n=i;
                end   
                count=count+1;

            end

            end 
           if n==0
              subplot(121);
           else
               img=strcat('TrainDatabase\s',int2str(n),'\1.jpg');
               SelectedImage=imread(img);
               subplot(122),imshow(SelectedImage);
               title('Equivalent Image');
         
           end
           subplot(121);
           imshow(im)
           title('Test Image');
           disp('Image No');
           disp(int2str(n));
      end
       
    end
     
   if (choice == 4) 
       clc; 
        close all;
        return;
    end    
end

