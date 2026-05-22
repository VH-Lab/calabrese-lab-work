 function varargout = odefile(t,y,flag)
 

 switch flag
 case ''                                 % Return dy/dt = f(t,y).
   varargout{1} = f(t,y);
 case 'init'                             % Return default [tspan,y0,options].
   [varargout{1:3}] = init;
 %case 'jacobian'                         % Return Jacobian matrix df/dy.
 %  varargout{1} = jacobian(t,y);
 %case 'jpattern'                         % Return sparsity pattern matrix S.
 %  varargout{1} = jpattern(t,y);
 case 'mass    '                         % Return mass matrix M(t) or M.
   varargout{1} = mass(t,y);
 %case 'events'                           % Return [value,isterminal,direction].
 %  [varargout{1:3}] = events(t,y);
 otherwise
   error(['Unknown flag ''' flag '''.']);
 end
 
 % --------------------------------------------------------------------------

 function dydt = f(t,y)
 HNglobals
 dydt = [  -(y(1)-Eleak)/(R*C) - 1/C * (             ...
           -0.002e-9+                               ...  % injection
           I_K1(y(1),y(2),y(3))+                   ...  % K1
           I_K2(y(1),y(4))+                        ...  % K2
           I_KA(y(1),y(5),y(6))+                   ...  % KA
           I_Na(y(1),y(7),y(8)));                  ...  % Na,  1 = V
           (minf_K1_m(y(1))-y(2))/tau_K1_m(y(1));  ...  %      2 = minf_K1_m
           (minf_K1_h(y(1))-y(3))/tau_K1_h(y(1));  ...  %      3 = minf_K1_h
           (minf_K2_m(y(1))-y(4))/tau_K2_m(y(1));  ...  %      4 = minf_K2_m
           (minf_KA_m(y(1))-y(5))/tau_KA_m(y(1));  ...  %      5 = minf_KA_m
           (minf_KA_h(y(1))-y(6))/tau_KA_h(y(1));  ...  %      6 = minf_Ka_h
           (minf_Na_m(y(1))-y(7))/tau_Na_m(y(1));  ...  %      7 = minf_Na_m
           (minf_Na_h(y(1))-y(8))/tau_Na_h(y(1));  ...  %      8 = minf_Na_h
        ];
 
 % --------------------------------------------------------------------------
 
 function [tspan,y0,options] = init
 tspan = [ 0 5];
 y0 = [ -0.050; 0; 0; 0; 0; 0; 0; 0; ];
 options = odeset('AbsTol',1e-8*ones(1,8));
 %options = < Insert options = odeset(...) or [] here. >;
 
 % --------------------------------------------------------------------------
 
 %function dfdy = jacobian(t,y,p1,p2)
 %dfdy = < Insert Jacobian matrix here. >;
 
 % --------------------------------------------------------------------------
 
 %function S = jpattern(t,y,p1,p2)
 %S = < Insert Jacobian matrix sparsity pattern here. >;
 
 % --------------------------------------------------------------------------
 
 %function M = mass(t,y,p1,p2)
 %M = zeros( ;
 
 % --------------------------------------------------------------------------
 
 %function [value,isterminal,direction] = events(t,y,p1,p2)
 %value = < Insert event function vector here. >
 %isterminal = < Insert logical ISTERMINAL vector here.>;
 %direction = < Insert DIRECTION vector here.>;


function tau = tau_K1_m(V)
   HNglobals
   tau = 0.001 + 0.011/(1+exp(150*(V+K_shft(1)+0.006)));

function minf = minf_K1_m(V)
   HNglobals
   minf = 0 + 1/(1+exp(-143*(V+K_shft(2)+0.011)));

function tau = tau_K1_h(V)
   HNglobals
   tau = 0.500 + 0.200/(1+exp(-143*(V+K_shft(3)+0.003)));

function minf = minf_K1_h(V)
   HNglobals
   minf = 0 + 1/(1+exp(111*(V+K_shft(4)+0.018)));

function tau = tau_K2_m(V)
   HNglobals
   tau = 0.050 + 0.045/(1+exp(100*(V+K_shft(5)+0.050)));

function minf = minf_K2_m(V)
   HNglobals
   minf = 0 + 1 /(1+exp(-083*(V+K_shft(6)+0.010)));

function tau = tau_KA_m(V)
   HNglobals
   tau = 0.005 + 0.011/(1+exp(200*(V+K_shft(7)+0.020)));

function minf = minf_KA_m(V)
   HNglobals
   minf = 0 + 1 / (1+exp(-130*(V+K_shft(8)+0.034)));

function tau = tau_KA_h(V)
   HNglobals
   tau = 0.014 + 0.015/(1+exp(-220*(V+K_shft(9)+0.021)));

function minf = minf_KA_h(V)
   HNglobals
   minf = 0 + 1 / (1 + exp(160*(V+K_shft(10)+0.053)));

function tau = tau_Na_m(V)
   HNglobals
   tau = Na_tau_m_1 + Na_tau_m_2 / (1 + exp(Na_tau_m_slope*(V+Na_tau_m_shft)));

function minf = minf_Na_m(V)
   HNglobals
   minf = 0 + 1 / (1+exp(Na_minf_m_slope*(V+Na_minf_m_shft)));

function tau = tau_Na_h(V)
   HNglobals
   tau = Na_tau_h_1 + Na_tau_h_2 / (1 + exp(Na_tau_h_slope*(V+Na_tau_h_shft)));

function minf = minf_Na_h(V)
   HNglobals
   minf = 0 + 1 / (1 + exp(Na_minf_h_slope*(V+Na_minf_h_shft)));

function I = I_K1(V,m,h)
 HNglobals
   I = gmaxK1 * m * m * h * (V - EK);

function I = I_K2(V,m)
 HNglobals
   I = gmaxK2 * m * m * (V - EK);

function I = I_KA(V,m,h)
 HNglobals
   I = gmaxKA * m * m * h * (V - EK);

function I = I_Na(V,m,h)
 HNglobals
   I = gmaxNa * m * m * m * h * (V - ENa);


