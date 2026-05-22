function [c] = current_soma(data);

% Takes data from my genesis files and calculates the current.

E_k = -0.070; E_Na = 0.045; E_Ca = 0.135; E_h = -0.021;
E_leak_soma = -0.0474999994;
Rm = 1203440000;

d = (data(:,2)-E_k);
c = sum((data(:,3:5).*[d d d])');
c = c' + (data(:,2)-E_leak_soma)/Rm;
