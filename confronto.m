n=15; % 55
a=-1;
b=1;

clf;

xgc = chebgauss(a,b,n); % calcolo dei nodi di Gauss-Chebyshev
xgcl = chebgausslob(a,b,n); %di Gauss-Chebyshev-Lobatto

plot(xgc,zeros(length(xgc),1),'ro');
hold on;
plot(xgcl,zeros(length(xgcl),1),'bx');

title('Confronto tra nodi di CG (rosso) e di GCL (blue)');
legend('Nodi GC',' Nodi GCL');

hold off;