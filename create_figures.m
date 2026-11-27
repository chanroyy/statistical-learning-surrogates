clear;
clc;
close all;

% Load experimental results
D = load('simulation_data.mat');
B = load('polynomial_results.mat');
P = load('pce_results.mat');
G = load('gp_results.mat');
S = load('sensitivity_results.mat');
U = load('uncertainty_results.mat');

% Create output directory
if ~exist('figures','dir')
    mkdir('figures');
end

% Consistent visual styling
set(groot,'defaultAxesFontName','Arial');
set(groot,'defaultAxesFontSize',11);
set(groot,'defaultLineLineWidth',1.8);
set(groot,'defaultFigureColor','w');

colors = [0.40 0.45 0.55;
          0.15 0.40 0.75;
          0.05 0.55 0.45];

names = {'Polynomial Regression','PCE','GPR'};

predictions = [B.y_pred_poly, ...
               P.y_pred_pce, ...
               G.y_pred_gp];

%% Figure 1: Predicted versus reference

f = figure('Position',[100 100 1200 420]);

tiledlayout(1,3,'TileSpacing','compact');

limits = [min([D.y_test; predictions(:)]), ...
          max([D.y_test; predictions(:)])];

for i = 1:3

    nexttile;

    scatter(D.y_test,predictions(:,i), ...
        10,colors(i,:),'filled', ...
        'MarkerFaceAlpha',0.35);

    hold on;

    plot(limits,limits,'k--');

    xlim(limits);
    ylim(limits);

    axis square;
    grid on;

    xlabel('Reference output');
    ylabel('Predicted output');
    title(names{i});

end

sgtitle('Out-of-Sample Prediction Accuracy');

save_figure(f,'01_prediction_accuracy');

%% Figure 2: Performance comparison

f = figure('Position',[100 100 1200 400]);

tiledlayout(1,3,'TileSpacing','compact');

metrics = [B.rmse P.rmse G.rmse;
           B.mae  P.mae  G.mae;
           B.r2   P.r2   G.r2];

metric_names = {'RMSE','MAE','R-squared'};

for i = 1:3

    nexttile;

    h = bar(metrics(i,:),'FaceColor','flat');
    h.CData = colors;

    xticks(1:3);
    xticklabels({'Polynomial','PCE','GPR'});

    ylabel(metric_names{i});
    title(metric_names{i});

    grid on;

    ylim([0,1.2*max(metrics(i,:))]);

    for j = 1:3
        text(j,metrics(i,j), ...
            sprintf('%.4f',metrics(i,j)), ...
            'HorizontalAlignment','center', ...
            'VerticalAlignment','bottom');
    end

end

sgtitle('Surrogate Model Performance');

save_figure(f,'02_model_performance');

%% Figure 3: Residual distributions

f = figure('Position',[100 100 1200 420]);

tiledlayout(1,3,'TileSpacing','compact');

residuals = D.y_test - predictions;

edges = linspace(min(residuals(:)), ...
                 max(residuals(:)),60);

for i = 1:3

    nexttile;

    histogram(residuals(:,i),edges, ...
        'Normalization','probability', ...
        'FaceColor',colors(i,:), ...
        'EdgeColor','none');

    hold on;
    xline(0,'k--');

    xlabel('Reference minus prediction');
    ylabel('Relative frequency');
    title(names{i});

    grid on;

end

sgtitle('Out-of-Sample Residual Distributions');

save_figure(f,'03_residual_distributions');

%% Figure 4: Uncertainty propagation

f = figure('Position',[100 100 900 550]);

hold on;

outputs = [U.y_mc_true, ...
           U.y_mc_poly, ...
           U.y_mc_pce, ...
           U.y_mc_gp];

density_colors = [0 0 0; colors];

for i = 1:4

    [density,xi] = ksdensity(outputs(:,i));

    plot(xi,density, ...
        'Color',density_colors(i,:));

end

xlabel('Model output');
ylabel('Estimated probability density');

title('Monte Carlo Uncertainty Propagation');

legend({'Reference','Polynomial Regression', ...
        'PCE','GPR'},'Location','best');

grid on;

save_figure(f,'04_uncertainty_propagation');

%% Figure 5: Sobol sensitivity indices

f = figure('Position',[100 100 1000 450]);

tiledlayout(1,2,'TileSpacing','compact');

nexttile;

bar([S.S_first S.S_first_true]);

xticklabels({'X1','X2','X3'});
ylabel('Sensitivity index');
title('First-Order Sobol Indices');
legend('PCE','Analytical','Location','best');

ylim([0 0.7]);
grid on;

nexttile;

bar([S.S_total S.S_total_true]);

xticklabels({'X1','X2','X3'});
ylabel('Sensitivity index');
title('Total-Order Sobol Indices');
legend('PCE','Analytical','Location','best');

ylim([0 0.7]);
grid on;

sgtitle('Global Sensitivity Analysis');

save_figure(f,'05_sobol_sensitivity');

%% Figure 6: GP prediction intervals

f = figure('Position',[100 100 1000 550]);

% Select 100 test observations
idx = 1:100;

% Sort selected observations by reference value
[actual,order] = sort(D.y_test(idx));

selected = idx(order);

mu = G.y_pred_gp(selected);
lower = G.y_interval(selected,1);
upper = G.y_interval(selected,2);

x = (1:length(selected))';

fill([x;flipud(x)], ...
     [lower;flipud(upper)], ...
     [0.15 0.40 0.75], ...
     'FaceAlpha',0.20, ...
     'EdgeColor','none');

hold on;

plot(x,mu,'b-');
plot(x,actual,'k.','MarkerSize',10);

xlabel('Test observations sorted by reference value');
ylabel('Model output');

title('Gaussian Process: 95% Prediction Intervals');

legend('95% prediction interval', ...
       'Predictive mean', ...
       'Reference output', ...
       'Location','best');

grid on;

save_figure(f,'06_gp_prediction_intervals');

fprintf('All six figures generated successfully.\n');

%% Local export function

function save_figure(fig,name)

output_dir = fullfile(pwd,'figures');

if ~isfolder(output_dir)
    mkdir(output_dir);
end

png_file = fullfile(output_dir,[name '.png']);
pdf_file = fullfile(output_dir,[name '.pdf']);

exportgraphics(fig,png_file, ...
    'Resolution',300);

exportgraphics(fig,pdf_file, ...
    'ContentType','vector');

end
