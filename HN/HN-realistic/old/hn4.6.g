// Script to set-up and run the HN4L multicompartmental simulation.

setenv SIMPATH {getenv SIMPATH} ./supportscripts

//  General stuff for all simulations:
include defaults.g
include addstandardcomps.g

// HN4 parameter file
include params/HN4p-Andrew3.g //  HN4param.g

//  Stuff for leeches (ion channels)
include protoleech.g

//  Stuff for HN4s
include HN4comp.g

//  Files specific to this simulation:
// makes graphs & controls for this particular simulation
include graphics.g
include datawriting2.g

// Set-up clocks:

setclock 0 {simclock}         //for simulation
setclock 1 {graphclock}        //for graphics
setclock 2 {dataclock}         //for file output
int graphic_clock=1
int data_clock=2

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

  // Set-up output file and also copy the parameter file used

  enable /output
  cat params/HN4p-Andrew3.g > {parfilenm}

  save_soma_data {filenm} {data_clock}
  save_neurite_data {filenm} {data_clock}
  save_axon_data {filenm} {data_clock}

end

create hsolve /HN4L/solve 
setfield /HN4L/solve path /HN4L/##[][TYPE=compartment]
call /HN4L/solve SETUP
setmethod 11 
reset

if ({runsimulation})

  // Begin the simulation

  echo "Beginning simulation."
  step {wait_time} -time

  setfield /HN4L/soma inject {soma_inject0}
  step {soma_injecttime0} -time
  setfield /HN4L/soma inject {soma_inject1}
  step {soma_injecttime1} -time
  setfield /HN4L/soma inject {soma_inject2}
  step {soma_injecttime2} -time
  setfield /HN4L/soma inject {soma_inject3}
  step {soma_injecttime3} -time
  setfield /HN4L/soma inject {soma_inject4}
  step {soma_injecttime4} -time
  setfield /HN4L/soma inject {soma_inject5}
  step {soma_injecttime5} -time
  setfield /HN4L/soma inject {soma_inject6}
  step {soma_injecttime6} -time
  setfield /HN4L/soma inject {soma_inject7}
  step {soma_injecttime7} -time

  echo "Finished."

end

