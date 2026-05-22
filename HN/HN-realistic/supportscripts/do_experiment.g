// genesis

/* This file contains several types of experiments for the HN4 cell

Experiment descriptions:

 voltage_clamp_prep:  variable is voltage_clamp_prep
   Does constant clamp at vc1_value for vc1_Ton seconds, and then
   does triangle voltage from vc2_value to vc2_triamax in vc2_steptime seconds.
   At the conclusion, HSolve is no good and simulation must be reset.

 10 step inject: variable is tenstepinject
   Injects constant current values for durations of time into the soma.  For
   10 iterations, it injects path_inject# for path_injectT# seconds, where #
   varies from 1...10.  It is set up in the file after injectthenstep so that
   it may be run immediately following injectthemstep.

*/

if ({voltage_clamp_prep})
include /home/vanhoosr/HN/HN-realistic/supportscripts/vclamp_tools.g

        holding_voltage_on /HN4L/soma {vc1_value} // add the clamp

        create hsolve /HN4L/solve
        setfield /HN4L/solve path /HN4L/##[][TYPE=compartment]
        call /HN4L/solve SETUP
        setmethod 11
        reset

        step {vc1_Ton} -time
        triangle_voltage /HN4L/soma {vc2_value} {vc2_triamax} {vc2_steptime}
        step {vc2_steptime} -time
        voltage_clamp_off /HN4L/soma
end

if ({realistic_waveform_vclamp})
include /home/vanhoosr/HN/HN-realistic/supportscripts/vclamp_tools.g
        holding_voltage_on /HN4L/soma -0.055 // add the clamp

        create hsolve /HN4L/solve
        setfield /HN4L/solve path /HN4L/##[][TYPE=compartment]
        call /HN4L/solve SETUP
        setmethod 11
        reset

        int jjjjjjjj=0;
        while ({jjjjjjjj}==0)
           ramp_voltage /HN4L/soma -0.065 -0.055 3.2
           step 3.2 -time
           ramp_voltage /HN4L/soma -0.065 -0.055 4.0
           step 4.0 -time
           ramp_voltage /HN4L/soma -0.0415 -0.055 0.8
           step 0.8 -time
        end
end

if ({tenstepinject})

if ({twocells})
  create hsolve /HN4R/solve
  setfield /HN4R/solve path /HN4R/##[][TYPE=compartment]
  call /HN4R/solve SETUP
  setmethod 11
  reset
end

  create hsolve /HN4L/solve
  setfield /HN4L/solve path /HN4L/##[][TYPE=compartment]
  call /HN4L/solve SETUP
  setmethod 11
  reset

  echo "1"
  setfield /HN4L/soma inject {path_inject1}
  step {path_injectT1} -time
  echo "2"
  setfield /HN4L/soma inject {path_inject2}
  step {path_injectT2} -time
  echo "3"
  setfield /HN4L/soma inject {path_inject3}
  step {path_injectT3} -time
  echo "4"
  setfield /HN4L/soma inject {path_inject4}
  step {path_injectT4} -time
  echo "5"
  setfield /HN4L/soma inject {path_inject5}
  step {path_injectT5} -time
  echo "6"
  setfield /HN4L/soma inject {path_inject6}
  step {path_injectT6} -time
  echo "7"
  setfield /HN4L/soma inject {path_inject7}
  step {path_injectT7} -time
  echo "8"
  setfield /HN4L/soma inject {path_inject8}
  step {path_injectT8} -time

  echo "Finished with tenstepinject."

end
