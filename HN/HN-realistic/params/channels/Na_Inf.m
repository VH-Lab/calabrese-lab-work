function [NA_INF] = Na_Inf(X)

 %//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint

A = 0;
B = 1;
C = 500;
Shift = -0.005;
E = -.025;
 
tmp =C*((-.100+.0015*X)-Shift-E);
NA_INF = A+B./(1+exp(tmp));

