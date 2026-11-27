% Statistical Learning for Nonlinear Systems
% Complete reproducibility pipeline

clear;
clc;
close all;

% Set working directory to project location
cd(fileparts(mfilename('fullpath')));

% Execute computational workflow
generate_data;
polynomial_regression;
polynomial_chaos;
gaussian_process;
sensitivity_analysis;
uncertainty_propagation;
create_figures;
test_surrogate_models;

fprintf('\n====================================\n');
fprintf('Complete experiment reproduced.\n');
fprintf('All numerical tests passed.\n');
fprintf('Results and figures are available.\n');
fprintf('====================================\n');
