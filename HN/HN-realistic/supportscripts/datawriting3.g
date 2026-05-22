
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

