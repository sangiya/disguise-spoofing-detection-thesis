% ------------------------------------------------------------------------
% ADD SUBJECT FOLDER
% ==================
% Creates a new subject folder (s<N>) inside TrainDatabase by
% counting the existing folders, then invokes addimage so the
% user can immediately add sample images for the new subject.
% ------------------------------------------------------------------------

function []=addfolder
Folder=pwd
S = dir(Folder);
num_dir=sum([S(~ismember({S.name},{'.','..'})).isdir])
%[PathStr,FolderName]=fileparts(Folder)
num_dir=num_dir+1
Foldername=num2str(num_dir);
DataFolder=['s',Foldername]
mkdir(DataFolder)
addimage;
end