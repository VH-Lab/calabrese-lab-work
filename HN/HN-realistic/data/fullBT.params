// genesis

// High compacitance, low resistance
//
// Purpose:  Voltage clamp step to test input resistance, e_leak

float andrew_mult = 1;

str filenm = "data/fullBT";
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
int realistic_waveform_vclamp =             1;
int tenstepinject            =              0;
int twocells                 =              0;
  float path_injectT1        =                              0.3;
  float path_injectT2        =                             8;
  float path_injectT3        =                             5;
  float path_injectT4        =                             5;
  float path_injectT5        =                             5;
  float path_injectT6        =                             00;
  float path_injectT7        =                             00;
  float path_injectT8        =                             00;
  float path_injectT9        =                             00;
  float path_injectT10       =                             00;
  float path_inject1         =                      -0.030e-9;
  float path_inject2         =                       0.022e-9;
  float path_inject3         =                      -0.030e-9;
  float path_inject4         =                      -0.080e-9;
  float path_inject5         =                      -0.135e-9;
  float path_inject6         =                        0.10e-9;
  float path_inject7         =                        0.15e-9;
  float path_inject8         =                        0.20e-9;
  float path_inject9         =                        0.10e-9;
  float path_inject10        =                        0.00e-9;

// SAVE Parameters
int save_first_N             =               5;
int save_clock               =               2;
int twocells                 =               0;
  str comp1save              =                   "/HN4L/soma";
  str comp1dpath             =                   "/output/Lsoma";
  int comp1saveI             =                                    0;
  int comp1saveG             =                                    0;
  str comp1savefname         =                   filenm @ "-Lsoma.dat";
  str comp1Osave              =                   "/HN4R/soma";
  str comp1Odpath             =                   "/output/Rsoma";
  int comp1OsaveI             =                                    0;
  int comp1OsaveG             =                                    0;
  str comp1Osavefname         =                   filenm @ "-Rsoma.dat";
  str comp2save              =                   "/HN4L/p0b2b3b2b2b1b1b2[5]";
  str comp2dpath             =                   "/output/Ldend";
  int comp2saveI             =                                    0;
  int comp2saveG             =                                    0;
  str comp2savefname         =                   filenm @ "-Ldend.dat";
  str comp2Osave              =                   "/HN4R/p0b2b3b2b2b1b1b2[5]";
  str comp2Odpath             =                   "/output/Rdend";
  int comp2OsaveI             =                                    0;
  int comp2OsaveG             =                                    0;
  str comp2Osavefname         =                   filenm @ "-Rdend.dat";
  str comp3save              =                   "/HN4L/p0b2[0]";
  str comp3dpath             =                   "/output/Lneur";
  int comp3saveI             =                                    0;
  int comp3saveG             =                                    0;
  str comp3savefname         =                   filenm @ "-Lneur.dat";
  str comp3Osave              =                   "/HN4R/p0b2[0]";
  str comp3Odpath             =                   "/output/Rneur";
  int comp3OsaveI             =                                    0;
  int comp3OsaveG             =                                    0;
  str comp3Osavefname         =                   filenm @ "-Rneur.dat";
  str comp4save              =                   "/HN4L/p0b2b3b2b2b4b2b4b6b3b3b1b2b2b1[31]";
  str comp4dpath             =                   "/output/Laxon";
  int comp4saveI             =                                    0;
  int comp4saveG             =                                    0;
  str comp4savefname         =                   filenm @ "-Laxon.dat";
  str comp4Osave              =                   "/HN4R/p0b2b3b2b2b4b2b4b6b3b3b1b2b2b1[31]";
  str comp4Odpath             =                   "/output/Raxon";
  int comp4OsaveI             =                                    0;
  int comp4OsaveG             =                                    0;
  str comp4Osavefname         =                   filenm @ "-Raxon.dat";
  str comp5save              =                   "/HN4L/p0b2b3b2b2b1b3b2b2b1b2b2b1b1[1]";
  str comp5dpath             =                   "/output/Lsyn";
  int comp5saveI             =                                    0;
  int comp5saveG             =                                    0;
  str comp5savefname         =                   filenm @ "-Lsyn.dat";
  str comp5Osave              =                   "/HN4R/p0b2b3b2b2b1b3b2b2b1b2b2b1b1[1]";
  str comp5Odpath             =                   "/output/Rsyn";
  int comp5OsaveI             =                                    0;
  int comp5OsaveG             =                                    0;
  str comp5Osavefname         =                   filenm @ "-Rsyn.dat";



// PASSIVE PARAMETERS
float RM = 2.0e0;
float RA = 1.0;
float CM = 0.01;
float ELEAK = -0.050;
float EREST_ACT = -0.055;
float ELEAK_soma = -0.050;

float HN4_SOMA_RM = RM;
float HN4_NEURITE_RM = RM;
float HN4_DENDRITE_RM = RM;
float HN4_AXON_RM = 100*RM;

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

float        k1shft1         =      -.000   // -.01
float        k1shft          =      -.000    // -.01
float        k2shft          =      -.000    // -.01
float        ashft           =      -.000    // -.01

float        EK1             =        -0.070
float        EK2             =        -0.070
float        EA              =        -0.070

// channel conductance parameters - units are S/m^2
// an * indicates that a channel is actually present in that structure

float G_K1_HN4_soma     =        {andrew_mult}* 25;  // *
float G_K2_HN4_soma     =        {andrew_mult}* 60;  // *
float G_A_HN4_soma      =        {andrew_mult}* 60;  // *
float G_Na_HN4_soma     =                        0; 
float G_h_HN4_soma      =                        0;
float G_P_HN4_soma      =                        0;
float G_CaF_HN4_soma    =                        0;
float G_CaS_HN4_soma    =                        0;

float G_K1_HN4_neurite  =        {andrew_mult}* 25;  // *
float G_K2_HN4_neurite  =        {andrew_mult}* 60;  // *
float G_A_HN4_neurite   =        {andrew_mult}* 70;  // *
float G_Na_HN4_neurite  =        {andrew_mult}* 80;  // *
float G_h_HN4_neurite   =        {andrew_mult}* 01;  // *
float G_P_HN4_neurite   =        {andrew_mult}*002.0;  // *  7
float G_CaF_HN4_neurite =        {andrew_mult}*4.0;  // *
float G_CaS_HN4_neurite =        {andrew_mult}*1.6;  // *

float G_K1_HN4_dendrite  =      {G_K1_HN4_neurite};
float G_K2_HN4_dendrite  =      {G_K2_HN4_neurite};
float G_A_HN4_dendrite   =       {G_A_HN4_neurite};
float G_Na_HN4_dendrite  =                       0;
float G_h_HN4_dendrite   =                       0;
float G_P_HN4_dendrite   =       {andrew_mult}*  0; //*1.5;
float G_CaF_HN4_dendrite =       {andrew_mult}*4.0;// *
float G_CaS_HN4_dendrite =       {andrew_mult}*3.2;// *

float spike_med_Ek       =                    -0.0625;
float spike_med_gbar     =                     3000;
float spike_med_tau1     =                     1.1e-2;
float spike_med_tau2     =                     2e-3;

int   useSynG           =                      1;
float SynG_Ek           =                    -0.0625;
float SynG_Gbar         =                      0;

float G_K1_HN4_neurax1  =       {G_K1_HN4_neurite}   ;  // *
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

float G_K1_HN4_axon     =                       25;  // *
float G_K2_HN4_axon     =                       60;  // *
float G_A_HN4_axon      =                       60;  // *
float G_Na_HN4_axon     =                       80;// *
float G_h_HN4_axon      =                        0;
float G_P_HN4_axon      =                        0;
float G_CaF_HN4_axon    =                        0;
float G_CaS_HN4_axon    =                        0;
