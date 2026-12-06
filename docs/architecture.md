# Architecture and technical review

## Reconstructed signal path

```mermaid
flowchart LR
    A[0–5 V square-wave function generator] --> B[7408 clock gate]
    B --> C[Two cascaded 74193 counters]
    C --> D[Six-bit counter output]
    D --> E[R-2R ladder DAC]
    E --> F[Operational-amplifier buffer / conditioning]
    F --> G[LM393 comparator]
    H[Analog input: nominal 0–8 V] --> G
    G --> I[Comparator control]
    I --> B
    D --> J[Six LED indicators]
```

The report describes a counter-type ADC: the counter advances while the DAC staircase is below the analog input. The comparator changes state when the DAC voltage catches up with the input; the 7408 then blocks subsequent clock pulses and the displayed count is held.

## Evidence-backed components

| Block | Reported implementation | Status based on supplied evidence |
|---|---|---|
| Clock | 0–5 V square-wave function generator | Implemented in reported simulation |
| Counter | Two cascaded 74193 4-bit counters; six bits used | Implemented in reported simulation |
| DAC | 10 kΩ / 20 kΩ R-2R ladder | Implemented in reported simulation |
| Buffer | Op-amp stage | Implemented; exact model needs confirmation |
| Comparator | LM393 with 10 kΩ pull-up | Implemented in reported simulation |
| Clock gate | 7408 AND gate | Implemented in reported simulation |
| Display | Six LEDs with 1 kΩ series resistors | Implemented in reported simulation |

## Core calculations in the report

- Number of codes: `2^6 = 64`
- Resolution: `8 V / 64 = 0.125 V/LSB`
- Highest code: `63 × 0.125 V = 7.875 V`
- Reported ideal half-LSB bound: `±0.0625 V`
- Maximum conversion count: `63` clock periods

## Technical review / items to resolve

1. **Op-amp identity:** The component table lists “LM741 / LM358N”, while the schematic image appears to show LM358N. Confirm which model was used in the final simulation and record its positive/negative supply rails.
2. **Quantization convention:** The report uses a nearest-integer expression for ideal code and quotes ±0.5 LSB. Its working-principle description says the counter stops once the DAC reaches or exceeds the input. That behavior normally corresponds to a first-crossing/ceiling decision unless comparator thresholding or another adjustment is present. Confirm the actual stop condition before claiming the ±0.5 LSB bound.
3. **4.0 V result mismatch:** The report states the nominal 4.0 V code is `100000` (decimal 32), but lists the measured ADC voltage as 4.375 V. Since 4.375 V is not the ideal 4.0 V level, provide the actual six LED/counter bits from the simulation for that run.
4. **Measured code evidence:** Table 3 contains ideal codes, not a measured-code column. Do not label the ideal codes as measured output codes.
5. **Counter family naming:** The text alternates between 74193 and SN74HC193. Confirm the exact Multisim model/part number.
6. **Supply configuration:** The apparatus lists +5 V and +12 V, while the discussion mentions a negative supply may be required for the op-amp. Record the actual simulated rails.
7. **Simulation reproducibility:** The native Multisim file, clock frequency, input source setup, and probe data were not supplied.

## Contribution boundary

The report names two group members but does not allocate design, simulation, analysis, or documentation tasks between them. Use group-project wording until each person's contribution is confirmed.


## Physical build photo

A photograph of a breadboard assembly supplied by the project team is stored at `../assets/physical-prototype-breadboard.webp`. The photo supports the presence of a physical assembly, but individual IC markings, exact wiring, power rails, and successful operation cannot be confirmed from the image alone.
