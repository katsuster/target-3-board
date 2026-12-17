* SPICE models for target-3 motor board regenerative / spike simulation
*
* P-ch MOSFET: AO3401A (-30V, -4A, Rds(on) ~55mOhm @ Vgs=-4.5V)
.model PAO3401A VDMOS(pchan Vto=-1.0 Kp=15 Rd=0.025 Rs=0.025 Rg=3 Cgdmax=200p Cgdmin=50p Cgs=600p Cjo=150p Is=1e-12 Rb=0.05)

* P-ch MOSFET (comparison): AO4407A (-30V, -12A, Rds(on) ~17mOhm @ Vgs=-4.5V)
.model PAO4407A VDMOS(pchan Vto=-2.0 Kp=45 Rd=0.007 Rs=0.007 Rg=2 Cgdmax=600p Cgdmin=150p Cgs=1500p Cjo=400p Is=1e-12 Rb=0.02)

* N-ch MOSFET: 2N7002 (60V, 115mA)
.model N2N7002 VDMOS(Vto=1.8 Kp=0.3 Rd=1.5 Rs=0.5 Rg=5 Cgs=30p Cgdmax=10p Cgdmin=2p Cjo=15p Is=1e-12)

* Schottky-like diode to model USB-C charger output (cannot sink reverse current)
* Note: N=1.0 and Cjo=200p avoid sharp turn-off discontinuities in SPICE
.model DUSB D(Is=1e-4 N=1.0 Rs=0.03 Cjo=200p)

* TVS (current board): DESD5V0S1BA-7 (SOD-323 ESD diode, Vbr=5.5-9.5V, Rdif~0.4ohm, PD=0.2W!)
.model DESD5V0S1BA D(Is=1e-11 Bv=5.8 Ibv=1m Rs=0.4 Cjo=35p)

* TVS (recommended power TVS): SMAJ5.0A (SMA 400W 10/1000us, Vbr=6.4-7.0V, Rdif~0.08ohm)
.model SMAJ5_0A D(Is=1e-11 Bv=6.4 Ibv=1m Rs=0.08 Cjo=400p)
