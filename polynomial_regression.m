clear;
clc;

load('simulation_data.mat');

% Construct design matrices
Phi_train = polynomial_basis(X_train);
Phi_test = polynomial_basis(X_test);

% Ordinary least squares estimation
beta = Phi_train \ y_train;

% Out-of-sample predictions
y_pred_poly = Phi_test * beta;

% Evaluation metrics
rmse = sqrt(mean((y_test-y_pred_poly).^2));
mae = mean(abs(y_test-y_pred_poly));

r2 = 1 - sum((y_test-y_pred_poly).^2) / ...
    sum((y_test-mean(y_test)).^2);

% Display results
fprintf('Polynomial Regression Results\n');
fprintf('RMSE: %.4f\n', rmse);
fprintf('MAE: %.4f\n', mae);
fprintf('R-squared: %.4f\n', r2);

% Save model results
save('polynomial_results.mat', ...
    'beta', 'y_pred_poly', 'rmse', 'mae', 'r2');
