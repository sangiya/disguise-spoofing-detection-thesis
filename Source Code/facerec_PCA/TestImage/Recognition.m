% ------------------------------------------------------------------------
% EIGENFACE DISTANCE RECOGNITION
% ==============================
% Recognition stage for the PCA variant, using PCA projection and
% a Minimum Distance Estimator (MDE).
% Each test image is projected into the Eigenface space (PCA
% features) and the squared Euclidean distance to every training
% projection is computed. If the nearest distance exceeds the
% learned threshold the face is declared a FAKE FACE (disguise/
% spoof); otherwise the matching subject is identified. The
% success rate over the test set is reported.
% ------------------------------------------------------------------------

function OutputName = Recognition(m, A, Eigenfaces)

% Projecting centered image vectors into facespace
ProjectedImages = [];
Train_Number = size(Eigenfaces,2);
for i = 1 : Train_Number
    temp = Eigenfaces'*A(:,i); % Projection of centered images into facespace
    ProjectedImages = [ProjectedImages temp]; 
end

% Extracting the PCA features from test image
InputImage = imread('InputImage.jpg');
InputImage = rgb2gray(InputImage);
temp = InputImage(:,:,1);
[irow icol] = size(temp);
disp(size(temp));

InImage = reshape(temp',irow*icol,1);
disp(size(InImage));
disp(size(m));

Difference = double(InImage)-m; % Centered test image
ProjectedTestImage = Eigenfaces'*Difference; % Test image feature vector

% Calculating Euclidean distances 
% Euclidean distances between the projected test image and the projection
% of all centered training images are calculated. Test image is
% supposed to have minimum distance with its corresponding image in the
% training database.

Euc_dist = [];
g1=[];
g2=[];
available=0;
for i = 1 : Train_Number
    q = ProjectedImages(:,i);
    temp = ( norm( ProjectedTestImage - q ) )^2;
    Euc_dist = [Euc_dist temp];
end
  
average=6.50E+17;

disp('average');
disp(average);

[Euc_dist_min , Recognized_index] = min(Euc_dist);
disp('min_Euc_dist');
disp(min(Euc_dist));

if Euc_dist_min>average
    OutputName = (-1);
    disp('Recognized_index');
    disp(OutputName);
else
    OutputName = (Recognized_index);
    disp('Recognized_index');
    disp(OutputName);
end

end

