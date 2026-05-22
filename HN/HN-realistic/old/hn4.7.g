// Script to set-up and run the HN4L multicompartmental simulation.

setenv SIMPATH {getenv SIMPATH} ./supportscripts

//  General stuff for all simulations:
include defaults.g
include addstandardcomps.g
// HN4 parameter file
include params/HN4p-Andrew.g
//  Stuff for leeches (ion channels)
include protoleech.g
//  Stuff for HN4s
include HN4comp.g

//  Files specific to this simulation:
// makes graphs & controls for this particular simulation
include graphics.g

// Set-up clocks:

float dt=1e-4
setclock 0 {dt*1}         //for simulation
setclock 1 {dt*2000}        //for graphics
setclock 2 {dt*10}         //for file output
int graphic_clock=1

//make_control                            // make the controls
//make_Vmgraphs {graphic_clock}           // make graphs
//AddGraphicMessages        // hook up the graphs to the simulation

enable /output

  readcell pfiles/hn4-1.abs-hierarchial.p /HN4L

// Set-up output file and also copy the parameter file used

  str filenm = "data/Andrew.5"
  str parfilenm = {filenm} @ ".params"
  cat params/HN4p-Andrew.g > {parfilenm}
  create asc_file /output/data
  useclock /output/data 2
  addmsg /HN4L/soma /output/data SAVE Vm
  addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30 /output/data SAVE Vm
  addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0 /output/data SAVE Vm
  setfield /output/data leave_open 1 flush 1 filename {filenm} append 1
  enable /output/data

  create hsolve /HN4L/solve 
  setfield /HN4L/solve path /HN4L/##[][TYPE=compartment]
  call /HN4L/solve SETUP
  setmethod 11 
  reset

// Begin the simulation

  echo "Beginning simulation."
  step {soma_injectTon} -time
  setfield /HN4L/soma inject {soma_inject}
  step {{soma_injectToff}-{soma_injectTon}} -time
  step {{simulation_time}-{soma_injectToff}} -time

  echo "Finished."
  
