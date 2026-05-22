// genesis - HN4 compartment definitions
// Steve Van Hooser 9/98 (modified from Dieter Jaeger's gpkit)


/**********************************************************************
** Sets up active membrane HN cell compartment prototypes 
**********************************************************************/

function make_HN4_comps
/* separate function so we can have local variables */

	float len, dia, surf
	int i

	echo Making HN compartment library...

/*******************************SOMA**********************************/

	len = 0.00e-6
	dia = 20.0e-6
	surf = dia*dia*{PI}
	if (!({exists HN4_soma}))
		create compartment HN4_soma
	end
	setfield HN4_soma Cm {{CM}*surf} Ra {8.0*{RA}/(dia*{PI})}  \
	    Em {ELEAK_soma} initVm {EREST_ACT} Rm {{HN4_SOMA_RM}/surf} \
            inject 0.0  dia {dia} len {len}

//   soma has K1, K2, and A currents

    copy K1_ron HN4_soma/K1
    setfield HN4_soma/K1 Gbar {{G_K1_HN4_soma}*surf}
    addmsg HN4_soma/K1 HN4_soma CHANNEL Gk Ek
    addmsg HN4_soma HN4_soma/K1  VOLTAGE Vm

    copy A_ron HN4_soma/A
    setfield HN4_soma/A Gbar {{G_A_HN4_soma}*surf}
    addmsg HN4_soma/A HN4_soma CHANNEL Gk Ek
    addmsg HN4_soma HN4_soma/A  VOLTAGE Vm

    copy K2_ron HN4_soma/K2
    setfield HN4_soma/K2 Gbar {{G_K2_HN4_soma}*surf}
    addmsg HN4_soma/K2 HN4_soma CHANNEL Gk Ek
    addmsg HN4_soma HN4_soma/K2  VOLTAGE Vm

/*******************************DENDRITE*******************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_dendrite}))
        create compartment HN4_dendrite
    end
    setfield HN4_dendrite Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_DENDRITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   dendrites have CaF, and CaS currents, and some potassiums

    copy CaF_ron HN4_dendrite/CaF
    setfield HN4_dendrite/CaF Gbar {{G_CaF_HN4_dendrite}*surf}
    addmsg HN4_dendrite/CaF HN4_dendrite CHANNEL Gk Ek
    addmsg HN4_dendrite HN4_dendrite/CaF  VOLTAGE Vm

    copy CaS_ron HN4_dendrite/CaS
    setfield HN4_dendrite/CaS Gbar {{G_CaS_HN4_dendrite}*surf}
    addmsg HN4_dendrite/CaS HN4_dendrite CHANNEL Gk Ek
    addmsg HN4_dendrite HN4_dendrite/CaS  VOLTAGE Vm

    copy K1_ron HN4_dendrite/K1
    setfield HN4_dendrite/K1 Gbar {{G_K1_HN4_dendrite}*surf}
    addmsg HN4_dendrite/K1 HN4_dendrite CHANNEL Gk Ek
    addmsg HN4_dendrite HN4_dendrite/K1  VOLTAGE Vm

    copy A_ron HN4_dendrite/A
    setfield HN4_dendrite/A Gbar {{G_A_HN4_dendrite}*surf}
    addmsg HN4_dendrite/A HN4_dendrite CHANNEL Gk Ek
    addmsg HN4_dendrite HN4_dendrite/A  VOLTAGE Vm

    copy K2_ron HN4_dendrite/K2
    setfield HN4_dendrite/K2 Gbar {{G_K2_HN4_dendrite}*surf}
    addmsg HN4_dendrite/K2 HN4_dendrite CHANNEL Gk Ek
    addmsg HN4_dendrite HN4_dendrite/K2  VOLTAGE Vm

/*******************************SYNAPTIC CONTACTS*****************************/

    // similar to dendrite, with the addition of synaptic objects

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_synconn}))
        create compartment HN4_synconn
    end
    setfield HN4_synconn Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_DENDRITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   synconns have CaF, and CaS currents, and some potassiums

    copy CaF_ron HN4_synconn/CaF
    setfield HN4_synconn/CaF Gbar {{G_CaF_HN4_dendrite}*surf}
    addmsg HN4_synconn/CaF HN4_synconn CHANNEL Gk Ek
    addmsg HN4_synconn HN4_synconn/CaF  VOLTAGE Vm

    copy CaS_ron HN4_synconn/CaS
    setfield HN4_synconn/CaS Gbar {{G_CaS_HN4_dendrite}*surf}
    addmsg HN4_synconn/CaS HN4_synconn CHANNEL Gk Ek
    addmsg HN4_synconn HN4_synconn/CaS  VOLTAGE Vm

    copy K1_ron HN4_synconn/K1
    setfield HN4_synconn/K1 Gbar {{G_K1_HN4_dendrite}*surf}
    addmsg HN4_synconn/K1 HN4_synconn CHANNEL Gk Ek
    addmsg HN4_synconn HN4_synconn/K1  VOLTAGE Vm

    copy A_ron HN4_synconn/A
    setfield HN4_synconn/A Gbar {{G_A_HN4_dendrite}*surf}
    addmsg HN4_synconn/A HN4_synconn CHANNEL Gk Ek
    addmsg HN4_synconn HN4_synconn/A  VOLTAGE Vm

    copy K2_ron HN4_synconn/K2
    setfield HN4_synconn/K2 Gbar {{G_K2_HN4_dendrite}*surf}
    addmsg HN4_synconn/K2 HN4_synconn CHANNEL Gk Ek
    addmsg HN4_synconn HN4_synconn/K2  VOLTAGE Vm

    create synchan HN4_synconn/spike_med
    setfield HN4_synconn/spike_med Ek {spike_med_Ek} \
                                   tau1 {spike_med_tau1} \
                                   tau2 {spike_med_tau2} \
                                   gmax {{spike_med_gbar}*{surf}}
    addmsg HN4_synconn HN4_synconn/spike_med VOLTAGE Vm
    addmsg HN4_synconn/spike_med HN4_synconn CHANNEL Gk Ek

    create spikegen HN4_synconn/spike
    setfield HN4_synconn/spike thresh -0.020 abs_refract 0.001 output_amp 1
    addmsg HN4_synconn HN4_synconn/spike INPUT Vm

    if ({useSynG})
       create SynG_object HN4_synconn/SynG
       setfield HN4_synconn/SynG Ek {SynG_Ek} Gbar {SynG_Gbar} 
       addmsg HN4_synconn/SynG HN4_synconn CHANNEL Gk Ek
       addmsg HN4_synconn HN4_synconn/SynG POSTVOLTAGE Vm
    end

/*******************************NEURITE*******************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_neurite}))
        create compartment HN4_neurite
    end
    setfield HN4_neurite Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_NEURITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   neurite has K1, K2, A, Na, h, P, CaF, and CaS currents

    copy K1_ron HN4_neurite/K1
    setfield HN4_neurite/K1 Gbar {{G_K1_HN4_neurite}*surf}
    addmsg HN4_neurite/K1 HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/K1  VOLTAGE Vm

    copy A_ron HN4_neurite/A
    setfield HN4_neurite/A Gbar {{G_A_HN4_neurite}*surf}
    addmsg HN4_neurite/A HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/A  VOLTAGE Vm

    copy K2_ron HN4_neurite/K2
    setfield HN4_neurite/K2 Gbar {{G_K2_HN4_neurite}*surf}
    addmsg HN4_neurite/K2 HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/K2  VOLTAGE Vm

    copy Na_ron HN4_neurite/Na
    setfield HN4_neurite/Na Gbar {{G_Na_HN4_neurite}*surf}
    addmsg HN4_neurite/Na HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/Na  VOLTAGE Vm

    copy h_ron HN4_neurite/h
    setfield HN4_neurite/h Gbar {{G_h_HN4_neurite}*surf}
    addmsg HN4_neurite/h HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/h  VOLTAGE Vm

    copy P_ron HN4_neurite/P
    setfield HN4_neurite/P Gbar {{G_P_HN4_neurite}*surf}
    addmsg HN4_neurite/P HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/P  VOLTAGE Vm

    copy CaF_ron HN4_neurite/CaF
    setfield HN4_neurite/CaF Gbar {{G_CaF_HN4_neurite}*surf}
    addmsg HN4_neurite/CaF HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/CaF  VOLTAGE Vm

    copy CaS_ron HN4_neurite/CaS
    setfield HN4_neurite/CaS Gbar {{G_CaS_HN4_neurite}*surf}
    addmsg HN4_neurite/CaS HN4_neurite CHANNEL Gk Ek
    addmsg HN4_neurite HN4_neurite/CaS  VOLTAGE Vm

/*******************************NEURAX1********************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_neurax1}))
        create compartment HN4_neurax1
    end
    setfield HN4_neurax1 Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_NEURITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   neurite has K1, K2, A, Na, h, P, CaF, and CaS currents

    copy K1_ron HN4_neurax1/K1
    setfield HN4_neurax1/K1 Gbar {{G_K1_HN4_neurax1}*surf}
    addmsg HN4_neurax1/K1 HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/K1  VOLTAGE Vm

    copy A_ron HN4_neurax1/A
    setfield HN4_neurax1/A Gbar {{G_A_HN4_neurax1}*surf}
    addmsg HN4_neurax1/A HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/A  VOLTAGE Vm

    copy K2_ron HN4_neurax1/K2
    setfield HN4_neurax1/K2 Gbar {{G_K2_HN4_neurax1}*surf}
    addmsg HN4_neurax1/K2 HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/K2  VOLTAGE Vm

    copy Na_ron HN4_neurax1/Na
    setfield HN4_neurax1/Na Gbar {{G_Na_HN4_neurax1}*surf}
    addmsg HN4_neurax1/Na HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/Na  VOLTAGE Vm

    copy h_ron HN4_neurax1/h
    setfield HN4_neurax1/h Gbar {{G_h_HN4_neurax1}*surf}
    addmsg HN4_neurax1/h HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/h  VOLTAGE Vm

    copy P_ron HN4_neurax1/P
    setfield HN4_neurax1/P Gbar {{G_P_HN4_neurax1}*surf}
    addmsg HN4_neurax1/P HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/P  VOLTAGE Vm

    copy CaF_ron HN4_neurax1/CaF
    setfield HN4_neurax1/CaF Gbar {{G_CaF_HN4_neurax1}*surf}
    addmsg HN4_neurax1/CaF HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/CaF  VOLTAGE Vm

    copy CaS_ron HN4_neurax1/CaS
    setfield HN4_neurax1/CaS Gbar {{G_CaS_HN4_neurax1}*surf}
    addmsg HN4_neurax1/CaS HN4_neurax1 CHANNEL Gk Ek
    addmsg HN4_neurax1 HN4_neurax1/CaS  VOLTAGE Vm

/*******************************NEURAX2*******************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_neurax2}))
        create compartment HN4_neurax2
    end
    setfield HN4_neurax2 Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_NEURITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   neurite has K1, K2, A, Na, h, P, CaF, and CaS currents

    copy K1_ron HN4_neurax2/K1
    setfield HN4_neurax2/K1 Gbar {{G_K1_HN4_neurax2}*surf}
    addmsg HN4_neurax2/K1 HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/K1  VOLTAGE Vm

    copy A_ron HN4_neurax2/A
    setfield HN4_neurax2/A Gbar {{G_A_HN4_neurax2}*surf}
    addmsg HN4_neurax2/A HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/A  VOLTAGE Vm

    copy K2_ron HN4_neurax2/K2
    setfield HN4_neurax2/K2 Gbar {{G_K2_HN4_neurax2}*surf}
    addmsg HN4_neurax2/K2 HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/K2  VOLTAGE Vm

    copy Na_ron HN4_neurax2/Na
    setfield HN4_neurax2/Na Gbar {{G_Na_HN4_neurax2}*surf}
    addmsg HN4_neurax2/Na HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/Na  VOLTAGE Vm

    copy h_ron HN4_neurax2/h
    setfield HN4_neurax2/h Gbar {{G_h_HN4_neurax2}*surf}
    addmsg HN4_neurax2/h HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/h  VOLTAGE Vm

    copy P_ron HN4_neurax2/P
    setfield HN4_neurax2/P Gbar {{G_P_HN4_neurax2}*surf}
    addmsg HN4_neurax2/P HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/P  VOLTAGE Vm

    copy CaF_ron HN4_neurax2/CaF
    setfield HN4_neurax2/CaF Gbar {{G_CaF_HN4_neurax2}*surf}
    addmsg HN4_neurax2/CaF HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/CaF  VOLTAGE Vm

    copy CaS_ron HN4_neurax2/CaS
    setfield HN4_neurax2/CaS Gbar {{G_CaS_HN4_neurax2}*surf}
    addmsg HN4_neurax2/CaS HN4_neurax2 CHANNEL Gk Ek
    addmsg HN4_neurax2 HN4_neurax2/CaS  VOLTAGE Vm

/*******************************NEURAX3*******************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_neurax3}))
        create compartment HN4_neurax3
    end
    setfield HN4_neurax3 Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_NEURITE_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   neurite has K1, K2, A, Na, h, P, CaF, and CaS currents

    copy K1_ron HN4_neurax3/K1
    setfield HN4_neurax3/K1 Gbar {{G_K1_HN4_neurax3}*surf}
    addmsg HN4_neurax3/K1 HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/K1  VOLTAGE Vm

    copy A_ron HN4_neurax3/A
    setfield HN4_neurax3/A Gbar {{G_A_HN4_neurax3}*surf}
    addmsg HN4_neurax3/A HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/A  VOLTAGE Vm

    copy K2_ron HN4_neurax3/K2
    setfield HN4_neurax3/K2 Gbar {{G_K2_HN4_neurax3}*surf}
    addmsg HN4_neurax3/K2 HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/K2  VOLTAGE Vm

    copy Na_ron HN4_neurax3/Na
    setfield HN4_neurax3/Na Gbar {{G_Na_HN4_neurax3}*surf}
    addmsg HN4_neurax3/Na HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/Na  VOLTAGE Vm

    copy h_ron HN4_neurax3/h
    setfield HN4_neurax3/h Gbar {{G_h_HN4_neurax3}*surf}
    addmsg HN4_neurax3/h HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/h  VOLTAGE Vm

    copy P_ron HN4_neurax3/P
    setfield HN4_neurax3/P Gbar {{G_P_HN4_neurax3}*surf}
    addmsg HN4_neurax3/P HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/P  VOLTAGE Vm

    copy CaF_ron HN4_neurax3/CaF
    setfield HN4_neurax3/CaF Gbar {{G_CaF_HN4_neurax3}*surf}
    addmsg HN4_neurax3/CaF HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/CaF  VOLTAGE Vm

    copy CaS_ron HN4_neurax3/CaS
    setfield HN4_neurax3/CaS Gbar {{G_CaS_HN4_neurax3}*surf}
    addmsg HN4_neurax3/CaS HN4_neurax3 CHANNEL Gk Ek
    addmsg HN4_neurax3 HN4_neurax3/CaS  VOLTAGE Vm

/*******************************AXON*******************************/

    len = 200.00e-6
    dia = 2.00e-6
    surf = len*dia*{PI}
    if (!({exists HN4_axon}))
        create compartment HN4_axon
    end
    setfield HN4_axon Cm {{CM}*surf} Ra {4.0*{RA}*len/(dia*dia*{PI})}  \
        Em {ELEAK} initVm {EREST_ACT} Rm {{HN4_AXON_RM}/surf} inject 0.0  \
        dia {dia} len {len}

//   axon has K1, K2, A, Na currents

    copy K1_ron HN4_axon/K1
    setfield HN4_axon/K1 Gbar {{G_K1_HN4_axon}*surf}
    addmsg HN4_axon/K1 HN4_axon CHANNEL Gk Ek
    addmsg HN4_axon HN4_axon/K1  VOLTAGE Vm

    copy A_ron HN4_axon/A
    setfield HN4_axon/A Gbar {{G_A_HN4_axon}*surf}
    addmsg HN4_axon/A HN4_axon CHANNEL Gk Ek
    addmsg HN4_axon HN4_axon/A  VOLTAGE Vm

    copy K2_ron HN4_axon/K2
    setfield HN4_axon/K2 Gbar {{G_K2_HN4_axon}*surf}
    addmsg HN4_axon/K2 HN4_axon CHANNEL Gk Ek
    addmsg HN4_axon HN4_axon/K2  VOLTAGE Vm

    copy Na_ron HN4_axon/Na
    setfield HN4_axon/Na Gbar {{G_Na_HN4_axon}*surf}
    addmsg HN4_axon/Na HN4_axon CHANNEL Gk Ek
    addmsg HN4_axon HN4_axon/Na  VOLTAGE Vm

end


// actual code

pushe library
make_HN4_comps
pope
