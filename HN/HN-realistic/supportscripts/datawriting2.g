
function save_compt_data(path, datapath, fname, writeI, writeG, dataclock)
   str path, datapath, fname;
   int writeI, writeG, dataclock;

   if (path!="")
      create asc_file {datapath}
      useclock {datapath} {dataclock}
      addmsg {path} {datapath} SAVE Vm
      if ({writeI})
         addmsg {path} {datapath} SAVE Im
      end
      if ({writeG})
         str name;
         foreach name ({ el {path}/##[][CLASS=channel] } )
            addmsg {name} {datapath} SAVE Gk
         end
      end
      setfield {datapath} leave_open 1 flush 1 filename {fname} append 1
      enable {datapath}
    end
end

function save_soma_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-soma.dat";

   create asc_file /output/soma_data
   useclock /output/soma_data {dataclock}
   addmsg /HN4L/soma /output/soma_data SAVE Vm
   addmsg /HN4L/soma /output/soma_data SAVE Im
   addmsg /HN4L/soma/K1 /output/soma_data SAVE Gk
   addmsg /HN4L/soma/K2 /output/soma_data SAVE Gk
   addmsg /HN4L/soma/A /output/soma_data SAVE Gk
   setfield /output/soma_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/soma_data
end

function save_neurite_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-neurite.dat";

   create asc_file /output/neurite_data
   useclock /output/neurite_data {dataclock}
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0 /output/neurite_data SAVE Vm
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0 /output/neurite_data SAVE Im
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/K1 /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/K2 /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/A /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/Na /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/P /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/CaS /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/CaF /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2c0/h /output/neurite_data SAVE Gk
   setfield /output/neurite_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/neurite_data
end

function save_axon_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-axon.dat";

   create asc_file /output/axon_data
   useclock /output/axon_data {dataclock}
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35 /output/axon_data SAVE Vm
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35 /output/axon_data SAVE Im
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35/K1 /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35/K2 /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35/A /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c35/Na /output/axon_data SAVE Gk
   setfield /output/axon_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/axon_data
end

function save_dendrite_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-dendrite.dat";

   create asc_file /output/dendrite_data
   useclock /output/dendrite_data {dataclock}
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0 /output/dendrite_data SAVE Vm
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0 /output/dendrite_data SAVE Im
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0/K1 /output/dendrite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0/K2 /output/dendrite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0/A /output/dendrite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0/CaS /output/dendrite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2c0/CaF /output/dendrite_data SAVE Gk
   setfield /output/dendrite_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/dendrite_data
end


function save_funcgen_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-funcgen.dat";

   create asc_file /output/funcgen_data
   useclock /output/funcgen_data {dataclock}
   addmsg /vclamp/funky /output/funcgen_data SAVE output
   setfield /output/funcgen_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/funcgen_data
end

function save_lowpass_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-lowpass.dat";

   create asc_file /output/lowpass_data
   useclock /output/lowpass_data {dataclock}
   addmsg /vclamp/lowpass /output/lowpass_data SAVE state
   setfield /output/lowpass_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/lowpass_data
end

function save_PID_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-PID.dat";

   create asc_file /output/PID_data
   useclock /output/PID_data {dataclock}
   addmsg /vclamp/PID /output/PID_data SAVE output
   setfield /output/PID_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/PID_data
end
