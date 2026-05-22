// genesis

// High compacitance, low resistance

float andrew_mult = 0.5;

// EXPERIMENTAL PARAMTERS

float soma_inject      =             -1.0e-9;
float soma_injectTon   =                   0;
float soma_injectToff  =                 0.3;
float simulation_time  =                50.0;

float soma2_inject     =             -0.1e-9;
float soma_injectlength=                 2.0;

// PASSIVE PARAMETERS
float RM = 2.0e0;
float RA = 1.0;
float CM = 0.025;
float ELEAK = -0.0525;
float EREST_ACT = -0.0525;

// CHANNEL PARAMETERS:
// First, since we do not have data for sodium channel, we can edit the
// actual channel here:

float        ENa                   =         0.045

float        nashft_X              =        -.005  
float        nashft_Y              =        -.005

float        Minf_A_Na_X           =            0     
float        Minf_B_Na_X           =            1
float        Minf_C_Na_X           =         -150 
float        Minf_E_Na_X           =        -.024

float        Tau_Na_Y              =       0.0001

float        Minf_A_Na_Y           =            0     
float        Minf_B_Na_Y           =            1
float        Minf_C_Na_Y           =          500
float        Minf_E_Na_Y           =        -.025

float        Tau_A_Na_Y            =        0.004
float        Tau_B_Na_Y            =        0.006
float        Tau_C_Na_Y            =          500
float        Tau_E_Na_Y            =       -0.023

// second, since we shifted the potassium current away from experiment,
// we allow that to be changed here

float        k1shft1         =      -.000   // -.01
float        k1shft          =      -.000    // -.01
float        k2shft          =      -.000    // -.01
float        ashft           =      -.000    // -.01


// channel conductance parameters - units are S/m^2
// an * indicates that a channel is actually present in that structure

float G_K1_HN4_soma     =        {andrew_mult}*100;  // *
float G_K2_HN4_soma     =        {andrew_mult}* 80;  // *
float G_A_HN4_soma      =        {andrew_mult}* 80;  // *
float G_Na_HN4_soma     =                        0; 
float G_h_HN4_soma      =                        0;
float G_P_HN4_soma      =                        0;
float G_CaF_HN4_soma    =                        0;
float G_CaS_HN4_soma    =                        0;

float G_K1_HN4_dendrite  =                       0;
float G_K2_HN4_dendrite  =                       0;
float G_A_HN4_dendrite   =                       0;
float G_Na_HN4_dendrite  =                       0;
float G_h_HN4_dendrite   =                       0;
float G_P_HN4_dendrite   =                       0;
float G_CaF_HN4_dendrite =                       0;  // *
float G_CaS_HN4_dendrite =                       0;  // *

float G_K1_HN4_neurite  =        {andrew_mult}*100;  // *
float G_K2_HN4_neurite  =        {andrew_mult}* 80;  // *
float G_A_HN4_neurite   =        {andrew_mult}* 80;  // *
float G_Na_HN4_neurite  =        {andrew_mult}*800;  // *
float G_h_HN4_neurite   =        {andrew_mult}*  4;  // *
float G_P_HN4_neurite   =        {andrew_mult}*  7;  // *  7
float G_CaF_HN4_neurite =        {andrew_mult}* 10;  // *
float G_CaS_HN4_neurite =        {andrew_mult}*6.4;  // *

float G_K1_HN4_neurax1  =       {G_K1_HN4_neurite};  // *
float G_K2_HN4_neurax1  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax1   =        {G_A_HN4_neurite};  // *
float G_Na_HN4_neurax1  =       {G_Na_HN4_neurite};  // *
float G_h_HN4_neurax1   =  3*{G_h_HN4_neurite}/4.0;  // *
float G_P_HN4_neurax1   =  3*{G_P_HN4_neurite}/4.0;  // *
float G_CaF_HN4_neurax1 =3*{G_CaF_HN4_neurite}/4.0;  // *
float G_CaS_HN4_neurax1 =3*{G_CaS_HN4_neurite}/4.0;  // *

float G_K1_HN4_neurax2  =       {G_K1_HN4_neurite};  // *
float G_K2_HN4_neurax2  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax2   =        {G_A_HN4_neurite};  // *
float G_Na_HN4_neurax2  =       {G_Na_HN4_neurite};  // *
float G_h_HN4_neurax2   =  2*{G_h_HN4_neurite}/4.0;  // *
float G_P_HN4_neurax2   =  2*{G_P_HN4_neurite}/4.0;  // *
float G_CaF_HN4_neurax2 =2*{G_CaF_HN4_neurite}/4.0;  // *
float G_CaS_HN4_neurax2 =2*{G_CaS_HN4_neurite}/4.0;  // *

float G_K1_HN4_neurax3  =       {G_K1_HN4_neurite};  // *
float G_K2_HN4_neurax3  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax3   =        {G_A_HN4_neurite};  // *
float G_Na_HN4_neurax3  =       {G_Na_HN4_neurite};  // *
float G_h_HN4_neurax3   =  1*{G_h_HN4_neurite}/4.0;  // *
float G_P_HN4_neurax3   =  1*{G_P_HN4_neurite}/4.0;  // *
float G_CaF_HN4_neurax3 =1*{G_CaF_HN4_neurite}/4.0;  // *
float G_CaS_HN4_neurax3 =1*{G_CaS_HN4_neurite}/4.0;  // *

float G_K1_HN4_axon     =       {G_K1_HN4_neurite};  // *
float G_K2_HN4_axon     =       {G_K2_HN4_neurite};  // *
float G_A_HN4_axon      =        {G_A_HN4_neurite};  // *
float G_Na_HN4_axon     =       {G_Na_HN4_neurite};  // *
float G_h_HN4_axon      =                        0;
float G_P_HN4_axon      =                        0;
float G_CaF_HN4_axon    =                        0;
float G_CaS_HN4_axon    =                        0;
