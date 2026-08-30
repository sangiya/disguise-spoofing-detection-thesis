% ------------------------------------------------------------------------
% EIGENFACE DISTANCE RECOGNITION
% ==============================
% Recognition stage for the HOG + PCA variant, using PCA projection and
% a Minimum Distance Estimator (MDE).
% Each test image is projected into the Eigenface space (HOG + PCA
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
cd ..;
           TrainDatabasePath='TrainDatabase';
           S = dir(TrainDatabasePath);
           no_folder=sum([S(~ismember({S.name},{'.','..'})).isdir])
TestDatabasePath = uigetdir('', 'Select training database path' );
euclide_distnace=[];
% Construction of 2D matrix from 1D image vectors
count=0; total_img=0;
folder_content = dir ([TestDatabasePath '/*.jpg']);
nface = size (folder_content,1);
disp('folder_content');
disp(folder_content);
disp('Loading Faces');
disp(nface);
for j = 1 :  nface
    str = int2str(j);
    str = strcat('\(',str,').jpg');
    disp('j');
    disp(j);
    disp('str');
    disp(str);

    str = strcat(TestDatabasePath,str);
    img = imread(str);
    img = imcrop(img,[180,20,280,380]);

    total_img=total_img+1;
    InputImage = img;
    InputImage = rgb2gray(InputImage);
    InputImage= extractHOGFeatures(InputImage);
    temp = InputImage(:,:,1);
    [irow icol] = size(temp);
    disp(size(temp));

    InImage = reshape(temp',irow*icol,1);
    disp(size(InImage));
    disp(size(m));

    Difference = InImage-m;
    ProjectedTestImage = Eigenfaces'*Difference; % Test image feature vector

    % Calculating Euclidean distances 
    Euc_dist = [];
    g1=[];
    g2=[];
    available=0;
    for k = 1 : Train_Number
        q = ProjectedImages(:,k);
        temp = ( norm( ProjectedTestImage - q ) )^2;
        Euc_dist = [Euc_dist temp];
    end
   average=      3.3000e+05;
 
    disp('average');
    disp(average);
     count1=1;
           n=0;
    [Euc_dist_min , Recognized_index] = min(Euc_dist);
    disp('min_Euc_dist');
    disp(min(Euc_dist));
    euclide_distnace=[euclide_distnace Euc_dist_min];
    if Euc_dist_min>average
        disp('Recognized_index');
		
		figure;
		subplot(321);
           imshow(img)
           title('Test Image');
           disp('Fake Face');
    else
        disp('Recognized_index');
       count=count+1;
		for ik = 1 : no_folder
                stk1 = int2str(ik);
                stk1 = strcat('\s',stk1,'\*jpg');
                folder_content1 = dir ([TrainDatabasePath,stk1]);
                nface1 = size (folder_content1,1);
            for jk = 1 :  nface1
                if count1==Recognized_index
                    n=ik;
                end   
                count1=count1+1;

            end

        end
            if n==0
              subplot(321);
           else
               imgk=strcat('TrainDatabase\s',int2str(n),'\1.jpg');
               SelectedImage=imread(imgk);
               figure;
               subplot(322),imshow(SelectedImage);
               title('Equivalent Image');
         
            end
           subplot(321);
           imshow(img)
           title('Test Image');
           disp('Image No');
           disp(int2str(n));
    end


    disp('Count');
    disp(count);

end

    disp('total_img');
    disp(total_img);
    success=(count/total_img)*100;
    disp('success');
    disp(success);
    OutputName=success;

end

