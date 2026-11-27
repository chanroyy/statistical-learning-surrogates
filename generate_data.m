clear;
clc;

% Reproducibility
rng(42, 'twister');

% Sample sizes
nTrain = 200;
nTest = 2000;

% Generate independent uniform inputs
X_train = -pi + 2*pi*rand(nTrain,3);
X_test = -pi + 2*pi*rand(nTest,3);

% Evaluate the reference function
y_train = ishigami(X_train);
y_test = ishigami(X_test);

% Save simulation datasets
save('simulation_data.mat', ...
    'X_train', 'y_train', 'X_test', 'y_test');

% Display summary statistics
fprintf('Training samples: %d\n', nTrain);
fprintf('Testing samples: %d\n', nTest);
fprintf('Training mean: %.4f\n', mean(y_train));
fprintf('Testing mean: %.4f\n', mean(y_test));
fprintf('Testing variance: %.4f\n', var(y_test));
fprintf('Simulation data generated successfully.\n');