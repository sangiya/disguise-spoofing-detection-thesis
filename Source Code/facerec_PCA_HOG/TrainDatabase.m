% ------------------------------------------------------------------------
% LOAD TRAINING DATABASE
% ======================
% Walks every subject folder (s1, s2, ...) inside the selected
% TrainDatabase path, reads each JPG sample, converts it to
% gray-scale, reshapes it into a single column vector, and
% accumulates all vectors into the 2D matrix T (each column is
% one training sample). Used as the input to EigenfaceCore.
% ------------------------------------------------------------------------

function T = TrainDatabase(TrainDatabasePath)

 no_folder=size(dir([TrainDatabasePath,'\*']),1)-size(dir([TrainDatabasePath,'\*m']),1)-2;
% Construction of 2D matrix from 1D image vectors
T = [];
disp('Loading Faces');
for i = 1 : no_folder
    stk = int2str(i);
    disp(stk);
    stk = strcat('\s',stk,'\*jpg');
    folder_content = dir ([TrainDatabasePath,stk]);
    nface = size (folder_content,1);
    disp(nface);
for j = 1 :  nface

    str = int2str(j);
    str = strcat('\',str,'.jpg');
    str = strcat('\s',int2str(i),str);
    str = strcat(TrainDatabasePath,str);
    img = imread(str);
    img = rgb2gray(img);
    img= extractHOGFeatures(img);

    [irow icol] = size(img);
    temp = reshape(img',irow*icol,1);   % Reshaping 2D images into 1D image vectors
    T = [T temp]; % 'T' grows after each turn     

end

end

end
