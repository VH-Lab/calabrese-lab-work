
function conn_mirror(path1, path2, synname, spikename, usesyngrad, syngrad)
   str path1, path2, synname, spikename

   str name, name2;

   foreach name ({ el {path1}/##[][TYPE=compartment] })
      name2 = {strsub {name} {path1} {path2}}
      if ({exists {name}/{synname}})
         addmsg {name}/{spikename} {name2}/{synname} SPIKE
         addmsg {name2}/{spikename} {name}/{synname} SPIKE
         if ({usesyngrad})
             addmsg {name}/CaF {name2}/{syngrad} CAF Ik
             addmsg {name}/CaS {name2}/{syngrad} CAS Ik
             addmsg {name} {name2}/{syngrad} VOLTAGE Vm
             addmsg {name2}/CaF {name}/{syngrad} CAF Ik
             addmsg {name2}/CaS {name}/{syngrad} CAS Ik
             addmsg {name2} {name}/{syngrad} VOLTAGE Vm
         end
      end
   end

end

