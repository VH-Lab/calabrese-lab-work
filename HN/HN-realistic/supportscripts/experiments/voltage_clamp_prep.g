

function voltage_clamp_prep
include /home/vanhoosr/HN/HN-realistic/supportscripts/vclamp_tools.g

        holding_voltage_on {voltage_clamp_path} {vc1_value} // add the clamp

        if ({voltage_clamp_use_HSolve})
           create hsolve {voltage_clamp_HSpath}
           setfield {voltage_clamp_HSpath} path {voltage_clamp_HSsolve}
           call {voltage_clamp_HSpath} SETUP
           setmethod {voltage_clamp_intmeth}
           reset
        else 
           setmethod {voltage_clamp_intmeth}
        end

        step {vc1_Ton} -time
        triangle_voltage {voltage_clamp_path} {vc2_value} {vc2_triamax} \
               {vc2_steptime}
        step {vc2_steptime} -time
        voltage_clamp_off {voltage_clamp_path}
end

