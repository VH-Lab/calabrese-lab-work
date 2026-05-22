// genesis

setenv SIMPATH {getenv SIMPATH} ../HN-realistic/supportscripts

user_syntype1 = "NA"
user_syntype2 = "NA2"
user_intmethod = 11
user_yoffset1 = 0.1
user_yoffset2 = 0.0
user_dt = 1.0e-4
user_help = "README"
user_cell = "/HN4L"
user_pfile = "/home/vanhoosr/HN/HN-realistic/pfiles/hn4-1.abs-hierarchial5.p"
user_name = "Steve"

echo Using HN ver1 preferences

float dt = 1.0e-5

user_inject = 1.0; str inject_comp = "soma"

/* channel parameters */

include ../HN-realistic/params/HN4p-Andrew2 // parameters 

/* synapses */
// none yet!


/**********************************************************************
**
**	1	Including script files for prototype functions
**
**********************************************************************/

/* file for standard compartments */
include compartments 


/* files for HN simulation */
addstandardcomps  // the standard compartments
include protoleech // the leech channels
include HN4comp     // the HN4 set of compartments

