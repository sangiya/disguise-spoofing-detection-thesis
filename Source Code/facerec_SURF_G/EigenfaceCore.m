% ------------------------------------------------------------------------
% PCA EIGENFACE CORE
% ==================
% Computes the Principal Component Analysis (PCA) model of the
% training set for the SURF variant:
%   Input :  T  - MNxP matrix of P training vectors (MN pixels)
%   Output:  m         - MNx1 mean face vector
%            A         - MNxP centered image matrix
%            Eigenfaces- MNx(P-1) Eigenface basis
% Uses the 'snapshot' method: eigenvalues of A'*A are computed
% instead of A*A' to keep the problem tractable for large image
% sizes. Eigenvectors whose eigenvalue <= 1 are discarded.
% The model is saved to 'train.mat'.
% ------------------------------------------------------------------------

function [m, A, Eigenfaces] = EigenfaceCore(T)
 
disp('Creating Eigen Faces');
% Calculating the mean image 
m = mean(T,2); % Computing the average face image m = (1/P)*sum(Tj's)    (j = 1 : P)
Train_Number = size(T,2);

% Calculating the deviation of each image from mean image
A = [];  
for i = 1 : Train_Number
   temp = T(:,i) - m; 
   A = [A temp]; % Merging all centered images
end

L = A'*A; % L is the surrogate of covariance matrix C=A*A'.
[V D] = eig(L); % Diagonal elements of D are the eigenvalues for both L=A'*A and C=A*A'.

% Sorting and eliminating eigenvalues
L_eig_vec = [];
for i = 1 : size(V,2) 
    if( D(i,i)>1 )
        L_eig_vec = [L_eig_vec V(:,i)];
    end
end

% Calculating the eigenvectors of covariance matrix 'C'
% Eigenvectors of covariance matrix C (or so-called "Eigenfaces")
Eigenfaces = A * L_eig_vec; % A: centered image vectors

save train
end