% ------------------------------------------------------------------------
% CREATE TRAINING DATABASE
% ========================
% Interactive menu that manages the training database:
%   1. Add an Image   -> addimage   (add a sample to a subject)
%   2. Add a Folder   -> addfolder  (add a new subject folder)
%   3. Exit
% Operates inside the TrainDatabase directory.
% ------------------------------------------------------------------------

function []=CreateDatabase
cd TrainDatabase;
while (1==1)
    choice=menu('Create Database',...
                  ' Add  an  Image',...
                  ' Add  a  Folder',...
                  ' Exit');
    if (choice ==1)
        addimage;
    end
    if (choice == 2)
        addfolder;
    end
    if (choice == 3)
        cd ..;
        clc;
        close all;
        return;
    end    
end
end