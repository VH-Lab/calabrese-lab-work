// genesis
//
// vclamp_tools.g - Some voltage clamp utility functions
//
// The following functions will voltage-clamp a particular path.  The functions
// will set up the voltage-clamp objects if they are not already set up.  It
// requires that the rest of the simulation does not mess with /vclamp.
//
// The first two functions enable an infinitly long (okay, only 999 seconds)
// voltage clamp.  They do not step the simulation.
//
// holding_voltage_on - turns on the voltage clamp to a particular value
// voltage_clamp_off - removes any voltage clamp that has been turned on
//
// The next two functions will actually step the simulation for you.  (If you
// want to make a triangle wave, use triangle_voltage rather than two ramps
// side by side because ramp actually plays a half-triangle and back-to-back
// ramp waves may be a sample or two off.)
// ramp_voltage     - ramps the voltage from vstart to vmax in howlong seconds
// triangle_voltage - ramp from vstart to vmax and back in howlong seconds
//
// There are some internal, uncommented functions that may be useful, too.
//
// Some notes:
//
// The use of these objects for voltage clamping is grabbed right out of the
// Squid tutorial.  I created this file so that I could do a number of different
// voltage clamping experiments in many models without having to re-write any
// code.
//
// Remember that if you want to use hsolve, you need to set up the clamp before
// setting up the hsolve element.  Since you need to reset after a call to
// SETUP, you cannot initiate a voltage clamp midway through a simulation if
// you are using hsolve.  You can, however, switch modes of the vclamp (e.g.,
// go from a hold to a triangle and back) since there would be no change in
// the messages between objects.
//
// Questions?  vanhoosr@biology.emory.edu or vanhoosr@ugcs.caltech.edu



// The below modified from the squid tutorial (squid/squid_electronics.g)

function add_vclamp_objects(tstep)

    // Electronics for voltage clamp 

    if (!({exists /vclamp}))

            create neutral /vclamp

	    create RC /vclamp/lowpass
	    setfield /vclamp/lowpass R 1.0 C 1e-4 //general?

	    create diffamp /vclamp/Vclamp
	    setfield /vclamp/Vclamp saturation 999.0 gain 1.0

	    create PID /vclamp/PID
	    setfield /vclamp/PID gain {100.0/100e8} tau_i {tstep} tau_d \
                                 {{tstep}/4} saturation 999.0
    end
end


function connect_vclamp_objects(path)

    // hook up voltage clamp circuitry

    if (({getmsg /vclamp/Vclamp -incoming -find /vclamp/lowpass PLUS})<0)
      // assume that if one message exists that they all are set up correctly

       addmsg /vclamp/lowpass /vclamp/Vclamp PLUS state
       addmsg /vclamp/Vclamp /vclamp/PID CMD output
       addmsg {path} /vclamp/PID SNS Vm
       addmsg /vclamp/PID {path} INJECT output

    end
end

function disconnect_vclamp_objects(path)
    // tear it all down
    deletemsg {path} 0 -find /vclamp/PID INJECT
    deletemsg /vclamp/PID 0 -find {path} SNS
    deletemsg /vclamp/PID 0 -find /vclamp/Vclamp CMD
    deletemsg /vclamp/Vclamp 0 -find /vclamp/lowpass PLUS
    setfield {path} inject 0
end

function delete_vclamp_objects
    delete /vclamp
end

// and now the utility functions

function holding_voltage_on(path, voltage)

    float dT = {getclock 0}

    if (!({exists /vclamp}))
	add_vclamp_objects {dT}
    end

    connect_vclamp_objects {path}

    if (!({exists /vclamp/funky}))
	create funcgen /vclamp/funky
        addmsg /vclamp/funky /vclamp/lowpass INJECT output
    end

    setfield /vclamp/funky mode 3 amplitude {voltage}
    call /vclamp/funky PROCESS

end

function voltage_clamp_off(path)
    if ({exists /vclamp/funky})
	delete /vclamp/funky
    end
    if ({exists /vclamp})
        disconnect_vclamp_objects {path}
    end
end

function ramp_voltage(path, vstart, vmax, howlong)

    float dT = {getclock 0}

    if (!({exists /vclamp}))
	add_vclamp_objects {dT}
    end

    connect_vclamp_objects {path}

    if (!({exists /vclamp/funky})) 
	create funcgen /vclamp/funky
        addmsg /vclamp/funky /vclamp/lowpass INJECT output
    end

    float amp = {{vmax}-{vstart}} 

    int div = {getstat -time} / (2 * {howlong})

    setfield /vclamp/funky mode 2 amplitude {{amp}} dc_offset {vstart} \ 
                           frequency {1.0/{2.0*howlong}} \
             phase 360.0*({getstat -time}-2*{howlong}*div)/(2*{howlong})

    echo {360.0*({getstat -time}-2*{howlong}*div)/(2*{howlong})}
    call /vclamp/funky PROCESS
end

function triangle_voltage(path, vstart, vmax, howlong)

    float dT = {getclock 0}

    if (!({exists /vclamp}))
	add_vclamp_objects {dT}
    end

    connect_vclamp_objects {path}

    if (!({exists /vclamp/funky}))
	create funcgen /vclamp/funky
        addmsg /vclamp/funky /vclamp/lowpass INJECT output
    end

    setfield /vclamp/funky mode 2 amplitude {vmax} dc_offset {vstart} \ 
                           frequency {1.0/{howlong}}
    call /vclamp/funky PROCESS
end

