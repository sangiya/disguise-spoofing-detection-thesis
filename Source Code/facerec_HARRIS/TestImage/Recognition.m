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

InputImage = imread('InputImage.jpg');
testImg=InputImage;
InputImage = rgb2gray(InputImage);
matchedPoints=0;
points2 = detectHarrisFeatures(InputImage);
imshow(InputImage); hold on;
plot(points2.selectStrongest(250));
 %padded the array of detected features to a set expected array size 
[F2,V2]  = extractFeatures(InputImage,points2);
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
            img1=img;
            img = rgb2gray(img);

        end

    end
end
disp('Threshold value: 4');
disp('matchedPoints');
disp(matchedPoints);
if(matchedPoints<4)
    disp('Fake Face');
    imshow(testImg)
    title('Test Image');
else
figure;
showMatchedFeatures(testImg ,img1 ,matchedPoints2 , ...
    matchedPoints1, 'montage');
title('Matched Points (Including Outliers)');
disp('Image No');
disp(str);
end
end

