clear;
clc;

% Load trained models
load('polynomial_results.mat', 'beta');

load('pce_results.mat', ...
    'coefficients', 'degree');

load('gp_results.mat', 'gp_model');

% Reproducible Monte Carlo simulation
rng(123, 'twister');

nMC = 10000;

X_mc = -pi + 2*pi*rand(nMC,3);

% Reference model
y_mc_true = ishigami(X_mc);

% Polynomial regression
Phi_mc = polynomial_basis(X_mc);
y_mc_poly = Phi_mc * beta;

% Polynomial Chaos Expansion
[Psi_mc, ~] = pce_basis(X_mc, degree);
y_mc_pce = Psi_mc * coefficients;

% Gaussian Process predictive mean
y_mc_gp = predict(gp_model, X_mc);

% Combine outputs
Y = [y_mc_true, y_mc_poly, ...
    y_mc_pce, y_mc_gp];

% Distribution statistics
Model = ["Reference"; ...
    "Polynomial Regression"; ...
    "Polynomial Chaos"; ...
    "Gaussian Process"];

Mean = mean(Y,1)';
Variance = var(Y,0,1)';
StdDev = std(Y,0,1)';

Lower95 = prctile(Y,2.5,1)';
Upper95 = prctile(Y,97.5,1)';

% Results table
results = table(Model, Mean, Variance, ...
    StdDev, Lower95, Upper95);

disp(results);

% Save results
save('uncertainty_results.mat', ...
    'X_mc', 'y_mc_true', ...
    'y_mc_poly', 'y_mc_pce', ...
    'y_mc_gp', 'results');

writetable(results, ...
    'uncertainty_comparison.csv');

fprintf('Monte Carlo samples: %d\n', nMC);
fprintf('Uncertainty propagation completed.\n');
