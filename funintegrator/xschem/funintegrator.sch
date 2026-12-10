v {xschem version=3.4.8RC file_version=1.2}
G {}
K {}
V {}
S {}
F {}
E {}
N 90 -590 90 -540 {lab=VDD}
N 90 -480 90 -450 {lab=#net1}
N 90 -440 170 -440 {lab=#net1}
N 90 -450 90 -440 {lab=#net1}
N 20 -440 90 -440 {lab=#net1}
N 20 -380 20 -340 {lab=#net2}
N 170 -380 170 -340 {lab=integrate_out}
N 20 -280 20 -260 {lab=VSS}
N 20 -260 170 -260 {lab=VSS}
N 170 -280 170 -260 {lab=VSS}
N 100 -260 100 -220 {lab=VSS}
N 60 -310 130 -310 {lab=#net2}
N 100 -350 100 -310 {lab=#net2}
N 20 -360 100 -360 {lab=#net2}
N 100 -360 100 -350 {lab=#net2}
N -60 -410 -20 -410 {lab=#net3}
N 210 -410 250 -410 {lab=VSS}
N 170 -360 310 -360 {lab=integrate_out}
N -160 -510 50 -510 {lab=#net4}
N -200 -560 90 -560 {lab=VDD}
N -200 -560 -200 -540 {lab=VDD}
N -200 -480 -200 -460 {lab=#net4}
N -200 -460 -130 -460 {lab=#net4}
N -130 -510 -130 -460 {lab=#net4}
N -250 -460 -250 -440 {lab=#net4}
N -250 -460 -200 -460 {lab=#net4}
N -250 -380 -250 -350 {lab=VSS}
N -300 -410 -270 -410 {lab=VSS}
N -300 -410 -300 -370 {lab=VSS}
N -300 -370 -250 -370 {lab=VSS}
N -20 -720 -20 -460 {lab=#net3}
N -30 -460 -20 -460 {lab=#net3}
N -30 -460 -30 -410 {lab=#net3}
N 230 -720 230 -450 {lab=integrate_out}
N 230 -450 330 -450 {lab=integrate_out}
N 330 -450 330 -390 {lab=integrate_out}
N 270 -390 330 -390 {lab=integrate_out}
N 270 -390 270 -360 {lab=integrate_out}
N -270 -290 -240 -290 {lab=v1_inv}
N -180 -290 -100 -290 {lab=#net3}
N -100 -410 -100 -290 {lab=#net3}
N -100 -410 -60 -410 {lab=#net3}
N -210 -360 -210 -310 {lab=VSS}
N -250 -360 -210 -360 {lab=VSS}
N 230 -850 230 -720 {lab=integrate_out}
N -310 -290 -270 -290 {lab=v1_inv}
N -310 -130 -240 -130 {lab=v2_inv}
N -310 30 -240 30 {lab=v3_inv}
N -210 -10 -210 10 {lab=VSS}
N -260 -10 -210 -10 {lab=VSS}
N -210 -170 -210 -150 {lab=VSS}
N -270 -170 -210 -170 {lab=VSS}
N -180 -130 -110 -130 {lab=#net3}
N -110 -130 -100 -130 {lab=#net3}
N -100 -290 -100 -130 {lab=#net3}
N -180 30 -100 30 {lab=#net3}
N -100 -130 -100 30 {lab=#net3}
N -20 -1050 70 -1050 {lab=#net3}
N -20 -1050 -20 -720 {lab=#net3}
N 100 -1110 100 -1070 {lab=VSS}
N 130 -1050 230 -1050 {lab=integrate_out}
N 230 -1050 230 -850 {lab=integrate_out}
N 130 -870 230 -870 {lab=integrate_out}
N -20 -870 70 -870 {lab=#net3}
C {iopin.sym} -460 -470 0 0 {name=p1 lab=VDD
}
C {iopin.sym} -460 -440 0 0 {name=p2 lab=VSS}
C {lab_wire.sym} 90 -590 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {ipin.sym} -310 -290 2 1 {name=p5 lab=v1_inv}
C {opin.sym} 310 -360 0 0 {name=p6 lab=integrate_out}
C {lab_wire.sym} -250 -350 0 0 {name=p7 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} -210 -290 1 0 {name=R3
L=0.71625
model=res_xhigh_po_5p73
spiceprefix=X
mult=1}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 70 -510 0 0 {name=M7
W=1
L=0.5
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet3_05v0_nvt.sym} 150 -310 0 0 {name=M8
W=1
L=0.9
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_05v0_nvt
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -180 -510 0 1 {name=M1
W=1
L=0.5
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 190 -410 0 1 {name=M3
W=1
L=0.5
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 -410 0 0 {name=M2
W=1
L=0.5
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet3_05v0_nvt.sym} 40 -310 0 1 {name=M4
W=1
L=0.9
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_05v0_nvt
spiceprefix=X
}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} 100 -1050 1 0 {name=R2
L=9.05
model=res_xhigh_po_5p73
spiceprefix=X
mult=1}
C {lab_wire.sym} 100 -1110 0 0 {name=p9 sig_type=std_logic lab=VSS}
C {lab_wire.sym} 250 -410 0 0 {name=p8 sig_type=std_logic lab=VSS}
C {lab_wire.sym} 100 -220 0 0 {name=p10 sig_type=std_logic lab=VSS}
C {ipin.sym} -310 -130 2 1 {name=p11 lab=v2_inv}
C {ipin.sym} -310 30 2 1 {name=p12 lab=v3_inv}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} -210 -130 1 0 {name=R4
L=1.4325
model=res_xhigh_po_5p73
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} -210 30 1 0 {name=R5
L=2.865
model=res_xhigh_po_5p73
spiceprefix=X
mult=1}
C {lab_wire.sym} -270 -170 0 0 {name=p13 sig_type=std_logic lab=VSS}
C {lab_wire.sym} -260 -10 0 0 {name=p14 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} -250 -410 2 1 {name=R6
L=2.865
model=res_xhigh_po_5p73
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 100 -870 1 0 {name=C1 model=cap_mim_m3_1 W=25 L=25 MF=4 spiceprefix=X}
