function b=metGauss(A,b)
%METGAUSS  resolução de sistema pelo método de Gauss 
%          (com escolha parcial de pivô)
%
% b=metGauss(A,b)   determina a solução de um sistema Ax=b, usando
%                   o método de eliminação Gaussiana com escolha parcial 
%                   de pivô para reduzir o sistema à forma triangular; 
%                   o sistema triangular é depois resolvido 
%                   por substituicao inversa, usando a função subInversa
%-------------------------------------------------------------------------
% NOTA:               Necessita da função subInversa
%------------------------------------------------------------------------
%
%  INPUT:
%
%    A: matriz quadrada de ordem n (matriz do sistema)
%    b: vetor coluna com n componentes (lado direito do sistema)
%                        
%   OUTPUT:
%
%    b: vetor solução do sistema
%------------------------------------------------------------------------
%             Verificações sobre as entradas
%------------------------------------------------------------------------
% Verificar se a matriz A é quadrada e se b tem a dimensão adequada
[n,m]=size(A); 
if  ( n~=m )
    error('Matriz nao é quadrada)')
end
b=b(:); % para que b fique um vetor coluna, caso entre em linha
nb = length(b);
if ( nb ~= n )
    error('O vetor b não tem a dimensão adequada')
end
%
%------------------------------------------------------------------------
%                         PROCESSO DE ELIMINACAO DE GAUSS
%------------------------------------------------------------------------
for k=1:n-1 % Contador de passo
    %---------------------------------------------------------------------
    %                      ESCOLHA PARCIAL DE PIVÔ
    %---------------------------------------------------------------------
     [~,r]=max(abs(A(k:n,k))); % Determina a linha do elemento de maior
                               % módulo (de entre os elementos situados
                               % na coluna k, das linhas k a n)
                                                       
     l=r+k-1; % É necessario acrescentar k-1 a r porque o elemento desse 
              % vetor na posição 1, por exemplo, está na linha k, etc.
                            
     A([k l],:)=A([l k],:); % Troca das linhas k e l de A

     b([k l])=b([l k]); % Troca das linhas k e l do vetor b

     if A(k,k)==0 % Se todos os elementos da coluna k (das linhas k a n) 
                  % forem nulos, A é singular e o programa interrompe.
        error('A matriz do sistema é singular')
     end
     %---------------------------------------------------------------------
     %                      ELIMINAÇÃO
     %---------------------------------------------------------------------
     A(k+1:n,k)=A(k+1:n,k)/A(k,k); % Multiplicadores para as linhas k+1 a n
 
     A(k+1:n,k+1:n)=A(k+1:n,k+1:n)-A(k+1:n,k)*A(k,k+1:n); 
 
     b(k+1:n)=b(k+1:n)-A(k+1:n,k)*b(k); 
end
if A(n,n)==0
    error('A matriz do sistema é singular')
end

%------------------------------------------------------------------------
%                         SUBSTITUIÇÃO INVERSA
%------------------------------------------------------------------------
A=triu(A); % Transformar A numa "verdadeira" triangular 
b=subInversa(A,b); % Uso da função subInversa para resolver sistema
                   % triangular superior
