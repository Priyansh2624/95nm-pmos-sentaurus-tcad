# 95 nm PMOS characterization in Sentaurus TCAD

How does temperature affect a PMOS transistor’s drain current and gate capacitance? This project uses a two-dimensional process model to build a planar PMOS device, then compares its DC and small-signal characteristics at 300, 325, 350, 375, and 400 K.

## Device and process flow

The starting structure is n-type silicon doped with arsenic at 5 × 10¹⁷ cm⁻³. A 5 nm oxide separates the polysilicon gate from the silicon surface. The process deck defines a 47.5 nm half-gate and reflects the structure to form the nominal 95 nm gate. It includes a boron implant, nitride spacer formation, a 700 °C anneal for 5 s, and aluminium contacts. A sufficiently negative gate-to-source voltage draws holes to the surface and forms the conducting channel.

![PMOS cross-section schematic](results/figures/cross-section.png)

## Electrical characterization

Source and body are held at 0 V throughout. Each device simulation uses Fermi statistics, doping- and field-dependent mobility, and Shockley–Read–Hall recombination.

| Measurement | Bias conditions | What the curves show |
| --- | --- | --- |
| Transfer, Id–Vg | Vd = −0.1 V, Vg swept from 0 to −2 V | Growth in drain-current magnitude as the hole channel forms |
| Output, Id–Vd | Vg = −1 V, Vd swept from 0 to −2 V | Change in drain-current slope from the low-bias region toward saturation |
| Small-signal capacitance | Vd = 0 V, Vg swept from −3 to +3 V at 100 Hz | Bias dependence of gate and terminal coupling across the five temperatures |

## Results

![Transfer characteristics at five temperatures](results/figures/id-vg.png)

The transfer-sweep table in the report gives an off-current magnitude at 400 K about 3,400 times the value at 300 K. The listed value dips between 325 and 350 K. The report does not specify the exact extraction point or width normalization, so this comparison uses the ratio of the reported values.

![Output characteristics at five temperatures](results/figures/id-vd.png)

The output sweep holds the gate at −1 V. Its current therefore describes a different operating condition from the off-current in the transfer sweep.

| Total gate capacitance | Gate–source coupling |
| --- | --- |
| ![Cgg versus gate bias](results/figures/cgg.png) | ![Cgs versus gate bias](results/figures/cgs.png) |
| **Gate–drain coupling** | **Drain–source coupling** |
| ![Cgd versus gate bias](results/figures/cgd.png) | ![Cds versus gate bias](results/figures/cds.png) |

The capacitance figures use the signs shown in the report. Off-diagonal elements of a terminal capacitance matrix can be negative. The report lists identical numerical summaries for Cgg and Cgs, so use the original AC extraction file to verify point values before quoting them separately.

## Repository contents

| Location | Contents |
| --- | --- |
| [decks/process](decks/process) | Sentaurus Process deck for structure generation |
| [decks/device](decks/device) | Sentaurus Device decks for the two DC sweeps and the AC extraction |
| [results/figures](results/figures) | Device schematic and six plots extracted from the report |
| [Project report](docs/95nm-pmos-report.docx) | Original write-up, simulation listings, and tabulated values |

## Running the simulations

1. In a licensed Sentaurus environment, run the process deck with Sentaurus Process. Check the resulting gate geometry and the source, drain, gate, and body contacts in Sentaurus Visual.
2. Make the final grid available as `pmos_final_fps.tdr` in each device run directory, or update the Grid entry in each device deck to its actual path.
3. In Sentaurus Workbench, define the parameter `temp` with values 300, 325, 350, 375, and 400. Preprocess and run each device deck with Sentaurus Device in a separate directory per analysis and temperature.
4. Open the DC current outputs in Sentaurus Visual. Plot drain total current against gate outer voltage for the transfer sweep and drain outer voltage for the output sweep. For AC, open the ACExtract output and plot the g–g, g–s, g–d, and d–s capacitance entries against gate bias.

The decks were transcribed from the report. The temperature parameter names were unified as `@temp@`. The figures are from the original study. These packaged decks have not been rerun. The original Workbench project, raw output files, and simulator version were unavailable. The process listing specifies a boron dose of 10²⁰ cm⁻² at 0.15 keV. Verify that unusually large dose against the original run before using the deck for quantitative comparisons.

## Author

Priyansh Sarkar
