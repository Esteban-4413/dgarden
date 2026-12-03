function b=subDireta(L,b) 
%subDireta resolução de sistema triangular inferior por substituição direta.
%
% b = subDireta(L,b) Resolução do sistema Lx=b, onde  L é uma matriz 
%                    triangular inferior, por substituição direta.
%
% INPUT:
%    L: matriz quadrada, triangular inferior, sem elementos
%       nulos na diagonal (matriz do sistema)
%    b:  vetor coluna (vetor dos termos independentes)
%
% OUPUT:
%    b: vetor coluna com a solução do sistema

%------------------------------------------------------------------------
%             Verificações sobre as entradas
%------------------------------------------------------------------------
% Verificar se a matriz L é quadrada, triangular 
% sem elementos nulos na diagonal e se b tem a dimensão adequada.
%
    b=b(:); % para que b fique um vetor coluna, caso entre em linha
    [m,n] = size(L); 
    nb = length(b);
    if  ( m ~= n ) 
        error('A matriz do sistema não é quadrada)')
    end
    if ( nb ~= n )
        error('O vetor b não tem a dimensão adequada')
    end
    if  ~( all(diag(L)) )
        error('A matriz do sistema tem um elemento nulo na diagonal')
    end
    if ~( isequal(triu(L,1),zeros(n)) )
        error('a matriz do sistema não é triangular inferior');
    end
%------------------------------------------------------------------------
%                    SUBSTITUIÇÃO DIRETA
%------------------------------------------------------------------------
for i = 1:n
    j = 1:i-1;
    b(i) = (b(i)-L(i,j)*b(j))/L(i,i);
end