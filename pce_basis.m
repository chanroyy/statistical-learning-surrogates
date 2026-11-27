function [Psi, alpha] = pce_basis(X, degree)
% Construct a multivariate orthonormal PCE basis
% using total-degree truncation.

% Transform inputs from [-pi,pi] to [-1,1]
Z = X/pi;

% Univariate Legendre bases
P1 = legendre_basis(Z(:,1), degree);
P2 = legendre_basis(Z(:,2), degree);
P3 = legendre_basis(Z(:,3), degree);

% Generate multi-indices
alpha = [];

for i = 0:degree
    for j = 0:degree
        for k = 0:degree

            if i+j+k <= degree
                alpha = [alpha; i,j,k];
            end

        end
    end
end

% Construct multivariate basis
n = size(X,1);
m = size(alpha,1);

Psi = zeros(n,m);

for q = 1:m

    Psi(:,q) = ...
        P1(:,alpha(q,1)+1) .* ...
        P2(:,alpha(q,2)+1) .* ...
        P3(:,alpha(q,3)+1);

end

end