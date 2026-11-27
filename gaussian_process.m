clear;
clc;

load('simulation_data.mat');

rng(42, 'twister');

% Train Gaussian Process Regression model
gp_model = fitrgp(X_train, y_train, ...
    'KernelFunction', 'ardsquaredexponential', ...
    'BasisFunction', 'constant', ...
    'Standardize', true, ...
    'FitMethod', 'exact', ...
    'PredictMethod', 'exact');

% Predictions and uncertainty intervals
[y_pred_gp, y_std, y_interval] = ...
    predict(gp_model, X_test, 'Alpha', 0.05);

% Evaluation metrics
rmse = sqrt(mean((y_test-y_pred_gp).^2));
mae = mean(abs(y_test-y_pred_gp));

r2 = 1 - sum((y_test-y_pred_gp).^2) / ...
    sum((y_test-mean(y_test)).^2);

% Empirical prediction interval coverage
coverage = mean(y_test >= y_interval(:,1) & ...
    y_test <= y_interval(:,2));

% Average prediction interval width
interval_width = mean(y_interval(:,2) ...
    - y_interval(:,1));

% Display results
fprintf('Gaussian Process Regression Results\n');
fprintf('RMSE: %.4f\n', rmse);
fprintf('MAE: %.4f\n', mae);
fprintf('R-squared: %.4f\n', r2);
fprintf('95%% Interval Coverage: %.2f%%\n', ...
    100*coverage);
fprintf('Mean Interval Width: %.4f\n', ...
    interval_width);

% Save model and results
save('gp_results.mat', ...
    'gp_model', 'y_pred_gp', 'y_std', ...
    'y_interval', 'rmse', 'mae', 'r2', ...
    'coverage', 'interval_width');