v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 -2040 -750 -1240 -350 {flags=graph,unlocked
ypos1=0
ypos2=2
divy=5
unity=1
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0
node=ph(ampout)
color=4
dataset=-1
unitx=1
logx=1
logy=0
subdivy=1
x1=-1.110223e-16
x2=12
y1=-180
autoload=1
sim_type=ac
y2=180}
B 2 -1150 -750 -350 -350 {flags=graph,unlocked
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=-6
x2=6
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0
node="\\"ampout db20()\\""
color=4
dataset=-1
unitx=1
logx=1
logy=0
y1=-34
autoload=1
sim_type=ac
y2=76
hilight_wave=0}
B 2 50 -660 850 -260 {flags=graph
y1=0.4
y2=2.4
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=-5e-06
x2=5e-06
divx=5
subdivx=4
xlabmag=1.0
ylabmag=1.0
dataset=-1
unitx=1
logx=0
logy=0
color="4 7 8"
node="v(integrate_out)
i(@r1[i])
i(integrate_out)"}
N -610 -130 -610 -110 {lab=vdd}
N -530 -130 -530 -110 {lab=vss}
N -610 -50 -610 -30 {lab=GND}
N -530 -50 -530 -30 {lab=GND}
N 160 -10 240 -10 {lab=vdd}
N 240 -20 240 -10 {lab=vdd}
N 160 10 250 10 {lab=vss}
N 160 30 220 30 {lab=#net1}
N 190 30 190 40 {lab=#net1}
N 190 100 190 110 {lab=vss}
N 140 110 190 110 {lab=vss}
N 280 30 300 30 {lab=integrate_out}
N -990 -60 -990 -40 {lab=GND}
N -990 -140 -990 -120 {lab=v1_inv}
N 70 -10 160 -10 {lab=vdd}
N 70 10 160 10 {lab=vss}
N 70 30 160 30 {lab=#net1}
N -310 -10 -230 -10 {lab=v1_inv}
N -310 20 -270 20 {lab=v2_inv}
N -270 10 -270 20 {lab=v2_inv}
N -270 10 -230 10 {lab=v2_inv}
N -310 50 -260 50 {lab=v3_inv}
N -260 30 -260 50 {lab=v3_inv}
N -260 30 -230 30 {lab=v3_inv}
N -860 -60 -860 -40 {lab=GND}
N -860 -140 -860 -120 {lab=v2_inv}
N -740 -60 -740 -40 {lab=GND}
N -740 -140 -740 -120 {lab=v3_inv}
N -1000 -160 -990 -160 {lab=v1_inv}
N -990 -160 -990 -140 {lab=v1_inv}
N -870 -160 -860 -160 {lab=v2_inv}
N -860 -160 -860 -140 {lab=v2_inv}
N -750 -160 -740 -160 {lab=v3_inv}
N -740 -160 -740 -140 {lab=v3_inv}
C {devices/code.sym} -810 90 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {vsource.sym} -530 -80 0 0 {name=V2 value=0 savecurrent=false}
C {lab_wire.sym} -610 -130 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_wire.sym} -530 -130 0 1 {name=p2 sig_type=std_logic lab=vss}
C {gnd.sym} -610 -30 0 0 {name=l1 lab=GND}
C {gnd.sym} -530 -30 0 0 {name=l2 lab=GND}
C {lab_wire.sym} 240 -20 0 0 {name=p3 sig_type=std_logic lab=vdd}
C {lab_wire.sym} 250 10 0 1 {name=p4 sig_type=std_logic lab=vss}
C {res.sym} 250 30 1 0 {name=R1
value=500
footprint=1206
device=resistor
m=1}
C {capa.sym} 190 70 0 0 {name=C1
m=1
value=5p
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 140 110 0 1 {name=p7 sig_type=std_logic lab=vss}
C {opin.sym} 300 30 0 0 {name=p8 lab=integrate_out
}
C {vsource.sym} -610 -80 0 0 {name=V1 value=3.3 savecurrent=false}
C {ipin.sym} -310 -10 0 0 {name=p6 lab=v1_inv
}
C {gnd.sym} -990 -40 0 0 {name=l3 lab=GND}
C {devices/simulator_commands_shown.sym} -1640 90 0 0 {name=COMMANDS2
simulator=xyce
only_toplevel=false 
value="
vvgnd GND 0 dc 0
* .op
.ac dec 10 1 10e6
* .tran 1e-15 6e-12 0 1e-15
* .print dc format=raw
* + file=testbench.raw v(*) i(*)
.print ac format=raw
+ file=testbench.raw v(*) i(*)
*.print tran format=raw
* + file=testbench.raw v(*) i(*)
"}
C {devices/simulator_commands_shown.sym} -2010 70 0 0 {name=COMMANDS1
simulator=ngspice
only_toplevel=false 
value="
.include testbench.save
.option reltol=1e-5
+  abstol=1e-14 savecurrents
.control
  save all
  op
  remzerovec 
  write testbench.raw
  set appendwrite
  ac dec 10 1 10e6
  remzerovec
  write testbench.raw
  tran 0.1n 2u
  write testbench.raw
.endc
"}
C {devices/launcher.sym} -1140 80 0 0 {name=h5
descr="Generate .save lines" 
tclcommand="write_data [save_fet_params] $netlist_dir/[file rootname [file tail [xschem get current_name]]].save
textwindow $netlist_dir/[file rootname [file tail [xschem get current_name]]].save
"
}
C {devices/launcher.sym} -1140 130 0 0 {name=h3
descr="Netlist & sim" 
tclcommand="xschem netlist; xschem simulate"}
C {devices/launcher.sym} -1140 180 0 0 {name=h1
descr="Annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op"
}
C {devices/launcher.sym} -1140 240 0 0 {name=h4 
descr="Load/unload
AC waveforms" 
tclcommand="
xschem raw_read $netlist_dir/testbench.raw ac
"
}
C {devices/launcher.sym} -1140 310 0 0 {name=h2 
descr="Load/unload
TRAN waveforms" 
tclcommand="
xschem raw_read $netlist_dir/testbench.raw tran
"
}
C {sqwsource.sym} -990 -90 0 0 {name=V3 vhi=3.3 freq=10e6}
C {ipin.sym} -310 20 0 0 {name=p5 lab=v2_inv
}
C {ipin.sym} -310 50 0 0 {name=p9 lab=v3_inv
}
C {gnd.sym} -860 -40 0 0 {name=l4 lab=GND}
C {sqwsource.sym} -860 -90 0 0 {name=V4 vhi=2.5 freq=5e6}
C {gnd.sym} -740 -40 0 0 {name=l5 lab=GND}
C {sqwsource.sym} -740 -90 0 0 {name=V5 vhi=1.0 freq=1e6}
C {ipin.sym} -1000 -160 0 0 {name=p10 lab=v1_inv
}
C {ipin.sym} -870 -160 0 0 {name=p11 lab=v2_inv
}
C {ipin.sym} -750 -160 0 0 {name=p12 lab=v3_inv
}
C {devices/launcher.sym} -610 320 0 0 {name=h17 
descr="Load waves" 
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw tran
"
}
C {funintegrator.sym} -80 10 0 0 {name=x1}
