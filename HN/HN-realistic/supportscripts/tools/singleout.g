function save_compt_data

   // first, find a suitable GENESIS path to use
   int so = 0;
   while (exists {"/output/singleout" @ so}) so = so + 1;
   fpath = "/output/singleout" @ so
   create asc_file {fpath}
   useclock {fpath} {singleout_clock_number}
   addmsg {singleout_output_path} {fpath} SAVE Vm
   if ({singleout_output_current}) 
      addmsg {singleout_output_path} {fpath} SAVE Im
   end
   if ({singleout_output_conductances})
      foreach name ( {el {a}/##[][CLASS=channel]} )
         addmsg {name} {fpath} SAVE Gk
      end
   end
   setfield {fpath} leave_open 1 flush 1 filename {filenm} append 1
   enable {fpath}
end
