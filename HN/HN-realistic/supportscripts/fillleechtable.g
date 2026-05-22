
/*
** functions for filling tab channels for Leeches
*/

function FillTableTau_Leech(gate, table, A, B, C, Shift, E)
//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint
//Fills tau table in a sigmoidal manner
    str gate, table
    int i=1
    float A, B, C, E, Shift, value, tmp
     for (i = 0; i <= 100; i = {i} + 1)
        tmp ={C}*((-.100+.0015*i)-{Shift}-{E})
        value = {A}+{B}/(1+{exp {tmp}})
	setfield {gate} {table}->table[{i}] {value}
     end
end

function FillTableTau_Na_Leech(gate, table, A, B, C, Shift, E)
//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint
//Fill tau table with flat edges and a hump in the middle
    str gate, table
    int i=1
    float A, B, C, E, Shift, value, tmp, hump_scale
    hump_scale = .01

   // A ~= high value, A + B ~= low value, middle values determined by function

     for (i = 0; i <= 100; i = {i} + 1)
        tmp ={C}*((-.100+.0015*i)-{Shift}-{E})
        value={A}+{B}/(1+{exp {tmp}})+{hump_scale}*2/({exp {tmp}}+{exp {-tmp}})
        //       sigmoidal part       +    hump part with drop-off
	setfield {gate} {table}->table[{i}] {value}
     end
end


function FillTableTau_CaF_Leech(gate, table)
  str gate
  str table
  int i
  float value
  for (i = 0; i <= 100; i = {i} + 1)
   //   .011 .024
value = .011+.024*2/({exp {-330*(-.100+.0015*i+.0467)}}+{exp {330*(-.100+.0015*i+.0467)}})
   setfield {gate} {table}->table[{i}] {value}
  end
end



function FillTableInf_Leech(gate, table, A, B, C, Shift, E)
//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint
    str gate
    str table
    int i=1
    float A, B, C, E, Shift, value, tmp
  	for (i = 0; i <= 100; i = i + 1)
        tmp ={C}*((-.100+.0015*i)-{Shift}-{E})
        value = {A}+{B}/(1+{exp {tmp}}) 
  	setfield {gate} {table}->table[{i}] {value}
    end
end

function FillTableInf_h_Leech(gate, table, A, B, C, Shift, E)
//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E--midpoint
    str gate
    str table
    int i=1
    float A, B, C, E, Shift, value, tmp
  	for (i = 0; i <= 100; i = i + 1)
        tmp ={C}*((-.100+.0015*i)-{Shift}-{E})
        value = {A}+{B}/(1+2.0*{exp {tmp}}+{exp {500*((-.100+.0015*i)+.047)}}) 
  	setfield {gate} {table}->table[{i}] {value}
    end
end

function FillTableTau_KF_Leech(gate, table, A, B, C, Shift, E)
//A -- constant, B--- amplitude, C-- slope, Shift---nshift, E-- midpoint
    str gate
    str table
    int i=1
    float A, B, C, E, Shift, value, tmp, replace, replace2  
    // replace = .02   
    replace =-2.2
    // replace2 = 300
    replace2 = 100
     for (i = 0; i <= 100; i = {i} + 1)
        tmp ={C}*((-.100+.0015*i)-{Shift}-{E})
        value = ({A}+{B}/(1+{exp {tmp}}))  \      
           +{replace}*2/({exp {replace2*(-.100+.0015*i-{Shift}+.040)}}+ \
           {exp {-replace2*(-.100+.0015*i-{Shift}+.040)}})
//        echo {i}, {value}
	setfield {gate} {table}->table[{i}] {value}
     end
end













