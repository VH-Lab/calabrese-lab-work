//genesis

/***********************************************************************
**                                                                    **
**  Compartments.g : compartment definition file, neuron builder kit  **
**                                                                    **
**      By E. De Schutter, Nov 1990                                   **
**      Modified June 1990                                            **
**                                                                    **
**	Modified by D. Beeman for GENESIS 2.0,  April 1995                **
**	Modified by D. Jaeger for compartment with calcium shell, Feb. 98 **
************************************************************************/

/* FUNCTIONS TO MAKE DEFAULT LIBRARY COMPARTMENTS */

// NOTE: Previous (GENESIS 1.*) versions assumed that global variables
// for RM, CN, RA and EREST_ACT had been previously declared and set
// This is no longer necessary

function make_cylind_compartment
        // These default compartment parameters can be overridden by readcell
	float RM = 0.33333      // specific membrane resistance (ohms m^2)
	float CM = 0.01         // specific membrane capacitance (farads/m^2)
	float RA = 0.3          // specific axial resistance (ohms m)
	float EREST_ACT = -0.07 // resting membrane potential (volts)
	float	len = 100.0e-6
	float	dia = 2.0e-6
	float PI = 3.14159
	float surface = len * dia * PI

	if (!{exists compartment})
		create	compartment compartment
	end
	setfield compartment \
		Cm		{CM * surface} \		// F
		Ra		{4.0*RA*len / (dia*dia*PI)} \	// ohm
		Em  	{EREST_ACT} \			// V
		Rm		{RM / surface} \ 		// ohm
                dia             {dia} \
		len		{len} \	
		inject		0.0
end

function make_cashell_compartment
    // These default compartment parameters can be overridden by readcell
	float RM = 0.33333      // specific membrane resistance (ohms m^2)
	float CM = 0.01         // specific membrane capacitance (farads/m^2)
	float RA = 0.3          // specific axial resistance (ohms m)
	float EREST_ACT = -0.07 // resting membrane potential (volts)
	float	len = 50.0e-6
	float	dia = 5.0e-6
	float PI = 3.14159
	float surface = len * dia * PI
	float shell_thick = 0.2e-6
	float shell_dia = 2 * {shell_thick}
	float shell_vol = (3*dia*dia*shell_dia - 3*dia*shell_dia*shell_dia + shell_dia*shell_dia*shell_dia)*{PI}/6.0

	if (!{exists comp_Ca})
		create	compartment comp_Ca
	end
	setfield comp_Ca \
		Cm		{CM * surface} \		// F
		Ra		{4.0*RA*len / (dia*dia*PI)} \	// ohm
		Em  	{EREST_ACT} \			// V
		Rm		{RM / surface} \ 		// ohm
                dia             {dia} \
		len		{len} \	
		inject		0.0
	create Ca_concen comp_Ca/Ca_pool
	setfield comp_Ca/Ca_pool tau 5e-3 \
		B {1.0/(2e7*shell_vol)} Ca_base 1e-5 \
		thick {shell_thick}
	create nernst comp_Ca/Ca_nernst
	setfield comp_Ca/Ca_nernst Cin 1e-4 Cout 2.4 valency 2 \
		scale 1.0 T 37
	addmsg comp_Ca/Ca_pool comp_Ca/Ca_nernst CIN Ca

	// add Ca currents and Ca-dep K current to make it interesting
	copy gp_CaT comp_Ca/CaT
	setfield comp_Ca/CaT Gbar {100 * {surface}}
	addmsg comp_Ca comp_Ca/CaT VOLTAGE Vm
	addmsg comp_Ca/CaT comp_Ca CHANNEL Gk Ek
	addmsg comp_Ca/CaT comp_Ca/Ca_pool I_Ca Ik
	addmsg comp_Ca/Ca_nernst comp_Ca/CaT EK E
	copy gp_CaP comp_Ca/CaP
	setfield comp_Ca/CaP Gbar {160 * {surface}}
	addmsg comp_Ca comp_Ca/CaP VOLTAGE Vm
	addmsg comp_Ca/CaP comp_Ca CHANNEL Gk Ek
	addmsg comp_Ca/CaP comp_Ca/Ca_pool I_Ca Ik
	addmsg comp_Ca/Ca_nernst comp_Ca/CaP EK E
	copy gp_K2 comp_Ca/K2
	setfield comp_Ca/K2 Gbar {8 * {surface}}
	addmsg comp_Ca comp_Ca/K2 VOLTAGE Vm
	addmsg comp_Ca/K2 comp_Ca CHANNEL Gk Ek
	addmsg comp_Ca/Ca_pool comp_Ca/K2 CONCEN Ca
	copy gp_KC comp_Ca/KC
	setfield comp_Ca/KC Gbar {100 * {surface}}
	addmsg comp_Ca comp_Ca/KC VOLTAGE Vm
	addmsg comp_Ca/KC comp_Ca CHANNEL Gk Ek
	addmsg comp_Ca/Ca_pool comp_Ca/KC CONCEN Ca
end

function make_cylind_symcompartment
        // These default compartment parameters can be overridden by readcell
	float RM = 0.33333      // specific membrane resistance (ohms m^2)
	float CM = 0.01         // specific membrane capacitance (farads/m^2)
	float RA = 0.3          // specific axial resistance (ohms m)
	float EREST_ACT = -0.07 // resting membrane potential (volts)
	float	len = 100.0e-6
	float	dia = 2.0e-6
	float PI = 3.14159
	float surface = len * dia * PI

	if (!{exists symcompartment})
		create	symcompartment symcompartment
	end
	setfield symcompartment \
		Cm		{CM * surface} \		// F
		Ra		{4.0*RA*len / (dia*dia*PI)} \	// ohm
		Em  	{EREST_ACT} \			// V
		Rm		{RM / surface} \ 		// ohm
                dia             {dia} \
		len		{len} \	
		inject		0.0

end

/******************************************************************************/
/* These functions are included for compatibility with older neurokit
**  versions, one does not need to call them anymore though! */

function make_sphere_compartment
        // These default compartment parameters can be overridden by readcell
	float RM = 0.33333      // specific membrane resistance (ohms m^2)
	float CM = 0.01         // specific membrane capacitance (farads/m^2)
	float RA = 0.3          // specific axial resistance (ohms m)
	float EREST_ACT = -0.07 // resting membrane potential (volts)
	float	dia = 20.0e-6
	float PI = 3.14159
	float surface = dia * dia * PI

	if (!{exists compartment_sphere})
		create	compartment compartment_sphere
	end
	setfield compartment_sphere \
		Cm		{CM * surface} \	// F
		Ra		{8.0*RA / (dia*PI)} \	// ohm
		Em  	        {EREST_ACT} \			// V
		Rm		{RM / surface} \ 		// ohm
                dia             {dia} \
		len		0.0 \	
		inject		0.0
end

function make_sphere_symcompartment
        // These default compartment parameters can be overridden by readcell
	float RM = 0.33333      // specific membrane resistance (ohms m^2)
	float CM = 0.01         // specific membrane capacitance (farads/m^2)
	float RA = 0.3          // specific axial resistance (ohms m)
	float EREST_ACT = -0.07 // resting membrane potential (volts)
	float	dia = 20.0e-6
	float PI = 3.14159
	float surface = dia * dia * PI

	if (!{exists symcompartment_sphere})
		create	symcompartment symcompartment_sphere
	end
	setfield symcompartment_sphere \
		Cm		{CM * surface} \		// F
		Ra		{8.0*RA / (dia*PI)} \	// ohm
		Em  	        {EREST_ACT} \			// V
		Rm		{RM / surface} \ 		// ohm
                dia             {dia} \
		len		0.0   \	
		inject		0.0
end
