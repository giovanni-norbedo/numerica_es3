function xc = chebgauss(a, b, m)
for k = 1:m
    xc(k) = (a + b)/2 + (b - a)/2 * cos((2*k - 1)/(2*m) * pi);
end