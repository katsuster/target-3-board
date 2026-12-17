* VDMOS SPICE models for target-3 motor board simulation
*
* AO3401A: P-ch MOSFET, -30V, -4A, Rds(on) ~55mOhm @ Vgs=-4.5V, Vgs(th) ~-1.0V
.model PAO3401A VDMOS(pchan Vto=-1.0 Kp=15 Rd=0.025 Rs=0.025 Rg=3 Cgdmax=200p Cgdmin=50p Cgs=600p Cjo=150p Is=1e-12 Rb=0.05)

* AO4407A (reference for comparison): P-ch MOSFET, -30V, -12A, Rds(on) ~17mOhm @ Vgs=-4.5V, Vgs(th) ~-2.0V
.model PAO4407A VDMOS(pchan Vto=-2.0 Kp=45 Rd=0.007 Rs=0.007 Rg=2 Cgdmax=600p Cgdmin=150p Cgs=1500p Cjo=400p Is=1e-12 Rb=0.02)

* 2N7002: N-ch MOSFET, 60V, 115mA, Vgs(th) ~1.8V
.model N2N7002 VDMOS(Vto=1.8 Kp=0.3 Rd=1.5 Rs=0.5 Rg=5 Cgs=30p Cgdmax=10p Cgdmin=2p Cjo=15p Is=1e-12)
