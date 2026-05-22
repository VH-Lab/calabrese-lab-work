function [NaTAU] = Na_Tau(X);

 %A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint
 %    float A, B, C, E, Shift, value, tmp

A = 0.004;
B = 0.006;  % B + A = initial level, A = final level
C =  300;
Shift = -0.005;
E =  -.023;
hump_scale = 0.01;

    tmp =C*((-.100+.0015*X)-Shift-E);
    NaTAU=A+B./(1+exp(tmp))+2*hump_scale./(exp(tmp)+exp(-tmp));

