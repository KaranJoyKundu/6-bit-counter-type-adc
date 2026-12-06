# Verification and evidence register

## Evidence available

| Item | Status | Evidence / note |
|---|---|---|
| Circuit schematic | Implemented and verified (report evidence only) | Figure 1 in the report, reproduced as `assets/multisim-circuit.png`; native project not supplied |
| ADC resolution calculation | Implemented and verified (calculation checked) | 8 V / 64 = 0.125 V |
| Ideal test-code calculations | Implemented and verified (calculation checked) | 4.0–7.5 V table in report |
| Five measured voltage values | Reported, independent verification pending | Table 3 in report |
| Error calculations | Implemented and verified (arithmetic checked) | Absolute and percentage errors recomputed from reported values |
| Physical assembly photo | Evidence supplied | Breadboard photograph added as `assets/physical-prototype-breadboard.webp`; visible assembly only, not proof of operation |
| Physical circuit operation | Unknown / needs confirmation | No powered functional test evidence or measurement log supplied |
| Native Multisim reproducibility | Unknown / needs confirmation | No `.ms` / `.ms14` / equivalent project file supplied |
| Measured six-bit outputs for all test points | Unknown / needs confirmation | Report does not tabulate them |

## Recomputed arithmetic

| Applied (V) | Reported measured (V) | Absolute difference (V) | Percentage difference |
|---:|---:|---:|---:|
| 4.0 | 4.375 | 0.375 | 9.375% |
| 5.0 | 5.375 | 0.375 | 7.500% |
| 6.0 | 6.250 | 0.250 | 4.167% |
| 7.0 | 7.250 | 0.250 | 3.571% |
| 7.5 | 7.625 | 0.125 | 1.667% |

Mean absolute difference = 0.275 V. Mean percentage difference = 5.256% (rounded to three decimals).

## QA status

- **Passed:** Source report and embedded figures inspected.
- **Passed:** Reported error arithmetic independently recomputed.
- **Passed:** Resolution and maximum-code arithmetic independently recomputed.
- **Not run:** NI Multisim simulation; native project file not supplied.
- **Not run:** Physical bench test.
- **Not run:** Hardware electrical safety / power-rail validation.
- **Not applicable:** Software build, lint, unit tests, CI; no software source code was supplied.

## Required evidence before claiming hardware validation

- Photograph of the physical circuit, if built.
- Exact component markings and power-rail measurements.
- Test input voltage and measured output bits for each test case.
- Oscilloscope/logic-analyzer or Multisim traces for clock, gated clock, comparator output, DAC output, and counter bits.
- Native Multisim file and a clean re-run of all five test cases.
