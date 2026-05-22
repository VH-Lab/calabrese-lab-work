// One compartment .p file
// Control lines start with '*'. Valid control options are 
// *relative 			- relative coords.
// *absolute			- absolute coords.
// *asymmetric			- use asymmetric compartments
// *symmetric			- use symmetric compartments

// #	name	parent		x	y	z	d	ch	dens	ch	dens...
// *hsolve

*asymmetric
*absolute

*set_compt_param	RM	4.0
*set_compt_param	RA	0.5
*set_compt_param	CM	0.01

   soma		none		0	0	28	19	Na_mit_hh	0.3e3	K_mit_hh	0.8e3   gp_CaT    .5e1     gp_h1   .5e1   gp_h2     .5e1
