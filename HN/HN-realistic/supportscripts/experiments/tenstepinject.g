function tenstepinject

  if (tenstepinject_useHSolve)
     create hsolve {tenstepinject_HSpath}
     setfield {tenstepinject_HSpath} path {tenstepinject_HSsolve}
     call {tenstepinject_HSpath} SETUP
     setmethod {tenstepinject_intmeth}
     reset
  else
     setmethod {tenstepinject_intmeth}
  end

  echo "1"
  setfield {tenstepinject_path} inject {path_inject1}
  step {path_injectT1} -time
  echo "2"
  setfield {tenstepinject_path} inject {path_inject2}
  step {path_injectT2} -time
  echo "3"
  setfield {tenstepinject_path} inject {path_inject3}
  step {path_injectT3} -time
  echo "4"
  setfield {tenstepinject_path} inject {path_inject4}
  step {path_injectT4} -time
  echo "5"
  setfield {tenstepinject_path} inject {path_inject5}
  step {path_injectT5} -time
  echo "6"
  setfield {tenstepinject_path} inject {path_inject6}
  step {path_injectT6} -time
  echo "7"
  setfield {tenstepinject_path} inject {path_inject7}
  step {path_injectT7} -time
  echo "8"
  setfield {tenstepinject_path} inject {path_inject8}
  step {path_injectT8} -time
  echo "9"
  setfield {tenstepinject_path} inject {path_inject9}
  step {path_injectT9} -time
  echo "10"
  setfield {tenstepinject_path} inject {path_inject10}
  step {path_injectT10} -time

  echo "Finished with tenstepinject."

end

