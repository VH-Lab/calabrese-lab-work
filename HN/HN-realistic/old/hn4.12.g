// Script to set-up and run the HN4L multicompartmental simulation.
float dt=2e-5
setclock 0 {dt*1}           //for simulation
setclock 1 {dt*2000}        //for graphics
setclock 2 {dt*100}         //for file output
int graphic_clock=1
int data_clock=2

// add support scripts to the path
setenv SIMPATH {getenv SIMPATH} ./supportscripts

include HN4param.g 

int i = 32;
int ii;
int iii;
float K2_init = {G_K2_HN4_neurite};
float A_init = {G_A_HN4_neurite};
float K2_change = 4*{andrew_mult};
float A_change = 4*{andrew_mult};
float A_value;
float K2_value;
for (ii=0;ii<=2;ii={ii}+1)
A_value = {A_init} + {ii} * {A_change};
for (iii=-2;iii<=2;iii={iii}+1)
K2_value = {K2_init} + {iii} * {K2_change};

//  General stuff for all simulations:
include defaults.g
include addstandardcomps.g

//  Stuff for leeches (ion channels)
include protoleech.g

// HN4 parameter file
include HN4param.g 

float G_K2_HN4_soma     =               {K2_value};  // *
float G_A_HN4_soma     =                {A_value};  // *
float G_K2_HN4_neurite  =               {K2_value};  // *
float G_A_HN4_neurite  =                {A_value};  // *
float G_K2_HN4_neurax1  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax1  =       {G_A_HN4_neurite};  // *
float G_K2_HN4_neurax2  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax2  =       {G_A_HN4_neurite};  // *
float G_K2_HN4_neurax3  =       {G_K2_HN4_neurite};  // *
float G_A_HN4_neurax3  =       {G_A_HN4_neurite};  // *
float G_K2_HN4_axon     =       {G_K2_HN4_neurite};  // *
float G_A_HN4_axon     =       {G_A_HN4_neurite};  // *


echo K2 value current density: {K2_value}
echo A  value current density: {A_value}


//  Stuff for HN4s
include HN4comp.g

//  Files specific to this simulation: graphics and data storage
include graphics.g
include datawriting.g

// Set-up clocks:


// control what we do

int usegraphics              =              0;
int writeoutput              =              1;
int runsimulation            =              1;

if ({usegraphics})

  make_control                            // make the controls
  make_Vmgraphs {graphic_clock}           // make graphs
  AddGraphicMessages        // hook up the graphs to the simulation

end


readcell pfiles/hn4-1.abs-hierarchial3.p /HN4L

if ({writeoutput})

 // choose file names and copy the parameter file used

  str filenm = "data/full" @ {i}
  str parfilenm = {filenm} @ ".params"
  cat supportscripts/HN4param.g > {parfilenm}

  enable /output

  save_soma_data {filenm} {data_clock}
  save_neurite_data {filenm} {data_clock}
  save_axon_data {filenm} {data_clock}

end

create hsolve /HN4L/solve 
setfield /HN4L/solve path /HN4L/##[][TYPE=compartment] chanmode 1 outclock 0.001
call /HN4L/solve SETUP
setmethod 11 
reset

if ({runsimulation})

  // Begin the simulation

  echo "Beginning simulation until injection time."
  step {soma_injectTon} -time
  echo "Injection time reached.  Injecting and simulating."
  setfield /HN4L/soma inject {soma_inject}
  step {{soma_injectToff}-{soma_injectTon}} -time
  setfield /HN4L/soma inject {0}
  echo "Injection finished.  Continuing until finished."
  step {{simulation_time}-{soma_injectToff}} -time

  echo "Finished."

end

delete /HN4L
delete /output/soma_data
delete /output/axon_data
delete /output/neurite_data
delete /library

i = {i} + 1
end
end
