// genesis

user_syntype1 = "NA"
user_syntype2 = "NA2"
user_intmethod = 11
user_yoffset1 = 0.1
user_yoffset2 = 0.0
user_dt = 1.0e-5
user_help = "README"
user_cell = "/cell"
user_pfile = "cellstart.p"
user_name = "Bio450 Student"

echo Using Bio450 preferences

float dt = 1.0e-5

user_inject = 1.0; str inject_comp = "soma"

/* channel parameters */

/* synapses */
// none yet!


/**********************************************************************
**
**	1	Including script files for prototype functions
**
**********************************************************************/

/* file for standard compartments */
include compartments 


/* files for Bio450 simulations */
addstandardcomps  // the standard compartments
include leechchanparams.g // some parameters for the leech channels
include protoleech // the leech channels
ce /library
include thalchan.g // the thalocortical channels
include hh_tchan.g
make_Na_squid_tab
make_Na_sej_tab
make_Na_hh_tchan
//make_K_squid_tab
//make_K_lgn_hh
//make_K_lgn_tab
//make_Ca_lgn_hh
//make_Ca_sej_tab
//make_H_lgn_tab
//make_K_leak
ce /
