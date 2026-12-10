# 95 nm PMOS process simulation

[pmos.cmd](pmos.cmd) builds the two-dimensional PMOS structure used by the [electrical simulation decks](../device/). The process starts with half of the device. A gate mask extends 47.5 nm from the symmetry boundary, and a reflection step produces the nominal 95 nm gate.

## Fabrication sequence

| Step | Operation in the deck |
| --- | --- |
| Silicon and mesh | Define a silicon half-structure 0.5 µm deep and 0.8 µm wide. Initialize the body with arsenic at 5 × 10¹⁷ cm⁻³ and use 1 nm vertical mesh spacing at the silicon surface. |
| Gate stack | Deposit 5 nm of oxide followed by polysilicon. Pattern the polysilicon with the gate mask and etch the exposed oxide. |
| Source and drain implant | Refine the silicon mesh near the gate and implant boron at 0.15 keV with a 7° tilt. The report lists a dose of 10²⁰ cm⁻². This unusually large value should be checked against the original simulation input before quantitative reuse. |
| Spacers and anneal | Deposit nitride and etch it anisotropically to form sidewall spacers. Anneal at 700 °C for 5 s. |
| Contacts and reflection | Deposit and pattern aluminium, then reflect the half-structure. Assign the source and drain contacts to aluminium, the gate contact to polysilicon, and the body contact to the bottom of the silicon. |

## Running the deck

From this directory in a configured Synopsys Sentaurus environment, run:

```bash
sprocess pmos.cmd
```

The deck saves structures at the following stages. The names in the table are the base names passed to the `struct tdr` command.

| Base name | Saved stage |
| --- | --- |
| `pmos1` | Patterned gate stack |
| `pmos3` | Boron implant and nitride spacers, before annealing |
| `pmos_diffuse` | After annealing |
| `pmos4` | Patterned aluminium on the half-structure |
| `pmos_final` | Reflected device with all four contacts assigned |

Open the final TDR in Sentaurus Visual to inspect the gate geometry, doping profile, and contact placement. The device decks look for `pmos_final_fps.tdr` in their run directories. Copy the final grid there or update each deck’s `Grid` entry to point to the generated file.

The process deck was transcribed from the [original project report](../../docs/95nm-pmos-report.docx). The packaged copy has not been rerun in Sentaurus.
