clear;
clc;

fprintf('Running numerical validation tests...\n\n');

%% Test 1: Ishigami function at known inputs

X = [0 0 0;
     pi/2 pi/2 0;
     -pi/2 0 0];

expected = [0; 8; -1];

assert(max(abs(ishigami(X)-expected)) < 1e-10);

fprintf('PASS: Ishigami function\n');

%% Test 2: Polynomial basis dimensions

X = zeros(10,3);

Phi = polynomial_basis(X);

assert(isequal(size(Phi),[10 10]));

fprintf('PASS: Polynomial basis dimensions\n');

%% Test 3: Legendre polynomial values

P = legendre_basis(0,3);

expected = [1 0 -sqrt(5)/2 0];

assert(max(abs(P-expected)) < 1e-10);

fprintf('PASS: Legendre polynomial values\n');

%% Test 4: Legendre basis orthonormality

z = linspace(-1,1,10001)';

P = legendre_basis(z,5);

Gram = zeros(6,6);

for i = 1:6
    for j = 1:6
        Gram(i,j) = trapz(z,P(:,i).*P(:,j))/2;
    end
end

assert(max(abs(Gram-eye(6)),[],'all') < 1e-5);

fprintf('PASS: Legendre basis orthonormality\n');

%% Test 5: PCE basis dimensions

[Psi,alpha] = pce_basis(X,5);

assert(isequal(size(Psi),[10 56]));
assert(isequal(size(alpha),[56 3]));

fprintf('PASS: PCE basis dimensions\n');

%% Test 6: Total-degree truncation

assert(all(sum(alpha,2) <= 5));
assert(size(unique(alpha,'rows'),1) == 56);
assert(all(alpha(1,:) == 0));

fprintf('PASS: PCE multi-index construction\n');

%% Test 7: Training and testing data

D = load('simulation_data.mat');

assert(isequal(size(D.X_train),[200 3]));
assert(isequal(size(D.X_test),[2000 3]));

assert(all(abs(D.X_train(:)) <= pi));
assert(all(abs(D.X_test(:)) <= pi));

assert(isempty(intersect( ...
    D.X_train,D.X_test,'rows')));

fprintf('PASS: Simulation data integrity\n');

%% Test 8: Prediction integrity

B = load('polynomial_results.mat');
P = load('pce_results.mat');
G = load('gp_results.mat');

Y = [B.y_pred_poly, ...
     P.y_pred_pce, ...
     G.y_pred_gp];

assert(isequal(size(Y),[2000 3]));
assert(all(isfinite(Y(:))));

fprintf('PASS: Model prediction integrity\n');

%% Test 9: Sobol index consistency

S = load('sensitivity_results.mat');

assert(all(S.S_first >= 0));
assert(all(S.S_total <= 1+1e-10));
assert(all(S.S_total >= S.S_first-1e-10));

assert(sum(S.S_first) <= 1+1e-10);
assert(sum(S.S_total) >= 1-1e-10);

fprintf('PASS: Sobol index consistency\n');

%% Test 10: Gaussian Process uncertainty

assert(all(isfinite(G.y_std)));
assert(all(G.y_std >= 0));

assert(all(G.y_interval(:,1) <= G.y_pred_gp));
assert(all(G.y_interval(:,2) >= G.y_pred_gp));

fprintf('PASS: GP prediction interval consistency\n');

%% Final summary

fprintf('\nAll 10 numerical tests passed.\n');
