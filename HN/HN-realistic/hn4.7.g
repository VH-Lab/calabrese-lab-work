// Script to set-up and run the HN4L multicompartmental simulation.

setenv SIMPATH {getenv SIMPATH} ./supportscripts

//  General stuff for all simulations:
include defaults.g
include addstandardcomps.g

// HN4 parameter file
include params/HN4p-Andrew7.g //  HN4param.g  // edit it down below, too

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

//readcell /home/vanhoosr/tools/genesis/variables/testmodel/HN4L-1.p /HN4L
readcell pfiles/hn4-1.abs-hierarchial5.p /HN4L
copy /HN4L /HN4R
include connectmirror.g
conn_mirror /HN4L /HN4R spike_med spike {useSynG} SynG


if ({usegraphics})

  make_control                            // make the controls
  make_Vmgraphs {graphic_clock}           // make graphs
  AddGraphicMessages        // hook up the graphs to the simulation

end

if ({writeoutput})
// Set-up output file and also copy the parameter file used
  enable /output
  cat params/HN4p-Andrew7.g > {parfilenm}

  include savestuff
end

include do_experiment
