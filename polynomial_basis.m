function Phi = polynomial_basis(X)
% Construct a second-degree polynomial design matrix.

x1 = X(:,1);
x2 = X(:,2);
x3 = X(:,3);

Phi = [ones(size(X,1),1), ...
    x1, x2, x3, ...
    x1.^2, x2.^2, x3.^2, ...
    x1.*x2, x1.*x3, x2.*x3];

end
