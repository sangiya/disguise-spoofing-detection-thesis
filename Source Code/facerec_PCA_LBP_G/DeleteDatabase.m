% ------------------------------------------------------------------------
% DELETE FROM TRAINING DATABASE
% =============================
% Interactive menu to remove data from the training database:
%   1. Delete an Image  -> removes a selected image file
%   2. Delete a Folder  -> removes an entire subject folder
%   3. Exit
% Used to clean up a subject/sample before re-training.
% ------------------------------------------------------------------------

function [ ] = DeleteDatabase(  )
disp('Please dont delete in between');
cd TrainDatabase
 while (1==1)
    choice=menu('Delete DataBase',...
                'Delete an Image',...
                'Delete a Folder',...               
                'Exit');
    if (choice ==1)
        ChooseFile=imgetfile;
        delete(ChooseFile);
    end
    if (choice == 2)
        delfolder=uigetdir('E:\ufd\TrainDatabase','Delete Folder');
        rmdir(delfolder,'s');
    end    
    if (choice == 3)
        cd ..
        clc;
        close all;
        return;
    end    
end


