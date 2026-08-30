% ------------------------------------------------------------------------
% KEYPOINT MATCHING RECOGNITION
% =============================
% Recognition stage for the HARRIS variant.
% Each candidate test image is converted to gray-scale and its
% HARRIS keypoints/descriptors are extracted. The test descriptor
% is matched against every stored training descriptor
% (F1/V1 .mat files) with matchFeatures. If the best number of
% matched points stays below the threshold, the face is
% declared a FAKE FACE (disguise/spoof); otherwise the closest
% training sample is reported and a montage of matched points
% is shown.
% ------------------------------------------------------------------------

function Recognition()

TestDatabasePath = uigetdir('', 'Select training database path' );
cd ..;
TrainDatabasePath='TrainDatabase';
S = dir(TrainDatabasePath);
no_folder=sum([S(~ismember({S.name},{'.','..'})).isdir])

% Construction of 2D matrix from 1D image vectors
count=0; total_img=0;
folder_content1 = dir ([TestDatabasePath '/*.jpg']);
n1face = size (folder_content1,1);
disp('folder_content');
disp(folder_content1);
disp('Loading Faces');
disp(n1face);
for k = 1 :  n1face
    str1 = int2str(k);
    str1 = strcat('\(',str1,').jpg');
    disp('k');
    disp(k);
    disp('str1');
    disp(str1);

    str1 = strcat(TestDatabasePath,str1);
    img1 = imread(str1);
    img1 = imcrop(img1,[180,20,280,380]);

    total_img=total_img+1;
    InputImage = img1;

InputImage = rgb2gray(InputImage);
matchedPoints=0;
points2 = detectHarrisFeatures(InputImage);
[F2,V2]  = extractFeatures(InputImage,points2);

disp('no_folder');
disp(no_folder);
for i = 1 : no_folder
    stk = int2str(i);
    stk = strcat('\s',stk,'\*jpg');
    disp('stk');
    disp(stk);
    folder_content = dir ([TrainDatabasePath,stk]);
    nface = size (folder_content,1);
    disp('nface');

    disp(nface);
    for j = 1 :  nface
        V=['V1',num2str(i),num2str(j),'.mat'];
        SV = load(V);
        V1=SV.V1;
        F=['F1',num2str(i),num2str(j),'.mat'];
        S = load(F);
        F1=S.F1;
        indexPairs = matchFeatures(F1,F2);
        
        matchedPoints1 = V1(indexPairs(:,1),:);
        matchedPoints2 = V2(indexPairs(:,2),:);
        if(length(indexPairs)>matchedPoints)
            matchedPoints=length(indexPairs);
            %valid=size(indexPairs,1);
            str = int2str(j);
            str = strcat('\',str,'.jpg');
            str = strcat('\s',int2str(i),str);
            str = strcat(TrainDatabasePath,str);
            img = imread(str);
            imgorg=img;
            img = rgb2gray(img);

        end

    end
end
disp('matchedPoints');
disp(matchedPoints);
if(matchedPoints<4)
    disp('Not matched');
    imshow(img1)
    title('Test Image');
else
figure;
 showMatchedFeatures(img1,imgorg , matchedPoints2, ...
    matchedPoints1, 'montage');
title('Matched Points (Including Outliers)');
count=count+1;
end

end

    disp('total_img');
    disp(total_img);
    success=(count/total_img)*100;
    disp('success');
    disp(success);
end

