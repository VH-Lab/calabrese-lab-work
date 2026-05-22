
if (save_first_N>=1)
   save_compt_data {comp1save} {comp1dpath} {comp1savefname} \
         {comp1saveI} {comp1saveG} {save_clock}
   if ({twocells}) 
      save_compt_data {comp1Osave} {comp1Odpath} {comp1Osavefname} \
            {comp1OsaveI} {comp1OsaveG} {save_clock}
   end
end

if (save_first_N>=2)
   save_compt_data {comp2save} {comp2dpath} {comp2savefname} \
         {comp2saveI} {comp2saveG} {save_clock}
   if ({twocells}) 
      save_compt_data {comp2Osave} {comp2Odpath} {comp2Osavefname} \
            {comp2OsaveI} {comp2OsaveG} {save_clock}
   end
end

if (save_first_N>=3)
   save_compt_data {comp3save} {comp3dpath} {comp3savefname} \
         {comp3saveI} {comp3saveG} {save_clock}
   if ({twocells}) 
      save_compt_data {comp3Osave} {comp3Odpath} {comp3Osavefname} \
            {comp3OsaveI} {comp3OsaveG} {save_clock}
   end
end

if (save_first_N>=4)
   save_compt_data {comp4save} {comp4dpath} {comp4savefname} \
         {comp4saveI} {comp4saveG} {save_clock}
   if ({twocells}) 
      save_compt_data {comp4Osave} {comp4Odpath} {comp4Osavefname} \
            {comp4OsaveI} {comp4OsaveG} {save_clock}
   end
end

if (save_first_N>=5)
   save_compt_data {comp5save} {comp5dpath} {comp5savefname} \
         {comp5saveI} {comp5saveG} {save_clock}
   if ({twocells}) 
      save_compt_data {comp5Osave} {comp5Odpath} {comp5Osavefname} \
            {comp5OsaveI} {comp5OsaveG} {save_clock}
   end
end

