// genesis

echo Adding LEECH CHANNELS to the library!

/* channels*/
include leechchan // the guts to make the channels

/* file for standard compartments */
include compartments 

function HNaddchannels

   pushe /library

/* These are the standard leech channels used in .p files */
   if ({use_Na_ron})
     make_Na_ron
   else if ({use_Na_new})
        make_Na_new
        end
   end
   make_K1_ron
   make_K2_ron
   make_A_ron
   make_h_ron
   make_CaF_ron
   make_CaS_ron
   make_P_ron

   pope

end
