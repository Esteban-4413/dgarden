A = [-1 2; -3 5] %[output:516ab6b6]

[norm(A) norm(A,2) norm(A, 1) norm(A, inf)] %[output:4d582f19]

sqrt(eig(A* A)) %[output:5d0e86ac]
%[text] 
%[text] # Exercícios Sistemas
%[text] Ex 9
A = [1 2; 3 7] %[output:1e1954a4]

cond(A, 1) %[output:67d27c89]
cond(A, "inf") %[output:31b49f10]
1/rcond(A) %[output:3d3633c4]
%%
%[text] Ex 11
A=@(alfa) [2 -1; -1 0.5+alfa] %[output:454ec46a]
A(1) %[output:20b1adf4]

for alfa=10.^(0:-1:-3) %[output:group:0620147a]
    cond(A(alfa), "inf") %[output:4438aa7b] %[output:1b978b2d] %[output:70c3f571] %[output:888a99b0]
end %[output:group:0620147a]

b = [1;1];
x = A(0.001)\b %[output:9b35ae38]
xtil= A(-0.001)\b %[output:503c92f5]
norm(x-xtil,inf) %[output:6a8d1156]
A(0.001)-A(-0.001) %[output:17f05bff]
%%
%[text] Ex 12
help gallery %[output:93e50428]
A=gallery('frank', 8) %[output:1376348d]
% edit hilb
% edit eig
b = ones(8, 1);
btil = b; btil(3)=1.01;
x = A\b %[output:4b85bbb7]
format short g
xtil=A\btil %[output:6bbba7d0]
pertutbacao=norm(b-btil,inf)/norm(b, inf) %[output:964b136d]
erroR=norm(x-xtil,inf)/norm(x,inf) %[output:670ba4f3]
cond(A,"inf") %[output:8cc69ed6]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:516ab6b6]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"A","rows":2,"type":"double","value":[["-1","2"],["-3","5"]]}}
%---
%[output:4d582f19]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"ans","rows":1,"type":"double","value":[["6.2429","6.2429","7.0000","8.0000"]]}}
%---
%[output:5d0e86ac]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"ans","rows":2,"type":"double","value":[["0.2679"],["3.7321"]]}}
%---
%[output:1e1954a4]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"A","rows":2,"type":"double","value":[["1","2"],["3","7"]]}}
%---
%[output:67d27c89]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"90.0000"}}
%---
%[output:31b49f10]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"90.0000"}}
%---
%[output:3d3633c4]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"90.0000"}}
%---
%[output:454ec46a]
%   data: {"dataType":"textualVariable","outputData":{"header":"function_handle with value:","name":"A","value":"    @(alfa)[2,-1;-1,0.5+alfa]\n"}}
%---
%[output:20b1adf4]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"ans","rows":2,"type":"double","value":[["2.0000","-1.0000"],["-1.0000","1.5000"]]}}
%---
%[output:4438aa7b]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"4.5000"}}
%---
%[output:1b978b2d]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"45.0000"}}
%---
%[output:70c3f571]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"450.0000"}}
%---
%[output:888a99b0]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"4.5000e+03"}}
%---
%[output:9b35ae38]
%   data: {"dataType":"matrix","outputData":{"columns":1,"exponent":"3","name":"x","rows":2,"type":"double","value":[["0.7505"],["1.5000"]]}}
%---
%[output:503c92f5]
%   data: {"dataType":"matrix","outputData":{"columns":1,"exponent":"3","name":"xtil","rows":2,"type":"double","value":[["-0.7495"],["-1.5000"]]}}
%---
%[output:6a8d1156]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"3.0000e+03"}}
%---
%[output:17f05bff]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"ans","rows":2,"type":"double","value":[["0","0"],["0","0.0020"]]}}
%---
%[output:93e50428]
%   data: {"dataType":"text","outputData":{"text":" <strong>gallery<\/strong> - Test matrices\n\n    <strong>Syntax<\/strong>\n      [A1,A2,...,Am] = gallery(matrixname,P1,P2,...,Pn)\n      [A1,A2,...,Am] = gallery(matrixname,P1,P2,...,Pn,typename)\n      A = gallery(3)\n      A = gallery(5)\n\n    <strong>Input Arguments<\/strong>\n      <a href=\"matlab:web \/Applications\/MATLAB_R2026b.app\/help\/matlab\/ref\/gallery.html#mw_56263992-c50b-48ad-b8bd-d842618dd775\">matrixname<\/a> - Name of matrix family\n        \"binomial\" | \"cauchy\" | \"chebspec\" | \"chebvand\" | \"chow\" |\n        \"circul\" | \"clement\" | ...\n      <a href=\"matlab:web \/Applications\/MATLAB_R2026b.app\/help\/matlab\/ref\/gallery.html#mw_a96a5112-0ca0-459b-8a23-a4c7ff92384b\">P1,P2,...,Pn<\/a> - Input parameters\n        scalars | vectors | matrices\n      <a href=\"matlab:web \/Applications\/MATLAB_R2026b.app\/help\/matlab\/ref\/gallery.html#mw_2d858e3d-6d81-4d17-9d37-ffc34b1dcc6e\">typename<\/a> - Data type of generated test matrices\n        character vector | string scalar\n\n    <strong>Output Arguments<\/strong>\n      <a href=\"matlab:web \/Applications\/MATLAB_R2026b.app\/help\/matlab\/ref\/gallery.html#mw_ab475510-9ee0-4828-8b4a-f05a98a76b6c\">A1,A2,...,Am<\/a> - Output coefficients, vectors, matrices, or multidimensional arrays\n        scalars | vectors | matrices | multidimensional arrays\n      <a href=\"matlab:web \/Applications\/MATLAB_R2026b.app\/help\/matlab\/ref\/gallery.html#mw_842057b6-37d9-49b5-a0e0-5e2b9b9388d0\">A<\/a> - Output matrix or multidimensional array\n        matrix | multidimensional array\n\n    <strong>Examples<\/strong>\n      <a href=\"matlab:openExample('matlab\/DisplayImageOfMatrixElementsExample')\">Display Matrix Elements as Scaled Colors<\/a>\n      <a href=\"matlab:openExample('matlab\/IntegerMatricesWithIntegerInversesExample')\">Integer Matrices with Integer Inverses<\/a>\n      <a href=\"matlab:openExample('matlab\/HouseholderTransformationToComputeQRDecompositionExample')\">Householder Transformation to Compute QR Decomposition<\/a>\n      <a href=\"matlab:openExample('matlab\/DistributionOfEigenvaluesInComplexPlaneExample')\">Distribution of Eigenvalues in Complex Plane<\/a>\n      <a href=\"matlab:openExample('matlab\/PerturbationToEigenvaluesOfBadlyConditionedMatrixExample')\">Perturbation Effect on Eigenvalues of a Matrix<\/a>\n      <a href=\"matlab:openExample('matlab\/MatrixWithInterestingEigenvalueProblemExample')\">Eigenvalues That Are Sensitive to Round-off Errors<\/a>\n\n    <strong>See also<\/strong> <a href=\"matlab:help compan -displayBanner\">compan<\/a>, <a href=\"matlab:help hadamard -displayBanner\">hadamard<\/a>, <a href=\"matlab:help hankel -displayBanner\">hankel<\/a>, <a href=\"matlab:help hilb -displayBanner\">hilb<\/a>, <a href=\"matlab:help magic -displayBanner\">magic<\/a>, <a href=\"matlab:help pascal -displayBanner\">pascal<\/a>, <a href=\"matlab:help rosser -displayBanner\">rosser<\/a>,\n      <a href=\"matlab:help toeplitz -displayBanner\">toeplitz<\/a>, <a href=\"matlab:help vander -displayBanner\">vander<\/a>, <a href=\"matlab:help wilkinson -displayBanner\">wilkinson<\/a>\n\n    Introduced in MATLAB before R2006a\n    <a href=\"matlab:doc gallery\">Documentation for gallery<\/a>\n\n","truncated":false}}
%---
%[output:1376348d]
%   data: {"dataType":"matrix","outputData":{"columns":8,"name":"A","rows":8,"type":"double","value":[["8","7","6","5","4","3","2","1"],["7","7","6","5","4","3","2","1"],["0","6","6","5","4","3","2","1"],["0","0","5","5","4","3","2","1"],["0","0","0","4","4","3","2","1"],["0","0","0","0","3","3","2","1"],["0","0","0","0","0","2","2","1"],["0","0","0","0","0","0","1","1"]]}}
%---
%[output:4b85bbb7]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"x","rows":8,"type":"double","value":[["0"],["0"],["0"],["0"],["0"],["0"],["0"],["1"]]}}
%---
%[output:6bbba7d0]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"xtil","rows":8,"type":"double","value":[["-9.3675e-17"],["-0.01"],["0.07"],["-0.35"],["1.4"],["-4.2"],["8.4"],["-7.4"]]}}
%---
%[output:964b136d]
%   data: {"dataType":"textualVariable","outputData":{"name":"pertutbacao","value":"         0.01\n"}}
%---
%[output:670ba4f3]
%   data: {"dataType":"textualVariable","outputData":{"name":"erroR","value":"          8.4\n"}}
%---
%[output:8cc69ed6]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"   4.2577e+05\n"}}
%---
