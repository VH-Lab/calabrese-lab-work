//genesis
// make_cable.g - routines to unlink compartments and insert a passive cable

function unlink_comp(comp1, comp2)
    str comp1, comp2
    int i, n, nmsg
    // Delete the incoming message to comp1 from comp2
    //loop over the number of incoming messages
    nmsg = {getmsg {comp1} -incoming -count}
    for (i = 0; i < nmsg; i = i + 1)
        if ({getmsg {comp1} -incoming -source {i}} == (comp2))
	    n = i
	    break
	else
	    n = -1
	end
    end
    if (n >= 0)
        deletemsg {comp1}  {n} -incoming
    end
    // Now delete the outgoing message from comp1 to comp2
    nmsg = {getmsg {comp1} -outgoing -count}
    for (i = 0; i < nmsg; i = i + 1)
        if ({getmsg {comp1} -outgoing -destination {i}} == (comp2))
	    n = i
	    break
	else
	    n = -1
	end
    end
    if (n >= 0)
        deletemsg {comp1}  {n} -outgoing
    end
end

function make_cable(nsects)
    int nsects, i
    makecompartment /cell/cable[{0}] {dend_l} {dend_d} {EREST}
    if (nsects > 0)
      for (i = 1; i < nsects; i = i + 1)
        makecompartment /cell/cable[{i}] {dend_l} {dend_d} {EREST}
        
	link_compartment /cell/cable[{i - 1}] /cell/cable[{i}]
      end
    end
end

function add_cable
    // number of cable sections after function call
    int i, nsects
    // global variable:    int NCableSects = number of existing cable sections
    // alternatively, use "return({NCableSects})" to pass it back via func name
    nsects = {getfield /output/control/nsections value}
    if (nsects < 0)
        nsects = 0
    end
    if (nsects != {NCableSects})    // otherwise, do nothing

        if ({NCableSects} > 0)        // delete the cable

	    for (i = 0; i < {NCableSects}; i = i + 1)
	        // also deletes messages to dend1,2
	        delete /cell/cable[{i}]
	    end
	else	// if no cable, unlink dend2 and dend1

	    unlink_comp /cell/dend2 /cell/dend1
	end

	if (nsects > 0)
	    make_cable {nsects}
	    link_compartment /cell/dend2 /cell/cable[0]
	    link_compartment /cell/cable[{nsects - 1}] /cell/dend1
	else	// link dend2 and dend1 without intervening cable

	    link_compartment /cell/dend2 /cell/dend1
        end
        // simulator must be reset after altering connections
        reset_kludge
    end
    NCableSects=nsects
    echo {nsects}" passive sections added between dendrite #2 and #1"
end

str ch1name = "";
str ch2name = "";
str ch3name = "";
str ch4name = "";
str ch5name = "";
str ch6name = "";
float ch1Ek = 0;
float ch2Ek = 0;
float ch3Ek = 0;
float ch4Ek = 0;
float ch5Ek = 0;
float ch6Ek = 0;
float ch1Gb = 0;
float ch2Gb = 0;
float ch3Gb = 0;
float ch4Gb = 0;
float ch5Gb = 0;
float ch6Gb = 0;


function make_active_cable(nsects)
    int nsects, i
//    makecompartment /cell/cable[{0}] {dend_l} {dend_d} {EREST}
    if (nsects >= 0)
      float srf = {dend_l}*{dend_d}*{PI}
      for (i = 0; i < nsects; i = i + 1)
        makecompartment /cell/cable[{i}] {dend_l} {dend_d} {EREST}
        if ({ch1name}!="")
           copy /library/{ch1name} /cell/cable[{i}]/{ch1name}
           setfield /cell/cable[{i}]/{ch1name} Ek {ch1Ek} Gbar {{srf}*{ch1Gb}} \
                surface {srf}
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch1name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch1name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
        if ({ch2name}!="")
           copy /library/{ch2name} /cell/cable[{i}]/{ch2name}
           setfield /cell/cable[{i}]/{ch2name} Ek {ch2Ek} Gbar {{srf}*{ch2Gb}} \
                surface {srf}
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch2name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch2name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
        if ({ch3name}!="")
           copy /library/{ch3name} /cell/cable[{i}]/{ch3name}
           setfield /cell/cable[{i}]/{ch3name} Ek {ch3Ek} Gbar {{srf}*{ch3Gb}} \
                surface {srf}
 
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch3name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch3name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
        if ({ch4name}!="")
           copy /library/{ch4name} /cell/cable[{i}]/{ch4name}
           setfield /cell/cable[{i}]/{ch4name} Ek {ch4Ek} Gbar {{srf}*{ch4Gb}} \
                surface {srf}
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch4name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch4name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
        if ({ch5name}!="")
           copy /library/{ch5name} /cell/cable[{i}]/{ch5name}
           setfield /cell/cable[{i}]/{ch5name} Ek {ch5Ek} Gbar {{srf}*{ch5Gb}} \
                surface {srf}
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch5name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch5name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
        if ({ch6name}!="")
           copy /library/{ch6name} /cell/cable[{i}]/{ch6name}
           setfield /cell/cable[{i}]/{ch6name} Ek {ch6Ek} Gbar {{srf}*{ch6Gb}} \
                surface {srf}
           addmsg /cell/cable[{i}] /cell/cable[{i}]/{ch6name} VOLTAGE Vm
           addmsg /cell/cable[{i}]/{ch6name} /cell/cable[{i}] CHANNEL Gk Ek
        end;
	if ({i}!=0)
           link_compartment /cell/cable[{i - 1}] /cell/cable[{i}]
        end
      end
    end
end

function add_active_cable
    // global variables: ch#name, ch#Ek, ch#Gb, #=1..6
    // number of cable sections after function call
    int i, nsects
    // global variable:    int NCableSects = number of existing cable sections
    // alternatively, use "return({NCableSects})" to pass it back via func name
    nsects = {getfield /output/active/numcompts value}
    if (nsects < 0)
        nsects = 0
    end
    //if (nsects != {NCableSects})    // otherwise, do nothing

        if ({NCableSects} > 0)        // delete the cable

	    for (i = 0; i < {NCableSects}; i = i + 1)
	        // also deletes messages to dend1,2
	        delete /cell/cable[{i}]
	    end
	else	// if no cable, unlink dend2 and dend1

	    unlink_comp /cell/dend2 /cell/dend1
	end

	if (nsects > 0)
	    make_active_cable {nsects}
	    link_compartment /cell/dend2 /cell/cable[0]
	    link_compartment /cell/cable[{nsects - 1}] /cell/dend1
	else	// link dend2 and dend1 without intervening cable

	    link_compartment /cell/dend2 /cell/dend1
        end
        // simulator must be reset after altering connections
        reset_kludge
    //end
    NCableSects=nsects
    echo {nsects}" active sections added between dendrite #2 and #1"
end

