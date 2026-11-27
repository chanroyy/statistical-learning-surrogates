clear;
clc;

load('simulation_data.mat');

% Maximum total polynomial degree
degree = 5;

% Construct PCE design matrices
[Psi_train, alpha] = pce_basis(X_train, degree);
[Psi_test, ~] = pce_basis(X_test, degree);

% Estimate PCE coefficients
coefficients = Psi_train \ y_train;

% Generate test predictions
y_pred_pce = Psi_test * coefficients;

% Evaluation metrics
rmse = sqrt(mean((y_test-y_pred_pce).^2));
mae = mean(abs(y_test-y_pred_pce));

r2 = 1 - sum((y_test-y_pred_pce).^2) / ...
    sum((y_test-mean(y_test)).^2);

% Analytical moments of the fitted PCE
pce_mean = coefficients(1);
pce_variance = sum(coefficients(2:end).^2);

% Display results
fprintf('Polynomial Chaos Expansion Results\n');
fprintf('Polynomial degree: %d\n', degree);
fprintf('Basis functions: %d\n', size(alpha,1));
fprintf('RMSE: %.4f\n', rmse);
fprintf('MAE: %.4f\n', mae);
fprintf('R-squared: %.4f\n', r2);
fprintf('PCE mean: %.4f\n', pce_mean);
fprintf('PCE variance: %.4f\n', pce_variance);

% Save model results
save('pce_results.mat', ...
    'coefficients', 'alpha', 'degree', ...
    'y_pred_pce', 'rmse', 'mae', 'r2', ...
    'pce_mean', 'pce_variance');
