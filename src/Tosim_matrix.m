function S = Tosim_matrix(NetM, beta)
    degree = sum(NetM, 2);
    L = diag(degree) - NetM;
    N = expm(-beta * L);
    dd = diag(N);
    dd_sqrt = sqrt(dd);
    S = N ./ (dd_sqrt * dd_sqrt');
end