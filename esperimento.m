clear all; clc;
% DEFINIZIONE DELLA FUNZIONE DI RUNGE
runge = @(x) 1 ./ (x .^ 2 + 1);

fid=fopen('errorerunge.txt','w');
fprintf(fid, 'Grado \t Err_Equi \t Err_CGL\n');

% GRADI DEL POLINOMIO DI INTERPOLAZIONE.

for n = 1:2:31

    % NODI TEST (dove valutare l'interpolante)
    s = -5:10 / (10 * n):5;

    % NODI EQUISPAZIATI. ASCISSE/ORDINATE 
    x = -5:10 ./ n:5;
    y = runge(x);

    % CALCOLO E VALUTAZIONE DELL'INTERPOLANTE
    t = interpol(x, y, s);

    % NODI Gauss-ChebyshevLobatto. ASCISSE/ORDINATE
    xgcl = chebgausslob(-5, 5, n + 1); 
    ygcl = runge(xgcl);

    % CALCOLO E VALUTAZIONE DELL'INTERPOLANTE
    tt = interpol(xgcl, ygcl, s);

    ee = norm(runge(s) - t, inf); 
    ec = norm(runge(s) - tt, inf);

    % OUTPUT A VIDEO
    fprintf('[GRADO] %3d [ERR. EQS]:%2.2e [ERR. GCL]:%2.2e\n', n, ee, ec);
    
    % OUTPUT SU FILE (Questa è la parte necessaria mancante)
    fprintf(fid, '%3d \t %2.2e \t %2.2e\n', n, ee, ec);
end 

fclose(fid);
