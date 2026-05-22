// genesis

// High compacitance, low resistance
//
// Purpose:  Voltage clamp step to test input resistance, e_leak

float andrew_mult = 0.5;

str filenm = "data/fullAY";
str parfilenm = {filenm} @ ".params"

// EXPERIMENTAL PARAMTERS

// control what we do and how we do it

int usegraphics              =              0;
int writeoutput              =              1;

int voltage_clamp_prep       =              0;
  float vc1_Ton              =                            4.0;
  float vc1_value            =                         -0.040;
  float vc2_value            =                         -0.040;
  float vc2_triamax          =                         -0.045;
  float vc2_steptime         =                              2;
//int tenstepinject            =              1;
  float path_injectT1        =                            0.3;
  float path_injectT2        =                             30;
  float path_injectT3        =                             10;
  float path_injectT4        =                             10;
  float path_injectT5        =                             10;
  float path_injectT6        =                             10;
  float path_injectT7        =                             10;
  float path_injectT8        =                             10;
  float path_injectT9        =                             10;
  float path_injectT10       =                             10;
  float path_inject1         =                       -0.10e-9;
  float path_inject2         =                       -0.00e-9;
  float path_inject3         =                       -0.05e-9;
  float path_inject4         =                       -0.00e-9;
  float path_inject5         =                        0.05e-9;
  float path_inject6         =                        0.10e-9;
  float path_inject7         =                        0.15e-9;
  float path_inject8         =                        0.20e-9;
  float path_inject9         =                        0.10e-9;
  float path_inject10        =                        0.00e-9;

// PASSIVE PARAMETERS
float RM = 2.0e0;
float RA = 1.0;
float CM = 0.035;
float ELEAK = -0.0525;
float EREST_ACT = -0.0525;
float ELEAK_soma = -0.0475;

float HN4_RA = RA;
float HN4_RM = RM;
float HN4_CM = CM;
float HN4_ELEAK = ELEAK;
float HN4_EREST_ACT = EREST_ACT;

float HN4_soma_ELEAK = ELEAK_soma;
float HN4_soma_EREST_ACT = EREST_ACT;



// Clock info
float dt=1e-4
float simclock = {dt}
float graphclock = {8e-4}
float dataclock = {4e-4}


// CHANNEL PARAMETERS:
// First, since we do not have data for sodium channel, we can edit the
// actual channel here:

int          use_Na_ron            =             1
int          use_Na_new            =             0

float        EREST_NA_NEW          =        -0.070

float        ENa                   =         0.045

float        nashft_X              =        -.005 // -0.005 
float        nashft_Y              =        -.005 // -0.005

float        Minf_A_Na_X           =            0     
float        Minf_B_Na_X           =            1
float        Minf_C_Na_X           =         -150 
float        Minf_E_Na_X           =        -.024

float        Tau_Na_X              =       0.0001

float        Minf_A_Na_Y           =            0 // 0
float        Minf_B_Na_Y           =            1 // 1
float        Minf_C_Na_Y           =          500 // 500
float        Minf_E_Na_Y           =        -.025 // -0.025

float        Tau_A_Na_Y            =        0.002 // 0.002
float        Tau_B_Na_Y            =        0.008 // 0.008
float        Tau_C_Na_Y            =          500 // 500
float        Tau_E_Na_Y            =       -0.023 // -0.023

float        Tau_Na_Y              =       -0.0001


// second, since we shifted the potassium current slightly away from experiment,
// we allow that to be changed here

float        k1shft1         =      -.010   // -.01
float        k1shft          =      -.010    // -.01
float        k2shft          =      -.010    // -.01
float        ashft           =      -.010    // -.01

float        EK1             =        -0.060
float        EK2             =        -0.060
float        EA              =        -0.060

// channel conductance parameters - units are S/m^2
// an * indicates that a channel is actually present in that structure

float G_K1_HN4_soma     =        {andrew_mult}* 80;  // *
float G_K2_HN4_soma     =        {andrew_mult}* 50;  // *
float G_A_HN4_soma      =        {andrew_mult}* 50;  // *
float G_Na_HN4_soma     =                        0; 
float G_h_HN4_soma      =                        0;
float G_P_HN4_soma      =                        0;
float G_CaF_HN4_soma    =                        0;
float G_CaS_HN4_soma    =                        0;

float G_K1_HN4_neurite  =        {andrew_mult}* 80;  // *
float G_K2_HN4_neurite  =        {andrew_mult}* 50;  // *
float G_A_HN4_neurite   =        {andrew_mult}* 50;  // *
float G_Na_HN4_neurite  =        {andrew_mult}*210;  // *
float G_h_HN4_neurite   =        {andrew_mult}*  6;  // *
float G_P_HN4_neurite   =        {andrew_mult}*0.6;  // *  7
float G_CaF_HN4_neurite =        {andrew_mult}*8.0;  // *
float G_CaS_HN4_neurite =        {andrew_mult}*3.2;  // *

float G_K1_HN4_dendrite  =      {G_K1_HN4_neurite};
float G_K2_HN4_dendrite  =      {G_K2_HN4_neurite};
float G_A_HN4_dendrite   =       {G_A_HN4_neurite};
float G_Na_HN4_dendrite  =                       0;
float G_h_HN4_dendrite   =                       0;
float G_P_HN4_dendrite   =       {andrew_mult}*  0; //*1.5;
float G_CaF_HN4_dendrite =       {andrew_mult}*8.0;// *
float G_CaS_HN4_dendrite =       {andrew_mult}*3.2;// *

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
