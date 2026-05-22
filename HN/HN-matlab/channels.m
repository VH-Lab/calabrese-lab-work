

function tau = tau_K1_m(V)
   tau = 0.001 + 0.011/(1+exp(150*(V+K_shft(1)+0.006)));
end

function minf = minf_K1_m(V)
   minf = 0 + 1/(1+exp(-143*(V+K_shft(2)+0.011)));
end

function tau = tau_K1_h(V)
   tau = 0.500 + 0.200/(1+exp(-143*(V+K_shft(3)+0.003)));
end

function minf = minf_K1_h(V)
   minf = 0 + 1/(1+exp(111*(V+K_shft(4)+0.018)));
end

function tau = tau_K2_m(V)
   tau = 0.050 + 0.045/(1+exp(100*(V+K_shft(5)+0.050)));
end

function minf = minf_K2_m(V)
   minf = 0 + 1 /(1+exp(-083*(V+K_shft(6)+0.010)));
end

function tau = tau_KA_m(V)
   tau = 0.005 + 0.011/(1+exp(200*(V+K_shft(7)+0.020)));
end

function minf = minf_KA_m(V)
   minf = 0 + 1 / (1+exp(-130*(V+K_shft(8)+0.034)));
end

function tau = tau_KA_h(V)
   tau = 0.014 + 0.015/(1+exp(-220*(V+K_shft(9)+0.021)));
end

function minf = minf_KA_h(V)
   minf = 0 + 1 / (1 + exp(160*(V+K_shft(10)+0.053)));
end

function tau = tau_Na_m(V)
   tau = Na_tau_m_1 + Na_tau_m_2 / (1 + exp(Na_tau_m_slope*(V+Na_tau_m_shft)));
end

function minf = minf_Na_m(V)
   minf = 0 + 1 / (1+exp(Na_minf_m_slope*(V+Na_minf_m_shft)));
end

function tau = tau_Na_h(V)
   tau = Na_tau_h_1 + Na_tau_h_2 / (1 + exp(Na_tau_h_slope*(V+Na_tau_h_shft)));
end

function minf = minf_Na_h(V)
   minf = 0 + 1 / (1 + exp(Na_minf_h_slope*(V+Na_minf_h_shft)));
end

function I = I_K1(V,m,h)
   I = gmaxK1 * m * m * h * (V - EK);
end

function I = I_K2(V,m)
   I = gmaxK2 * m * m * (V - EK);
end

function I = I_KA(V,m,h)
   I = gmaxKA * m * m * h * (V - EK);
end

function I = I_Na(V,m,h)
   I = gmaxNa * m * m * m * h * (V - ENa);
end

