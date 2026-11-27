function P = legendre_basis(z, degree)
% Generate orthonormal Legendre polynomials
% for uniformly distributed inputs on [-1,1].

z = z(:);

P = zeros(length(z), degree+1);

P(:,1) = 1;

if degree >= 1
    P(:,2) = z;
end

for n = 1:degree-1
    P(:,n+2) = ((2*n+1)*z.*P(:,n+1) ...
        - n*P(:,n))/(n+1);
end

% Normalize the polynomial basis
for n = 0:degree
    P(:,n+1) = sqrt(2*n+1)*P(:,n+1);
end

end
