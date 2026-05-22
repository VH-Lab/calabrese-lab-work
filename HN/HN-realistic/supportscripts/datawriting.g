
function save_soma_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-soma.dat";

   create asc_file /output/soma_data
   useclock /output/soma_data {dataclock}
   addmsg /HN4L/soma /output/soma_data SAVE Vm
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
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0 /output/neurite_data SAVE Vm
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/K1 /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/K2 /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/A /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/Na /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/P /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/CaS /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/CaF /output/neurite_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0/h /output/neurite_data SAVE Gk
   setfield /output/neurite_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/neurite_data
end

function save_axon_data(name, dataclock)
   str name;
   int dataclock;

   str filenm = name @ "-axon.dat";

   create asc_file /output/axon_data
   useclock /output/axon_data {dataclock}
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30 /output/axon_data SAVE Vm
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30/K1 /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30/K2 /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30/A /output/axon_data SAVE Gk
   addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30/Na /output/axon_data SAVE Gk
   setfield /output/axon_data leave_open 1 flush 1 filename {filenm} append 1
   enable /output/axon_data
end
