// genesis

// EXPERIMENTAL PARAMTERS

float soma_inject      =                0e-9;
float soma_injectTon   =                   0;
float soma_injectToff  =                 1.0;
float simulation_time  =                 1.0;

// PASSIVE PARAMETERS

float RM = 1.655;
float RA = 1.0;
float CM = 0.0242;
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

// channel conductance parameters - units are S/m^2
// an * indicates that a channel is actually present in that structure

float G_K1_HN4_soma     =                 600;  // *
float G_K2_HN4_soma     =                 300;  // *
float G_A_HN4_soma      =                 500;  // *
float G_Na_HN4_soma     =                   0; 
float G_h_HN4_soma      =                   0;
float G_P_HN4_soma      =                   0;
float G_CaF_HN4_soma    =                   0;
float G_CaS_HN4_soma    =                   0;

float G_K1_HN4_dendrite  =                  0;
float G_K2_HN4_dendrite  =                  0;
float G_A_HN4_dendrite   =                  0;
float G_Na_HN4_dendrite  =                  0;
float G_h_HN4_dendrite   =                  0;
float G_P_HN4_dendrite   =                  0;
float G_CaF_HN4_dendrite =                  0;  // *
float G_CaS_HN4_dendrite =                  0;  // *

float G_K1_HN4_neurite  =                 600;  // *
float G_K2_HN4_neurite  =                 300;  // *
float G_A_HN4_neurite   =                 500;  // *
float G_Na_HN4_neurite  =                2000;  // *
float G_h_HN4_neurite   =                  40;  // *
float G_P_HN4_neurite   =                  15;  // *
float G_CaF_HN4_neurite =                  94;  // *
float G_CaS_HN4_neurite =                  14;  // *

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

