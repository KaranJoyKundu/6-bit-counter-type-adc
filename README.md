# 6-Bit Counter-Type Analog-to-Digital Converter

A 6-bit counter-type (digital-ramp) ADC designed and simulated in NI Multisim for the ECE 2104 Digital Electronics and Logic Circuits Laboratory at Khulna University of Engineering & Technology (KUET).

> **Project status:** Simulation documented in the laboratory report. Physical hardware implementation and independent reproduction are not evidenced by the supplied files.

## Overview

The design converts an analog input in the nominal 0–8 V range into a six-bit binary output. Two cascaded 4-bit 74193 counters generate a count sequence. A 10 kΩ/20 kΩ R-2R ladder converts the six counter bits into a staircase voltage; an operational-amplifier stage buffers the ladder output; an LM393 comparator compares it with the input; and a 7408 AND gate gates the clock. Six LEDs display the held counter state.

The clock source in the reported simulation is a 0–5 V square-wave function generator.

## Key design figures

| Parameter | Reported value |
|---|---:|
| Nominal full-scale range | 0–8 V |
| Output width | 6 bits |
| Number of codes | 64 |
| LSB step | 0.125 V |
| Largest represented code voltage | 7.875 V |
| Ideal quantization bound stated in report | ±0.0625 V |
| Worst-case count time | 63 clock periods |

## Architecture

![NI Multisim circuit schematic](assets/multisim-circuit.png)

1. **Clock:** Function generator supplies square-wave pulses.
2. **Counter:** Two cascaded 74193 4-bit counters provide the six-bit count.
3. **DAC:** The six counter outputs drive an R-2R resistor ladder.
4. **Buffer/conditioning:** An op-amp stage buffers and scales the ladder signal.
5. **Decision:** LM393 compares the DAC voltage against the analog input.
6. **Clock control and display:** A 7408 AND gate blocks further clock pulses when the comparator changes state; six LEDs show the counter output.

See [architecture and technical notes](docs/architecture.md) for assumptions and review points.

## Physical prototype photo

The following photograph was supplied as evidence of a physical breadboard assembly associated with this project. It is presented as a project photo only; the image alone does not establish that the circuit was fully wired, powered, calibrated, or functionally tested.

![Physical breadboard prototype](assets/physical-prototype-breadboard.webp)

*Caption: Breadboard assembly of the ADC laboratory project, photographed during the group work. Exact component identities and wiring connections should be confirmed from the circuit/build records.*

## Simulation results reported

| Applied input (V) | Reported ADC voltage (V) | Absolute error (V) | Error (%) | Ideal code |
|---:|---:|---:|---:|:---:|
| 4.0 | 4.375 | 0.375 | 9.375 | 100000 |
| 5.0 | 5.375 | 0.375 | 7.500 | 101000 |
| 6.0 | 6.250 | 0.250 | 4.167 | 110000 |
| 7.0 | 7.250 | 0.250 | 3.571 | 111000 |
| 7.5 | 7.625 | 0.125 | 1.667 | 111100 |

The report calculates a mean absolute error of 0.275 V and mean percentage error of 5.256%. The measured voltages are consistently above the applied voltages.

![Measured versus applied voltage](assets/measured-vs-applied.png)

![Percentage error](assets/percentage-error.png)

**Important interpretation:** The report gives ideal binary codes and measured analog voltages, but does not provide a separate measured six-bit code for every test point. Do not infer those measured codes from the voltage column without confirming the exact comparator/stop behavior and circuit output.

## Hardware and software

The report lists the following:

- 2 × 74193 4-bit binary counters
- 1 × LM393 comparator
- 1 × operational amplifier (the report's component table says LM741 / LM358N; the schematic image appears to label LM358N)
- 1 × 7408 quad 2-input AND gate
- 10 kΩ and 20 kΩ resistors for the R-2R network, plus other listed resistors
- 6 × LEDs with 1 kΩ series resistors
- 0–5 V square-wave function generator
- +5 V and +12 V supplies as listed; the report also notes a negative supply may be required depending on the op-amp stage
- NI Multisim

The complete component table and original lab report are retained in [the source report](docs/ADC_Lab_Report_B-13.docx).

## Reproduction

The supplied material contains a laboratory report, embedded schematic/results figures, and a photograph of a physical breadboard assembly. It does **not** include a native NI Multisim project file, a component library, or a reproducible simulation setup. Therefore, exact open-and-run instructions cannot be provided yet.

To make this project independently reproducible, add:
1. The native Multisim project file and any custom model/library dependencies.
2. The exact op-amp part number and supply rails used in the final simulation.
3. The exact function-generator frequency/duty cycle and input test setup.
4. Saved simulation probes or screenshots showing the counter bits, DAC output, comparator output, gated clock, and LED state for each test input.
5. A brief repeatable test procedure and expected observations.

## Limitations and review notes

- The counter architecture is inherently sequential and can require up to 63 clock periods for a full-scale conversion.
- The report attributes the positive 1–3 LSB deviation to comparator offset/response, op-amp non-idealities, and resistor mismatch.
- The report's component list leaves the op-amp as “LM741 / LM358N”; the schematic image appears to show LM358N. Confirm the actual selected model.
- The report states a ±0.5 LSB quantization bound while describing a comparator that stops when the DAC reaches or exceeds the input. That stop rule is a ceiling decision, not automatically round-to-nearest; the quantization convention and comparator polarity/threshold should be clarified.
- The report says the 4.0 V input produced code `100000`, while its measured ADC voltage is 4.375 V. The measured six-bit code is not tabulated, so these should not be treated as the same measurement without clarification.
- The report documents simulation, not a physical hardware build or bench validation.

## Team and attribution

The submitted report lists Karan Joy Kundu (Roll 2409056) and Ratul Hassan Raha (Roll 2409055), Group B-13. Individual task ownership is not specified in the report. Describe this as a group laboratory project unless individual contributions are confirmed.

## Repository contents

- `docs/ADC_Lab_Report_B-13.docx` — original submitted report
- `docs/architecture.md` — reconstructed signal flow and technical review notes
- `docs/results.csv` — transcribed test data
- `docs/verification.md` — evidence and outstanding verification
- `career/` — draft LinkedIn and resume materials
- `assets/` — extracted report figures and the supplied physical breadboard photograph

## License

No license is included. Choose a license only after confirming rights to the original report, schematic, and any third-party materials.
