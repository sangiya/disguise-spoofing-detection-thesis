% ------------------------------------------------------------------------
% TRAIN THE SYSTEM
% ================
% Drives the training stage for the HOG + PCA variant:
%   1. Prompt the user to select the TrainDatabase folder
%   2. TrainDatabase()  -> load every sample into column vectors
%   3. EigenfaceCore()  -> PCA model (mean m, centered matrix A,
%                           Eigenface basis)
% Returns the learned model (m, A, Eigenfaces) to the caller.
% ------------------------------------------------------------------------

function [m, A, Eigenfaces]=Trainit()


clear all
clc
close all

TrainDatabasePath = uigetdir('E:\facerec\TrainDatabase\', 'Select training database path' );
T = TrainDatabase(TrainDatabasePath);
[m, A, Eigenfaces] = EigenfaceCore(T);
end
