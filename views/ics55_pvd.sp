* ICS55
.subckt ics55_pvd vdd g ref vsense en out s0 s1 s2 s3 s4 s5 s6 s7
Xdisn enb en g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xdisp enb en vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xbias_ref bp bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out0 tail bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xbias_out1 tail bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
XRbias_0 bp bias_1 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_1 bias_1 bias_2 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_2 bias_2 bias_3 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_3 bias_3 bias_4 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_4 bias_4 bias_5 g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
XRbias_5 bias_5 foot g re_ppo_sab_3t w=0.6u l=125u mr=1 flag_cc=1
Xenable foot en g g nmod3p3_lp w=3u l=1u nf=1 mr=1
Xsleep bp en vdd vdd pmod3p3_lp w=2u l=1u nf=1 mr=1
Xdp0_p diode vsense tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp0_n amp threshold tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xnm0_ref diode diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xnm0_out0 amp diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xdp1_p diode vsense tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xdp1_n amp threshold tail vdd pmod3p3_lp w=10u l=4u nf=1 mr=1
Xnm1_ref diode diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xnm1_out0 amp diode g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xupsw up pos fb g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xupfb diode diode up g nmod3p3_lp w=0.7u l=6u nf=1 mr=1
Xdnsw dn negative fb g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xdnfb amp diode dn g nmod3p3_lp w=0.7u l=6u nf=1 mr=1
Xhyst fb vdd g g nmod3p3_lp w=4u l=1u nf=1 mr=1
Xclear amp enb g g nmod3p3_lp w=1u l=1u nf=1 mr=1
Xpre negative bp vdd vdd pmod3p3_lp w=4u l=4u nf=1 mr=1
Xgain negative amp g g nmod3p3_lp w=10u l=6u nf=1 mr=1
Xreset negative en vdd vdd pmod3p3_lp w=2u l=1u nf=1 mr=1
Xstagen pos negative g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xstagep pos negative vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xinvn neg pos g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xinvp neg pos vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xbufn out neg g g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xbufp out neg vdd vdd pmod3p3_lp w=4u l=0.5u nf=1 mr=1
Xpickrise threshold neg rise g nmod3p3_lp w=3u l=0.5u nf=1 mr=1
Xpickfall threshold out fall g nmod3p3_lp w=3u l=0.5u nf=1 mr=1
Xmuxrise0 rise0 s0 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise1 rise1 s1 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise2 rise2 s2 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise3 rise3 s3 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise4 rise4 s4 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise5 rise5 s5 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise6 rise6 s6 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxrise7 rise7 s7 rise g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall0 fall0 s0 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall1 fall1 s1 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall2 fall2 s2 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall3 fall3 s3 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall4 fall4 s4 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall5 fall5 s5 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall6 fall6 s6 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
Xmuxfall7 fall7 s7 fall g nmod3p3_lp w=2u l=0.5u nf=1 mr=1
XRladder0_0 g ladder0_1 g re_ppo_sab_3t w=0.6u l=75.32u mr=1 flag_cc=1
XRladder0_1 ladder0_1 ladder0_2 g re_ppo_sab_3t w=0.6u l=75.32u mr=1 flag_cc=1
XRladder0_2 ladder0_2 ladder0_3 g re_ppo_sab_3t w=0.6u l=75.32u mr=1 flag_cc=1
XRladder0_3 ladder0_3 ladder0_4 g re_ppo_sab_3t w=0.6u l=75.32u mr=1 flag_cc=1
XRladder0_4 ladder0_4 fall0 g re_ppo_sab_3t w=0.6u l=75.32u mr=1 flag_cc=1
XRladder1_0 fall0 rise0 g re_ppo_sab_3t w=0.6u l=18.86u mr=1 flag_cc=1
XRladder2_0 rise0 fall1 g re_ppo_sab_3t w=0.6u l=11.06u mr=1 flag_cc=1
XRladder3_0 fall1 rise1 g re_ppo_sab_3t w=0.6u l=21.86u mr=1 flag_cc=1
XRladder4_0 rise1 fall2 g re_ppo_sab_3t w=0.6u l=6.56u mr=1 flag_cc=1
XRladder5_0 fall2 rise2 g re_ppo_sab_3t w=0.6u l=23.36u mr=1 flag_cc=1
XRladder6_0 rise2 fall3 g re_ppo_sab_3t w=0.6u l=5.06u mr=1 flag_cc=1
XRladder7_0 fall3 rise3 g re_ppo_sab_3t w=0.6u l=24.86u mr=1 flag_cc=1
XRladder8_0 rise3 fall4 g re_ppo_sab_3t w=0.6u l=3.56u mr=1 flag_cc=1
XRladder9_0 fall4 rise4 g re_ppo_sab_3t w=0.6u l=24.86u mr=1 flag_cc=1
XRladder10_0 rise4 fall5 g re_ppo_sab_3t w=0.6u l=17.06u mr=1 flag_cc=1
XRladder11_0 fall5 rise5 g re_ppo_sab_3t w=0.6u l=27.86u mr=1 flag_cc=1
XRladder12_0 rise5 fall6 g re_ppo_sab_3t w=0.6u l=15.56u mr=1 flag_cc=1
XRladder13_0 fall6 rise6 g re_ppo_sab_3t w=0.6u l=30.86u mr=1 flag_cc=1
XRladder14_0 rise6 fall7 g re_ppo_sab_3t w=0.6u l=20.06u mr=1 flag_cc=1
XRladder15_0 fall7 rise7 g re_ppo_sab_3t w=0.6u l=33.86u mr=1 flag_cc=1
XRladder16_0 rise7 ref g re_ppo_sab_3t w=0.6u l=57.26u mr=1 flag_cc=1
.ends ics55_pvd
