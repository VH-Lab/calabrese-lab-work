// Script to set-up and run an HN4L multicompartmental simulation.

//  General stuff for all leech simulations:
include defaults.g    // PI, generating library, make_Vclamp tweak
include protoleech.g  // makes prototypes for library (including channels)

//  Files specific to this simulation:
include graphics.g    // makes graphs & controls for this particular simulation

// Set-up clocks:

float dt=1e-6
setclock 0 {dt*1}         //for simulation
setclock 1 {dt*2000}        //for graphics
setclock 2 {dt*200}         //for file output
int graphic_clock=1

//readcell hn4.p /HN4L

//make_control                            // make the controls
//make_Vmgraphs {graphic_clock}           // make graphs
//AddGraphicMessages        // hook up the graphs to the simulation

int ii
enable /output

for (ii=1; ii<=23; ii=ii+1)
  readcell genparfiles/hn4-1.3.{ii}.p /HN4L
  setfield /HN4L/soma inject -0.1e-9

  str filenm = "data/data" @ {ii}
  create asc_file /output/data
  useclock /output/data 2
  addmsg /HN4L/soma /output/data SAVE Vm
  setfield /output/data leave_open 1 flush 1 filename {filenm} append 1
  enable /output/data
  echo datafile {filenm}
  reset
  check
  step 0.8 -time
  delete /output/data
  delete /HN4L
end

