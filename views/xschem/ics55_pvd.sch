v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {ics55_pvd   /   ICS55} -240 -150 0 0 0.4 0.4 {layer=4}
C {iopin.sym} -240 0 0 0 {name=P0 lab=vdd}
C {iopin.sym} -240 40 0 0 {name=P1 lab=g}
C {iopin.sym} -240 80 0 0 {name=P2 lab=ref}
C {iopin.sym} -240 120 0 0 {name=P3 lab=vsense}
C {iopin.sym} -240 160 0 0 {name=P4 lab=en}
C {iopin.sym} -240 200 0 0 {name=P5 lab=out}
C {iopin.sym} -240 240 0 0 {name=P6 lab=s0}
C {iopin.sym} -240 280 0 0 {name=P7 lab=s1}
C {iopin.sym} -240 320 0 0 {name=P8 lab=s2}
C {iopin.sym} -240 360 0 0 {name=P9 lab=s3}
C {iopin.sym} -240 400 0 0 {name=P10 lab=s4}
C {iopin.sym} -240 440 0 0 {name=P11 lab=s5}
C {iopin.sym} -240 480 0 0 {name=P12 lab=s6}
C {iopin.sym} -240 520 0 0 {name=P13 lab=s7}
C {ics55_pr/nmod3p3_lp.sym} 0 0 0 0 {name=Mdisn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 -30 0 1 {name=L0_0 lab=enb}
C {lab_pin.sym} -20 0 0 0 {name=L0_1 lab=en}
C {lab_pin.sym} 20 30 0 1 {name=L0_2 lab=g}
N 20 0 175 0 {}
C {lab_pin.sym} 175 0 0 1 {name=L0_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 0 0 0 {name=Mdisp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 30 0 1 {name=L1_0 lab=enb}
C {lab_pin.sym} 380 0 0 0 {name=L1_1 lab=en}
C {lab_pin.sym} 420 -30 0 1 {name=L1_2 lab=vdd}
N 420 0 575 0 {}
C {lab_pin.sym} 575 0 0 1 {name=L1_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 0 0 0 {name=Mbias_ref w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 30 0 1 {name=L2_0 lab=bp}
C {lab_pin.sym} 780 0 0 0 {name=L2_1 lab=bp}
C {lab_pin.sym} 820 -30 0 1 {name=L2_2 lab=vdd}
N 820 0 975 0 {}
C {lab_pin.sym} 975 0 0 1 {name=L2_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 1200 0 0 0 {name=Mbias_out0 w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 30 0 1 {name=L3_0 lab=tail}
C {lab_pin.sym} 1180 0 0 0 {name=L3_1 lab=bp}
C {lab_pin.sym} 1220 -30 0 1 {name=L3_2 lab=vdd}
N 1220 0 1375 0 {}
C {lab_pin.sym} 1375 0 0 1 {name=L3_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 0 220 0 0 {name=Mbias_out1 w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 250 0 1 {name=L4_0 lab=tail}
C {lab_pin.sym} -20 220 0 0 {name=L4_1 lab=bp}
C {lab_pin.sym} 20 190 0 1 {name=L4_2 lab=vdd}
N 20 220 175 220 {}
C {lab_pin.sym} 175 220 0 1 {name=L4_3 lab=vdd}
C {ics55_pr/re_ppo_sab_3t.sym} 400 220 0 0 {name=RRbias_0 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 190 0 0 {name=L5_0 lab=bp}
C {lab_pin.sym} 400 250 0 0 {name=L5_1 lab=bias_1}
N 420 220 575 220 {}
C {lab_pin.sym} 575 220 0 1 {name=L5_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 220 0 0 {name=RRbias_1 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 190 0 0 {name=L6_0 lab=bias_1}
C {lab_pin.sym} 800 250 0 0 {name=L6_1 lab=bias_2}
N 820 220 975 220 {}
C {lab_pin.sym} 975 220 0 1 {name=L6_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 220 0 0 {name=RRbias_2 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 190 0 0 {name=L7_0 lab=bias_2}
C {lab_pin.sym} 1200 250 0 0 {name=L7_1 lab=bias_3}
N 1220 220 1375 220 {}
C {lab_pin.sym} 1375 220 0 1 {name=L7_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 440 0 0 {name=RRbias_3 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 410 0 0 {name=L8_0 lab=bias_3}
C {lab_pin.sym} 0 470 0 0 {name=L8_1 lab=bias_4}
N 20 440 175 440 {}
C {lab_pin.sym} 175 440 0 1 {name=L8_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 440 0 0 {name=RRbias_4 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 410 0 0 {name=L9_0 lab=bias_4}
C {lab_pin.sym} 400 470 0 0 {name=L9_1 lab=bias_5}
N 420 440 575 440 {}
C {lab_pin.sym} 575 440 0 1 {name=L9_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 440 0 0 {name=RRbias_5 w=0.6u l=125u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 410 0 0 {name=L10_0 lab=bias_5}
C {lab_pin.sym} 800 470 0 0 {name=L10_1 lab=foot}
N 820 440 975 440 {}
C {lab_pin.sym} 975 440 0 1 {name=L10_2 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 440 0 0 {name=Menable w=3u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 410 0 1 {name=L11_0 lab=foot}
C {lab_pin.sym} 1180 440 0 0 {name=L11_1 lab=en}
C {lab_pin.sym} 1220 470 0 1 {name=L11_2 lab=g}
N 1220 440 1375 440 {}
C {lab_pin.sym} 1375 440 0 1 {name=L11_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 0 660 0 0 {name=Msleep w=2u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 690 0 1 {name=L12_0 lab=bp}
C {lab_pin.sym} -20 660 0 0 {name=L12_1 lab=en}
C {lab_pin.sym} 20 630 0 1 {name=L12_2 lab=vdd}
N 20 660 175 660 {}
C {lab_pin.sym} 175 660 0 1 {name=L12_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 400 660 0 0 {name=Mdp0_p w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 690 0 1 {name=L13_0 lab=diode}
C {lab_pin.sym} 380 660 0 0 {name=L13_1 lab=vsense}
C {lab_pin.sym} 420 630 0 1 {name=L13_2 lab=tail}
N 420 660 575 660 {}
C {lab_pin.sym} 575 660 0 1 {name=L13_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 660 0 0 {name=Mdp0_n w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 690 0 1 {name=L14_0 lab=amp}
C {lab_pin.sym} 780 660 0 0 {name=L14_1 lab=threshold}
C {lab_pin.sym} 820 630 0 1 {name=L14_2 lab=tail}
N 820 660 975 660 {}
C {lab_pin.sym} 975 660 0 1 {name=L14_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 1200 660 0 0 {name=Mnm0_ref w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 630 0 1 {name=L15_0 lab=diode}
C {lab_pin.sym} 1180 660 0 0 {name=L15_1 lab=diode}
C {lab_pin.sym} 1220 690 0 1 {name=L15_2 lab=g}
N 1220 660 1375 660 {}
C {lab_pin.sym} 1375 660 0 1 {name=L15_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 880 0 0 {name=Mnm0_out0 w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 850 0 1 {name=L16_0 lab=amp}
C {lab_pin.sym} -20 880 0 0 {name=L16_1 lab=diode}
C {lab_pin.sym} 20 910 0 1 {name=L16_2 lab=g}
N 20 880 175 880 {}
C {lab_pin.sym} 175 880 0 1 {name=L16_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 880 0 0 {name=Mdp1_p w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 910 0 1 {name=L17_0 lab=diode}
C {lab_pin.sym} 380 880 0 0 {name=L17_1 lab=vsense}
C {lab_pin.sym} 420 850 0 1 {name=L17_2 lab=tail}
N 420 880 575 880 {}
C {lab_pin.sym} 575 880 0 1 {name=L17_3 lab=vdd}
C {ics55_pr/pmod3p3_lp.sym} 800 880 0 0 {name=Mdp1_n w=10u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 910 0 1 {name=L18_0 lab=amp}
C {lab_pin.sym} 780 880 0 0 {name=L18_1 lab=threshold}
C {lab_pin.sym} 820 850 0 1 {name=L18_2 lab=tail}
N 820 880 975 880 {}
C {lab_pin.sym} 975 880 0 1 {name=L18_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 1200 880 0 0 {name=Mnm1_ref w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 850 0 1 {name=L19_0 lab=diode}
C {lab_pin.sym} 1180 880 0 0 {name=L19_1 lab=diode}
C {lab_pin.sym} 1220 910 0 1 {name=L19_2 lab=g}
N 1220 880 1375 880 {}
C {lab_pin.sym} 1375 880 0 1 {name=L19_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 1100 0 0 {name=Mnm1_out0 w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1070 0 1 {name=L20_0 lab=amp}
C {lab_pin.sym} -20 1100 0 0 {name=L20_1 lab=diode}
C {lab_pin.sym} 20 1130 0 1 {name=L20_2 lab=g}
N 20 1100 175 1100 {}
C {lab_pin.sym} 175 1100 0 1 {name=L20_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 1100 0 0 {name=Mupsw w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1070 0 1 {name=L21_0 lab=up}
C {lab_pin.sym} 380 1100 0 0 {name=L21_1 lab=pos}
C {lab_pin.sym} 420 1130 0 1 {name=L21_2 lab=fb}
N 420 1100 575 1100 {}
C {lab_pin.sym} 575 1100 0 1 {name=L21_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 1100 0 0 {name=Mupfb w=0.7u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1070 0 1 {name=L22_0 lab=diode}
C {lab_pin.sym} 780 1100 0 0 {name=L22_1 lab=diode}
C {lab_pin.sym} 820 1130 0 1 {name=L22_2 lab=up}
N 820 1100 975 1100 {}
C {lab_pin.sym} 975 1100 0 1 {name=L22_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 1100 0 0 {name=Mdnsw w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1070 0 1 {name=L23_0 lab=dn}
C {lab_pin.sym} 1180 1100 0 0 {name=L23_1 lab=negative}
C {lab_pin.sym} 1220 1130 0 1 {name=L23_2 lab=fb}
N 1220 1100 1375 1100 {}
C {lab_pin.sym} 1375 1100 0 1 {name=L23_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 1320 0 0 {name=Mdnfb w=0.7u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1290 0 1 {name=L24_0 lab=amp}
C {lab_pin.sym} -20 1320 0 0 {name=L24_1 lab=diode}
C {lab_pin.sym} 20 1350 0 1 {name=L24_2 lab=dn}
N 20 1320 175 1320 {}
C {lab_pin.sym} 175 1320 0 1 {name=L24_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 1320 0 0 {name=Mhyst w=4u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1290 0 1 {name=L25_0 lab=fb}
C {lab_pin.sym} 380 1320 0 0 {name=L25_1 lab=vdd}
C {lab_pin.sym} 420 1350 0 1 {name=L25_2 lab=g}
N 420 1320 575 1320 {}
C {lab_pin.sym} 575 1320 0 1 {name=L25_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 1320 0 0 {name=Mclear w=1u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1290 0 1 {name=L26_0 lab=amp}
C {lab_pin.sym} 780 1320 0 0 {name=L26_1 lab=enb}
C {lab_pin.sym} 820 1350 0 1 {name=L26_2 lab=g}
N 820 1320 975 1320 {}
C {lab_pin.sym} 975 1320 0 1 {name=L26_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1320 0 0 {name=Mpre w=4u l=4u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1350 0 1 {name=L27_0 lab=negative}
C {lab_pin.sym} 1180 1320 0 0 {name=L27_1 lab=bp}
C {lab_pin.sym} 1220 1290 0 1 {name=L27_2 lab=vdd}
N 1220 1320 1375 1320 {}
C {lab_pin.sym} 1375 1320 0 1 {name=L27_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 0 1540 0 0 {name=Mgain w=10u l=6u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1510 0 1 {name=L28_0 lab=negative}
C {lab_pin.sym} -20 1540 0 0 {name=L28_1 lab=amp}
C {lab_pin.sym} 20 1570 0 1 {name=L28_2 lab=g}
N 20 1540 175 1540 {}
C {lab_pin.sym} 175 1540 0 1 {name=L28_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 1540 0 0 {name=Mreset w=2u l=1u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1570 0 1 {name=L29_0 lab=negative}
C {lab_pin.sym} 380 1540 0 0 {name=L29_1 lab=en}
C {lab_pin.sym} 420 1510 0 1 {name=L29_2 lab=vdd}
N 420 1540 575 1540 {}
C {lab_pin.sym} 575 1540 0 1 {name=L29_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 800 1540 0 0 {name=Mstagen w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1510 0 1 {name=L30_0 lab=pos}
C {lab_pin.sym} 780 1540 0 0 {name=L30_1 lab=negative}
C {lab_pin.sym} 820 1570 0 1 {name=L30_2 lab=g}
N 820 1540 975 1540 {}
C {lab_pin.sym} 975 1540 0 1 {name=L30_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1540 0 0 {name=Mstagep w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1570 0 1 {name=L31_0 lab=pos}
C {lab_pin.sym} 1180 1540 0 0 {name=L31_1 lab=negative}
C {lab_pin.sym} 1220 1510 0 1 {name=L31_2 lab=vdd}
N 1220 1540 1375 1540 {}
C {lab_pin.sym} 1375 1540 0 1 {name=L31_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 0 1760 0 0 {name=Minvn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1730 0 1 {name=L32_0 lab=neg}
C {lab_pin.sym} -20 1760 0 0 {name=L32_1 lab=pos}
C {lab_pin.sym} 20 1790 0 1 {name=L32_2 lab=g}
N 20 1760 175 1760 {}
C {lab_pin.sym} 175 1760 0 1 {name=L32_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 400 1760 0 0 {name=Minvp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1790 0 1 {name=L33_0 lab=neg}
C {lab_pin.sym} 380 1760 0 0 {name=L33_1 lab=pos}
C {lab_pin.sym} 420 1730 0 1 {name=L33_2 lab=vdd}
N 420 1760 575 1760 {}
C {lab_pin.sym} 575 1760 0 1 {name=L33_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 800 1760 0 0 {name=Mbufn w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1730 0 1 {name=L34_0 lab=out}
C {lab_pin.sym} 780 1760 0 0 {name=L34_1 lab=neg}
C {lab_pin.sym} 820 1790 0 1 {name=L34_2 lab=g}
N 820 1760 975 1760 {}
C {lab_pin.sym} 975 1760 0 1 {name=L34_3 lab=g}
C {ics55_pr/pmod3p3_lp.sym} 1200 1760 0 0 {name=Mbufp w=4u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1790 0 1 {name=L35_0 lab=out}
C {lab_pin.sym} 1180 1760 0 0 {name=L35_1 lab=neg}
C {lab_pin.sym} 1220 1730 0 1 {name=L35_2 lab=vdd}
N 1220 1760 1375 1760 {}
C {lab_pin.sym} 1375 1760 0 1 {name=L35_3 lab=vdd}
C {ics55_pr/nmod3p3_lp.sym} 0 1980 0 0 {name=Mpickrise w=3u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 1950 0 1 {name=L36_0 lab=threshold}
C {lab_pin.sym} -20 1980 0 0 {name=L36_1 lab=neg}
C {lab_pin.sym} 20 2010 0 1 {name=L36_2 lab=rise}
N 20 1980 175 1980 {}
C {lab_pin.sym} 175 1980 0 1 {name=L36_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 1980 0 0 {name=Mpickfall w=3u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 1950 0 1 {name=L37_0 lab=threshold}
C {lab_pin.sym} 380 1980 0 0 {name=L37_1 lab=out}
C {lab_pin.sym} 420 2010 0 1 {name=L37_2 lab=fall}
N 420 1980 575 1980 {}
C {lab_pin.sym} 575 1980 0 1 {name=L37_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 1980 0 0 {name=Mmuxrise0 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 1950 0 1 {name=L38_0 lab=rise0}
C {lab_pin.sym} 780 1980 0 0 {name=L38_1 lab=s0}
C {lab_pin.sym} 820 2010 0 1 {name=L38_2 lab=rise}
N 820 1980 975 1980 {}
C {lab_pin.sym} 975 1980 0 1 {name=L38_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 1980 0 0 {name=Mmuxrise1 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 1950 0 1 {name=L39_0 lab=rise1}
C {lab_pin.sym} 1180 1980 0 0 {name=L39_1 lab=s1}
C {lab_pin.sym} 1220 2010 0 1 {name=L39_2 lab=rise}
N 1220 1980 1375 1980 {}
C {lab_pin.sym} 1375 1980 0 1 {name=L39_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 2200 0 0 {name=Mmuxrise2 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 2170 0 1 {name=L40_0 lab=rise2}
C {lab_pin.sym} -20 2200 0 0 {name=L40_1 lab=s2}
C {lab_pin.sym} 20 2230 0 1 {name=L40_2 lab=rise}
N 20 2200 175 2200 {}
C {lab_pin.sym} 175 2200 0 1 {name=L40_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 2200 0 0 {name=Mmuxrise3 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 2170 0 1 {name=L41_0 lab=rise3}
C {lab_pin.sym} 380 2200 0 0 {name=L41_1 lab=s3}
C {lab_pin.sym} 420 2230 0 1 {name=L41_2 lab=rise}
N 420 2200 575 2200 {}
C {lab_pin.sym} 575 2200 0 1 {name=L41_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 2200 0 0 {name=Mmuxrise4 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 2170 0 1 {name=L42_0 lab=rise4}
C {lab_pin.sym} 780 2200 0 0 {name=L42_1 lab=s4}
C {lab_pin.sym} 820 2230 0 1 {name=L42_2 lab=rise}
N 820 2200 975 2200 {}
C {lab_pin.sym} 975 2200 0 1 {name=L42_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 2200 0 0 {name=Mmuxrise5 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 2170 0 1 {name=L43_0 lab=rise5}
C {lab_pin.sym} 1180 2200 0 0 {name=L43_1 lab=s5}
C {lab_pin.sym} 1220 2230 0 1 {name=L43_2 lab=rise}
N 1220 2200 1375 2200 {}
C {lab_pin.sym} 1375 2200 0 1 {name=L43_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 2420 0 0 {name=Mmuxrise6 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 2390 0 1 {name=L44_0 lab=rise6}
C {lab_pin.sym} -20 2420 0 0 {name=L44_1 lab=s6}
C {lab_pin.sym} 20 2450 0 1 {name=L44_2 lab=rise}
N 20 2420 175 2420 {}
C {lab_pin.sym} 175 2420 0 1 {name=L44_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 2420 0 0 {name=Mmuxrise7 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 2390 0 1 {name=L45_0 lab=rise7}
C {lab_pin.sym} 380 2420 0 0 {name=L45_1 lab=s7}
C {lab_pin.sym} 420 2450 0 1 {name=L45_2 lab=rise}
N 420 2420 575 2420 {}
C {lab_pin.sym} 575 2420 0 1 {name=L45_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 2420 0 0 {name=Mmuxfall0 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 2390 0 1 {name=L46_0 lab=fall0}
C {lab_pin.sym} 780 2420 0 0 {name=L46_1 lab=s0}
C {lab_pin.sym} 820 2450 0 1 {name=L46_2 lab=fall}
N 820 2420 975 2420 {}
C {lab_pin.sym} 975 2420 0 1 {name=L46_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 2420 0 0 {name=Mmuxfall1 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 2390 0 1 {name=L47_0 lab=fall1}
C {lab_pin.sym} 1180 2420 0 0 {name=L47_1 lab=s1}
C {lab_pin.sym} 1220 2450 0 1 {name=L47_2 lab=fall}
N 1220 2420 1375 2420 {}
C {lab_pin.sym} 1375 2420 0 1 {name=L47_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 2640 0 0 {name=Mmuxfall2 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 2610 0 1 {name=L48_0 lab=fall2}
C {lab_pin.sym} -20 2640 0 0 {name=L48_1 lab=s2}
C {lab_pin.sym} 20 2670 0 1 {name=L48_2 lab=fall}
N 20 2640 175 2640 {}
C {lab_pin.sym} 175 2640 0 1 {name=L48_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 2640 0 0 {name=Mmuxfall3 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 2610 0 1 {name=L49_0 lab=fall3}
C {lab_pin.sym} 380 2640 0 0 {name=L49_1 lab=s3}
C {lab_pin.sym} 420 2670 0 1 {name=L49_2 lab=fall}
N 420 2640 575 2640 {}
C {lab_pin.sym} 575 2640 0 1 {name=L49_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 800 2640 0 0 {name=Mmuxfall4 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 820 2610 0 1 {name=L50_0 lab=fall4}
C {lab_pin.sym} 780 2640 0 0 {name=L50_1 lab=s4}
C {lab_pin.sym} 820 2670 0 1 {name=L50_2 lab=fall}
N 820 2640 975 2640 {}
C {lab_pin.sym} 975 2640 0 1 {name=L50_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 1200 2640 0 0 {name=Mmuxfall5 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 1220 2610 0 1 {name=L51_0 lab=fall5}
C {lab_pin.sym} 1180 2640 0 0 {name=L51_1 lab=s5}
C {lab_pin.sym} 1220 2670 0 1 {name=L51_2 lab=fall}
N 1220 2640 1375 2640 {}
C {lab_pin.sym} 1375 2640 0 1 {name=L51_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 0 2860 0 0 {name=Mmuxfall6 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 20 2830 0 1 {name=L52_0 lab=fall6}
C {lab_pin.sym} -20 2860 0 0 {name=L52_1 lab=s6}
C {lab_pin.sym} 20 2890 0 1 {name=L52_2 lab=fall}
N 20 2860 175 2860 {}
C {lab_pin.sym} 175 2860 0 1 {name=L52_3 lab=g}
C {ics55_pr/nmod3p3_lp.sym} 400 2860 0 0 {name=Mmuxfall7 w=2u l=0.5u nf=1 mr=1 m=1}
C {lab_pin.sym} 420 2830 0 1 {name=L53_0 lab=fall7}
C {lab_pin.sym} 380 2860 0 0 {name=L53_1 lab=s7}
C {lab_pin.sym} 420 2890 0 1 {name=L53_2 lab=fall}
N 420 2860 575 2860 {}
C {lab_pin.sym} 575 2860 0 1 {name=L53_3 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 2860 0 0 {name=RRladder0_0 w=0.6u l=75.32u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 2830 0 0 {name=L54_0 lab=g}
C {lab_pin.sym} 800 2890 0 0 {name=L54_1 lab=ladder0_1}
N 820 2860 975 2860 {}
C {lab_pin.sym} 975 2860 0 1 {name=L54_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 2860 0 0 {name=RRladder0_1 w=0.6u l=75.32u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 2830 0 0 {name=L55_0 lab=ladder0_1}
C {lab_pin.sym} 1200 2890 0 0 {name=L55_1 lab=ladder0_2}
N 1220 2860 1375 2860 {}
C {lab_pin.sym} 1375 2860 0 1 {name=L55_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 3080 0 0 {name=RRladder0_2 w=0.6u l=75.32u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 3050 0 0 {name=L56_0 lab=ladder0_2}
C {lab_pin.sym} 0 3110 0 0 {name=L56_1 lab=ladder0_3}
N 20 3080 175 3080 {}
C {lab_pin.sym} 175 3080 0 1 {name=L56_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 3080 0 0 {name=RRladder0_3 w=0.6u l=75.32u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 3050 0 0 {name=L57_0 lab=ladder0_3}
C {lab_pin.sym} 400 3110 0 0 {name=L57_1 lab=ladder0_4}
N 420 3080 575 3080 {}
C {lab_pin.sym} 575 3080 0 1 {name=L57_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 3080 0 0 {name=RRladder0_4 w=0.6u l=75.32u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 3050 0 0 {name=L58_0 lab=ladder0_4}
C {lab_pin.sym} 800 3110 0 0 {name=L58_1 lab=fall0}
N 820 3080 975 3080 {}
C {lab_pin.sym} 975 3080 0 1 {name=L58_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 3080 0 0 {name=RRladder1_0 w=0.6u l=18.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 3050 0 0 {name=L59_0 lab=fall0}
C {lab_pin.sym} 1200 3110 0 0 {name=L59_1 lab=rise0}
N 1220 3080 1375 3080 {}
C {lab_pin.sym} 1375 3080 0 1 {name=L59_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 3300 0 0 {name=RRladder2_0 w=0.6u l=11.06u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 3270 0 0 {name=L60_0 lab=rise0}
C {lab_pin.sym} 0 3330 0 0 {name=L60_1 lab=fall1}
N 20 3300 175 3300 {}
C {lab_pin.sym} 175 3300 0 1 {name=L60_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 3300 0 0 {name=RRladder3_0 w=0.6u l=21.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 3270 0 0 {name=L61_0 lab=fall1}
C {lab_pin.sym} 400 3330 0 0 {name=L61_1 lab=rise1}
N 420 3300 575 3300 {}
C {lab_pin.sym} 575 3300 0 1 {name=L61_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 3300 0 0 {name=RRladder4_0 w=0.6u l=6.56u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 3270 0 0 {name=L62_0 lab=rise1}
C {lab_pin.sym} 800 3330 0 0 {name=L62_1 lab=fall2}
N 820 3300 975 3300 {}
C {lab_pin.sym} 975 3300 0 1 {name=L62_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 3300 0 0 {name=RRladder5_0 w=0.6u l=23.36u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 3270 0 0 {name=L63_0 lab=fall2}
C {lab_pin.sym} 1200 3330 0 0 {name=L63_1 lab=rise2}
N 1220 3300 1375 3300 {}
C {lab_pin.sym} 1375 3300 0 1 {name=L63_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 3520 0 0 {name=RRladder6_0 w=0.6u l=5.06u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 3490 0 0 {name=L64_0 lab=rise2}
C {lab_pin.sym} 0 3550 0 0 {name=L64_1 lab=fall3}
N 20 3520 175 3520 {}
C {lab_pin.sym} 175 3520 0 1 {name=L64_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 3520 0 0 {name=RRladder7_0 w=0.6u l=24.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 3490 0 0 {name=L65_0 lab=fall3}
C {lab_pin.sym} 400 3550 0 0 {name=L65_1 lab=rise3}
N 420 3520 575 3520 {}
C {lab_pin.sym} 575 3520 0 1 {name=L65_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 3520 0 0 {name=RRladder8_0 w=0.6u l=3.56u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 3490 0 0 {name=L66_0 lab=rise3}
C {lab_pin.sym} 800 3550 0 0 {name=L66_1 lab=fall4}
N 820 3520 975 3520 {}
C {lab_pin.sym} 975 3520 0 1 {name=L66_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 3520 0 0 {name=RRladder9_0 w=0.6u l=24.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 3490 0 0 {name=L67_0 lab=fall4}
C {lab_pin.sym} 1200 3550 0 0 {name=L67_1 lab=rise4}
N 1220 3520 1375 3520 {}
C {lab_pin.sym} 1375 3520 0 1 {name=L67_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 3740 0 0 {name=RRladder10_0 w=0.6u l=17.06u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 3710 0 0 {name=L68_0 lab=rise4}
C {lab_pin.sym} 0 3770 0 0 {name=L68_1 lab=fall5}
N 20 3740 175 3740 {}
C {lab_pin.sym} 175 3740 0 1 {name=L68_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 3740 0 0 {name=RRladder11_0 w=0.6u l=27.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 3710 0 0 {name=L69_0 lab=fall5}
C {lab_pin.sym} 400 3770 0 0 {name=L69_1 lab=rise5}
N 420 3740 575 3740 {}
C {lab_pin.sym} 575 3740 0 1 {name=L69_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 3740 0 0 {name=RRladder12_0 w=0.6u l=15.56u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 3710 0 0 {name=L70_0 lab=rise5}
C {lab_pin.sym} 800 3770 0 0 {name=L70_1 lab=fall6}
N 820 3740 975 3740 {}
C {lab_pin.sym} 975 3740 0 1 {name=L70_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 1200 3740 0 0 {name=RRladder13_0 w=0.6u l=30.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 1200 3710 0 0 {name=L71_0 lab=fall6}
C {lab_pin.sym} 1200 3770 0 0 {name=L71_1 lab=rise6}
N 1220 3740 1375 3740 {}
C {lab_pin.sym} 1375 3740 0 1 {name=L71_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 0 3960 0 0 {name=RRladder14_0 w=0.6u l=20.06u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 0 3930 0 0 {name=L72_0 lab=rise6}
C {lab_pin.sym} 0 3990 0 0 {name=L72_1 lab=fall7}
N 20 3960 175 3960 {}
C {lab_pin.sym} 175 3960 0 1 {name=L72_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 400 3960 0 0 {name=RRladder15_0 w=0.6u l=33.86u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 400 3930 0 0 {name=L73_0 lab=fall7}
C {lab_pin.sym} 400 3990 0 0 {name=L73_1 lab=rise7}
N 420 3960 575 3960 {}
C {lab_pin.sym} 575 3960 0 1 {name=L73_2 lab=g}
C {ics55_pr/re_ppo_sab_3t.sym} 800 3960 0 0 {name=RRladder16_0 w=0.6u l=57.26u mr=1 flag_cc=1 format="@spiceprefix@name @pinlist @model w=@w l=@l mr=1 flag_cc=@flag_cc"}
C {lab_pin.sym} 800 3930 0 0 {name=L74_0 lab=rise7}
C {lab_pin.sym} 800 3990 0 0 {name=L74_1 lab=ref}
N 820 3960 975 3960 {}
C {lab_pin.sym} 975 3960 0 1 {name=L74_2 lab=g}
