clear;
clc;

load('pce_results.mat');

% Total variance of the fitted PCE
V = sum(coefficients(2:end).^2);

% Number of input variables
d = 3;

% Initialize sensitivity indices
S_first = zeros(d,1);
S_total = zeros(d,1);

for i = 1:d

    % Terms involving only variable i
    first_mask = alpha(:,i) > 0 & ...
        sum(alpha > 0,2) == 1;

    % All terms involving variable i
    total_mask = alpha(:,i) > 0;

    % First-order Sobol index
    S_first(i) = ...
        sum(coefficients(first_mask).^2)/V;

    % Total-order Sobol index
    S_total(i) = ...
        sum(coefficients(total_mask).^2)/V;

end

% Analytical Ishigami sensitivity indices
S_first_true = [0.3139; 0.4424; 0.0000];
S_total_true = [0.5576; 0.4424; 0.2437];

% Construct comparison table
Variable = ["X1"; "X2"; "X3"];

results = table(Variable, ...
    S_first, S_first_true, ...
    S_total, S_total_true, ...
    'VariableNames', ...
    {'Variable','PCE_First','True_First', ...
    'PCE_Total','True_Total'});

disp(results);

% Save results
save('sensitivity_results.mat', ...
    'S_first','S_total', ...
    'S_first_true','S_total_true');

writetable(results,'sobol_indices.csv');

fprintf('Sensitivity analysis completed.\n');
