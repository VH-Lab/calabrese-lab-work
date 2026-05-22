
HNglobals

    K_shft = [ 0 0 0 0 0 0 0 0 0 0 ];
    dia = 1.5e-6;
    len = 1.5e-5;
    EK = -0.070;


    gmaxK1 = 50 * pi * dia * len;
    gmaxK2 = 20 * pi * dia * len;
    gmaxKA = 20 * pi * dia * len;
    gmaxNa = 100* pi * dia * len;
    
    R = 2.0 / (pi * dia * len); 
    C = 0.01 * pi * dia * len;
    ENa = +0.045; Eleak = -0.055;

    Na_minf_m_slope = -150;
    Na_minf_m_shft = -0.030;
    Na_tau_m_1 = 0.0001;
    Na_tau_m_2 = 0.0004;
    Na_tau_m_slope = 150;
    Na_tau_m_shft = -0.030;

    Na_minf_h_slope = 500;
    Na_minf_h_shft = -0.030;
    Na_tau_h_1 = 0.0005;
    Na_tau_h_2 = 0.002;
    Na_tau_h_slope = 500;
    Na_tau_h_shft = -0.060;
