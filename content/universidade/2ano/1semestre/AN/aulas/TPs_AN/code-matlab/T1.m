A = [-1 1 6 -5; 1 5 -5 7; 0 6 4 1; 2 16 -3 18] %[output:79d77b88]
det(A) %[output:33433d45]
%[text] 

for k=1:3 %[output:group:6721a44c]
    submatrizes = A(1:k, 1:k) %[output:023910f4] %[output:74e4e89b] %[output:7197a390]
    det(submatrizes) %[output:5bac2e8c] %[output:86bb13d0] %[output:6f3d3c91]
end %[output:group:6721a44c]
%[text] 
U = [-1 1 6 -5; 0 6 1 2; 0 0 3 -1; 0 0 0 4] %[output:7e458bce]
L= [1 0 0 0; -1 1 0 0; 0 1 1 0; -2 3 2 1] %[output:4ced8bb4]
b=[-8 4 -5 6]' %[output:2e02ba78]
% y = subdireta(L, b)
% x = subInversa(U, y)
%[text] 
A\b  %[output:0c419e26]
%[text] 
[LL UU] = lu(A) %[output:6001d009] %[output:1e81b99b]
U  %[output:6dc4f721]
L %[output:8b338b28]
[LL UU P]=lu(A) %[output:5c26e720] %[output:753e89fd] %[output:05f59dfb]
%[text] 
b = [1.25 -3.25 0 -6.5]' %[output:76a0cfaf]
% y = subDireta(LL, P*b)
% x=subInversa(UU,y)
A\b %[output:0515569b]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:79d77b88]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"A","rows":4,"type":"double","value":[["-1","1","6","-5"],["1","5","-5","7"],["0","6","4","1"],["2","16","-3","18"]]}}
%---
%[output:33433d45]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"-72"}}
%---
%[output:023910f4]
%   data: {"dataType":"textualVariable","outputData":{"name":"submatrizes","value":"-1"}}
%---
%[output:5bac2e8c]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"-1"}}
%---
%[output:74e4e89b]
%   data: {"dataType":"matrix","outputData":{"columns":2,"name":"submatrizes","rows":2,"type":"double","value":[["-1","1"],["1","5"]]}}
%---
%[output:86bb13d0]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"-6"}}
%---
%[output:7197a390]
%   data: {"dataType":"matrix","outputData":{"columns":3,"name":"submatrizes","rows":3,"type":"double","value":[["-1","1","6"],["1","5","-5"],["0","6","4"]]}}
%---
%[output:6f3d3c91]
%   data: {"dataType":"textualVariable","outputData":{"name":"ans","value":"-18"}}
%---
%[output:7e458bce]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"U","rows":4,"type":"double","value":[["-1","1","6","-5"],["0","6","1","2"],["0","0","3","-1"],["0","0","0","4"]]}}
%---
%[output:4ced8bb4]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"L","rows":4,"type":"double","value":[["1","0","0","0"],["-1","1","0","0"],["0","1","1","0"],["-2","3","2","1"]]}}
%---
%[output:2e02ba78]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"b","rows":4,"type":"double","value":[["-8"],["4"],["-5"],["6"]]}}
%---
%[output:0c419e26]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"ans","rows":4,"type":"double","value":[["2.0000"],["-1.0000"],["-0.0000"],["1.0000"]]}}
%---
%[output:6001d009]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"LL","rows":4,"type":"double","value":[["-0.5000","1.0000","0","0"],["0.5000","-0.3333","1.0000","0"],["0","0.6667","-0.5000","1.0000"],["1.0000","0","0","0"]]}}
%---
%[output:1e81b99b]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"UU","rows":4,"type":"double","value":[["2.0000","16.0000","-3.0000","18.0000"],["0","9.0000","4.5000","4.0000"],["0","0","-2.0000","-0.6667"],["0","0","0","-2.0000"]]}}
%---
%[output:6dc4f721]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"U","rows":4,"type":"double","value":[["-1","1","6","-5"],["0","6","1","2"],["0","0","3","-1"],["0","0","0","4"]]}}
%---
%[output:8b338b28]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"L","rows":4,"type":"double","value":[["1","0","0","0"],["-1","1","0","0"],["0","1","1","0"],["-2","3","2","1"]]}}
%---
%[output:5c26e720]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"LL","rows":4,"type":"double","value":[["1.0000","0","0","0"],["-0.5000","1.0000","0","0"],["0.5000","-0.3333","1.0000","0"],["0","0.6667","-0.5000","1.0000"]]}}
%---
%[output:753e89fd]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"UU","rows":4,"type":"double","value":[["2.0000","16.0000","-3.0000","18.0000"],["0","9.0000","4.5000","4.0000"],["0","0","-2.0000","-0.6667"],["0","0","0","-2.0000"]]}}
%---
%[output:05f59dfb]
%   data: {"dataType":"matrix","outputData":{"columns":4,"name":"P","rows":4,"type":"double","value":[["0","0","0","1"],["1","0","0","0"],["0","1","0","0"],["0","0","1","0"]]}}
%---
%[output:76a0cfaf]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"b","rows":4,"type":"double","value":[["1.2500"],["-3.2500"],["0"],["-6.5000"]]}}
%---
%[output:0515569b]
%   data: {"dataType":"matrix","outputData":{"columns":1,"name":"ans","rows":4,"type":"double","value":[["4.0000"],["-0.2500"],["0.5000"],["-0.5000"]]}}
%---
