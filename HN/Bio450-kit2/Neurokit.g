//genesis
echo " "
echo " "
echo " "
echo "     **************************************************************"
echo "     **                                                          **"
echo "     **                 NEURON SIMULATION UTILITY                **"
echo "     **                                                          **"
echo "     **  By Upinder S. Bhalla, Caltech, May 1990, Jan,Jul 1991   **"
echo "     **        Embellishments by Erik De Schutter, Dec 1990      **"
echo "     **                                                          **"
echo "     **************************************************************"
echo " "
echo " "
echo " "

/*****************************************************************************/

/* always include these default definitions! */
include defaults 

/* userprefs is for loading the preferred set of prototypes into
** the library and assigning new values to the defaults.
** A customised copy of userprefs.g usually lives in  the local
** directory where the simulation is going to be run from */
include bio450prefs

/* create the neurokit objects and display the title bar */
include xall 

