# Project facts

- Name: Design and Simulation of a 6-Bit Analog-to-Digital Converter with a Full Scale Range of 8 V or Less
- Course: ECE 2104 — Digital Electronics and Logic Circuits Laboratory
- Institution: Khulna University of Engineering & Technology, Department of Electronics and Communication Engineering
- Group: B-13
- Named contributors: Karan Joy Kundu (2409056), Ratul Hassan Raha (2409055)
- Architecture: Counter-type / digital-ramp ADC
- Simulation environment: NI Multisim
- Nominal range: 0–8 V
- Resolution: 6 bits / 64 codes / 0.125 V per code step
- Circuit: two cascaded 74193 counters, R-2R ladder, op-amp buffer/conditioning, LM393 comparator, 7408 AND clock gate, six LEDs
- Test points in report: 4.0, 5.0, 6.0, 7.0, 7.5 V
- Mean absolute difference reported: 0.275 V
- Mean percentage error reported: 5.256%
- Verified by supplied evidence: report contents and arithmetic
- Not evidenced: physical prototype, independent Multisim rerun, measured six-bit codes at all test points
- Unknown: individual division of work, exact op-amp model/rails, exact counter model variant, clock frequency
