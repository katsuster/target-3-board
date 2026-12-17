# Parts list

## 2026/11 server (tag: 20261126-jlcpcb-order-server)

Here is a parts list of the 2026/11 order of the server board for JLCPCB.

| Parts | Package | Manufacturer | Product | JLCPCB ID |
|--|--|--|--|--|
| Pin header       | --         | --        | (Hand soldering) | --       |
| XH 6-pin         | Horizontal | JST       | (Hand soldering) | --       |
| Resistor (5.1k)  | 0603       | UNI-ROYAL | 0603WAF5101T5E   | C23186   |
| Resistor (10k)   | 0603       | UNI-ROYAL | 0603WAF1002T5E   | C25804   |
| Diode (TVS)      | SOD-323    | Diodes    | DESD5V0S1BA-7    | C177022  |
| Diode (Schottky) | SOD-123    | R+O       | B5819W           | C7420330 |
| USB-C            | Horizontal | SHOU HAN  | TYPE-C 6P        | C456012  |


## 2026/11 remote (tag: 20261126-jlcpcb-order-remote)

Here is a parts list of the 2026/11 order of the remote board for JLCPCB.

| Parts | Package | Manufacturer | Product | JLCPCB ID |
|--|--|--|--|--|
| Pin header       | --         | --        | (Hand soldering) | --       |
| XH 4-pin         | Horizontal | JST       | (Hand soldering) | --       |
| Resistor (5.1k)  | 0603       | UNI-ROYAL | 0603WAF5101T5E   | C23186   |
| Resistor (10k)   | 0603       | UNI-ROYAL | 0603WAF1002T5E   | C25804   |
| Diode (TVS)      | SOD-323    | Diodes    | DESD5V0S1BA-7    | C177022  |
| Diode (Schottky) | SOD-123    | R+O       | B5819W           | C7420330 |
| USB-C            | Horizontal | SHOU HAN  | TYPE-C 6P        | C456012  |

Notes:

* The B5819W (C7420330) needs `FT Rotation Offset` = 180 for the Fabrication Toolkit, or it is placed in reverse.


## 2026/12 motor (tag: 20261218-jlcpcb-order-motor)

Here is a parts list of the 2026/12 order of the motor board for JLCPCB.

| Parts | Package | Manufacturer | Product | JLCPCB ID |
|--|--|--|--|--|
| Pin header         | Horizontal | --         | (Hand soldering) | --      |
| XH 6-pin           | Horizontal | JST        | (Hand soldering) | --      |
| Resistor (470)     | 0603       | UNI-ROYAL  | 0603WAF4700T5E   | C23179  |
| Resistor (5.1k)    | 0603       | UNI-ROYAL  | 0603WAF5101T5E   | C23186  |
| Resistor (10k)     | 0603       | UNI-ROYAL  | 0603WAF1002T5E   | C25804  |
| Resistor (100k)    | 0603       | UNI-ROYAL  | 0603WAF1003T5E   | C25803  |
| Capacitor (0.47uF) | 0603       | Samsung    | CL10B474KA8NNNC  | C1623   |
| Capacitor (100uF)  | 6.3x7.7    | Honor Elec | RVT1E101M0607    | C3338   |
| Diode (TVS)        | SMA        | RUILON     | SMAJ6.0A         | C10683  |
| MOSFET (P-ch)      | SOT-23     | AOS        | AO3401A          | C15127  |
| MOSFET (N-ch)      | SOT-23     | CJT        | 2N7002           | C8545   |
| USB-C              | Horizontal | SHOU HAN   | TYPE-C 6P        | C456012 |


## Requirements for replacement parts

Parts may be discontinued.
Choose replacement parts that meet these requirements.
Check the rotation and position in the JLCPCB preview again after replacing parts.

| Parts | Requirements | Used for |
|--|--|--|
| Pin header         | 2.54mm pitch (1x10 and 1x12 vertical for server/remote, 1x3 right angle for motor) | Server/Remote: holding the M5Stamp C3, Motor: connecting servo motors |
| XH connector       | JST XH, 2.5mm pitch, right angle (S6B-XH-A for server/motor, S4B-XH-A for remote) | Server/Motor: between server and motor boards, Remote: to external buttons |
| Capacitor (0.47uF) | MLCC, 0.47uF, >= 16V, X7R/X5R, 0603 | Soft-start of the servo power switch (motor) |
| Capacitor (100uF)  | Aluminum electrolytic (non-polymer), 100uF, >= 16V (25V preferred), 6.3mm dia (6.3x7.7mm footprint) | Bulk input capacitor and servo voltage spike suppression (motor) |
| Diode (TVS, logic) | Bidirectional, VRWM >= 5V, VBR(min) >= 5.5V, IPP >= 6A (8/20us), SOD-323 | ESD and surge protection of USB-C VBUS (server/remote) |
| Diode (TVS, motor) | Unidirectional or bidirectional, VRWM = 5V-6V, VBR(min) >= 5.5V, VC(max) <= 11V, Ppp >= 400W (10/1000us), SMA (DO-214AC) | ESD, surge, and servo regenerative energy clamping on USB-C VBUS (motor) |
| Diode (Schottky)   | VR >= 20V, IF >= 1A, SOD-123, low VF | Reverse current protection between USB-C VBUS and the 5V pin of M5Stamp C3 (server/remote) |
| MOSFET (P-ch)      | VDS <= -20V (-30V preferred), ID <= -4A, VGS >= +/-12V, RDS(on) <= 65mOhm @ VGS=-4.5V, SOT-23 (1:G, 2:S, 3:D) | High-side power switch for servos (motor) |
| MOSFET (N-ch)      | VDS >= 30V, VGS(th) <= 2.5V, SOT-23 (1:G, 2:S, 3:D) | Gate driver for P-ch MOSFET from 3.3V GPIO (motor) |
| USB-C              | Power only 6-pin (VBUS, GND, CC1, CC2), pads compatible with GCT USB4125-xx-x 6P | Power input |

* Capacitor (100uF): Use ordinary liquid aluminum electrolytic capacitors rather than ultra-low ESR solid polymer parts, so the ESR damps ringing from wiring inductance.
* TVS (logic): VBUS can be 5.25V or higher (5.36V measured with no load), so a part with higher VBR(min) leaks less.
  DESD5V0S1BA-7 (VBR min 5.5V, IPP 12A) was chosen over D5V0L1B2WS-7 (VBR min 6V, IPP 6A) for the higher surge current.
* TVS (motor): Needs a power TVS (e.g. 400W SMA) rather than a small SOD-323 ESD diode to absorb regenerative energy from the servos, and VC(max) should stay within the P-ch MOSFET's VGS rating (+/-12V for AO3401A).
* TVS: Unidirectional parts also work on VBUS, but check the orientation (cathode band to VBUS) in the JLCPCB preview.
* USB-C: Check the position in the JLCPCB preview. The part may not match the footprint origin.
