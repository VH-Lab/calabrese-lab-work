// genesis

// High compacitance, low resistance
//
// Purpose:  Voltage clamp step to test input resistance, e_leak

// EXPERIMENTAL PARAMTERS

// control what we do

// PASSIVE PARAMETERS
float RM = 2.0e0;
float RA = 1.0;
float CM = 0.035;
float ELEAK = -0.0525;
float EREST_ACT = -0.0525;

// CHANNEL PARAMETERS:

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

float        Tau_A_Na_Y            =        0.002
float        Tau_B_Na_Y            =        0.008
float        Tau_C_Na_Y            =          500
float        Tau_E_Na_Y            =       -0.023

float        k1shft1         =      -.010   // -.01
float        k1shft          =      -.010    // -.01
float        k2shft          =      -.010    // -.01
float        ashft           =      -.010    // -.01

float        EK1             =        -0.060
float        EK2             =        -0.060
float        EA              =        -0.060

// additions for thalamocortical channels

float        ECa             =         0.135

float        EH              =         -0.021

float Gleak = 0;

