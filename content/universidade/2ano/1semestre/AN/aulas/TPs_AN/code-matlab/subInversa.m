function b=subInversa(U,b) 
%subInversa resolução de sistema triangular superior por substituição inversa.
%
% b=subInversa(U,b) Resolução do sistema Ux=b, onde U é uma matriz
%                   triangular superior, por substituição inversa.
%
% INPUT:
%    U: matriz quadrada, triangular superior, sem elementos
%       nulos na diagonal (matriz do sistema)
%    b: vetor coluna (vetor dos termos independentes)
%
% OUPUT:
%    b: solução do sistema Ux=b

%------------------------------------------------------------------------
%             Verificações sobre as entradas
%------------------------------------------------------------------------
% Verificar se a matriz U é quadrada, triangular superior sem elementos
% nulos na diagonal e se o vetor b tem a dimensão adequada.
%
	b=b(:); 
	[m,n] = size(U); 
	if  ( m ~= n ) 
        error('A matriz do sistema não é quadrada)')
	end
	nb = length(b);    
    if (nb ~= n)
        error('O vetor do lado direito do sistema não tem a dimensão adequada')
    end
    if  ~( all(diag(U)) )
        error('A matriz do sistema tem um elemento nulo na diagonal')
    end
    if ~( isequal(tril(U,-1),zeros(n)) )
        error('a matriz do sistema não é triangular superior');
    end
%------------------------------------------------------------------------
%                    SUBSTITUIÇÃO INVERSA
%------------------------------------------------------------------------
for i = n:-1:1
    j = i+1:n;
    b(i) = (b(i)-U(i,j)*b(j))/U(i,i);
end