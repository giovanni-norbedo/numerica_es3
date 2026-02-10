function xc = chebgausslob(a, b, m)
for k = 1:m
    xc(k) = (a+b)/2 + (b-a)/2 * cos(pi * (k-1) / (m-1));
end