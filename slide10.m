a = -1;
b = 1;
m = 10; % oppure m = 20

nodi = chebgausslob(a, b, m);

figure;
plot(nodi, zeros(1, m), 'x');
title([num2str(m), ' nodi di Chebyshev-Gauss-Lobatto in [', num2str(a), ', ', num2str(b), ']']);