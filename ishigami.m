function y = ishigami(X)
% ISHIGAMI evaluates the nonlinear Ishigami benchmark function.
% X is an N-by-3 matrix of input variables.
% y is an N-by-1 vector of function evaluations.

a = 7;
b = 0.1;

x1 = X(:,1);
x2 = X(:,2);
x3 = X(:,3);

y = sin(x1) + a*sin(x2).^2 ...
    + b*x3.^4.*sin(x1);

end
