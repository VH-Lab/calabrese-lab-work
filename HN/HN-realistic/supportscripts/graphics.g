// Script to put up some basic graphics for cells like HN4L.

//    tmax             -  the time to step upon hitting the "run" button.

float tmax = 2

function make_control
    create xform /control [10,50,250,145]
    create xlabel /control/label -hgeom 50 -bg cyan -label "CONTROL PANEL"
    create xbutton /control/RESET -wgeom 33%       -script reset
    create xbutton /control/RUN  -xgeom 0:RESET -ygeom 0:label -wgeom 33% \
         -script step_tmax
    create xbutton /control/QUIT -xgeom 0:RUN -ygeom 0:label -wgeom 34% \
        -script quit
    create xdialog /control/InjectS -label "Soma Inject" \
                -value 0.0 -script "set_injectS <widget>"
    create xdialog /control/InjectD -label "Dendrite_1 Inject" \
                -value 0.0 -script "set_injectD <widget>"
    create xdialog /control/InjectN -label "Neurite_0 Inject" \
                -value 0.0 -script "set_injectD <widget>"
    create xdialog /control/InjectA -label "Axon_14 Inject" \
                -value 0.0 -script "set_injectA <widget>"
    xshow /control
end

function step_tmax
    step {tmax} -time
end

function set_injectS(dialog)
    str dialog
    setfield /HN4L/soma inject {getfield {dialog} value}
end

function set_injectN(dialog)
    str dialog
    setfield /HN4L/P1B2B2B2B2B2B2B2B2B2c0 inject {getfield {dialog} value}
end

function set_injectA(dialog)
    str dialog
    setfield /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30 inject {getfield {dialog} value}
end

function set_injectD(dialog)
    str dialog
    setfield /HN4L/P1B2B2B2B2B2B2B1B2B1B2B2B2B2B2B1c0 inject {getfield {dialog} value}
end

function make_Vmgraphs(graphic_clock)
//    graphic_clock    -  an integer holding the clock number to use for plots
    float vmin = -0.100
    float vmax = 0.05
    create neutral /data
    pushe /data
        create xform soma_data [265,50,350,350]
        create xlabel soma_data/label -hgeom 10% -label "HN4Lmc Model"
        create xgraph soma_data/voltage  -hgeom 90%  -title "Soma Potential"
        useclock soma_data/voltage {graphic_clock}
        setfield ^ XUnits sec YUnits Volts
        setfield ^ xmax {tmax} ymin {vmin} ymax {vmax}
        xshow soma_data

        create xform neurite1_data [265,50,350,350]
        create xlabel neurite1_data/label -hgeom 10% -label "HN4Lmc Model"
        create xgraph neurite1_data/voltage  -hgeom 90%  -title "Neurite_1 Potential"
        useclock neurite1_data/voltage {graphic_clock}
        setfield ^ XUnits sec YUnits Volts
        setfield ^ xmax {tmax} ymin {vmin} ymax {vmax}
        xshow neurite1_data

        create xform neurite0_data [265,50,350,350]
        create xlabel neurite0_data/label -hgeom 10% -label "HN4Lmc Model"
        create xgraph neurite0_data/voltage  -hgeom 90%  -title "Neurite_0 Potential"
        useclock neurite0_data/voltage {graphic_clock}
        setfield ^ XUnits sec YUnits Volts
        setfield ^ xmax {tmax} ymin {vmin} ymax {vmax}
        xshow neurite0_data

        create xform axon14_data [265,50,350,350]
        create xlabel axon14_data/label -hgeom 10% -label "HN4Lmc Model"
        create xgraph axon14_data/voltage  -hgeom 90%  -title "Axon_14 Potential"
        useclock axon14_data/voltage {graphic_clock}
        setfield ^ XUnits sec YUnits Volts
        setfield ^ xmax {tmax} ymin {vmin} ymax {vmax}
        xshow axon14_data
    pope
end

function AddGraphicMessages
     addmsg /HN4L/soma /data/soma_data/voltage PLOT Vm *volts *red
     addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2c0  /data/neurite0_data/voltage PLOT Vm *volts *blue
     addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2c0 /data/neurite1_data/voltage PLOT Vm *volts *green
     addmsg /HN4L/P1B2B2B2B2B2B2B2B2B2B1B2B2B2B2B2B2B2B2B2B2B2B2B2B2B2c30  /data/axon14_data/voltage PLOT Vm *volts *black
end
