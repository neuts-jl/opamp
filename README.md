# Op-amp circuits

An interactive calculator and simulator for 14 classic operational amplifier circuits, written in Lua.

Pick a circuit in the side bar, type your component values, and see at once:

- its **schematic**, with your values on the components;
- its **results** (gain, thresholds, cut-off frequency, Q, currents...) and warnings;
- an **oscilloscope** (input, output, saturation limits, thresholds) or, for the filters, a **Bode plot** (gain and phase). Move the mouse over the screen to read the values under the cursor;
- **how it works** and **design tips** for the circuit.

## Circuits

| Section | Circuit | Parameters (default values) |
|---|---|---|
| Amplifiers | Inverting | Rin 10k, Rf 47k, Vin peak 1 V, frequency 1k |
| Amplifiers | Non-inverting | R1 10k, Rf 22k, Vin peak 1 V, frequency 1k |
| Amplifiers | Voltage follower | Vin peak 2 V, frequency 1k |
| Amplifiers | Differential | R1 10k, R2 33k, V1 peak 1 V, V2 0.5 V DC |
| Amplifiers | Summing | R1 10k, R2 20k, Rf 10k, V1 peak 1 V, V2 2 V DC |
| Comparators | Comparator + LED | R1 10k, R2 4.7k, Vin peak 8 V, frequency 1, R LED 1k |
| Comparators | Comparator (Zener reference) | Rz 2.2k, Vz 5.1 V, Vin peak 8 V, frequency 1k |
| Comparators | Schmitt + Zener limiter | R1 47k, R2 10k, R out 1k, Vz 4.7 V, Vin peak 5 V |
| Signal processing | Integrator | R 10k, C 10n, Vin (square) 1 V, frequency 1k |
| Signal processing | Differentiator | R 47k, C 10n, Vin (triangle) 1 V, frequency 1k |
| Active filters | Low-pass (Sallen-Key) | R 10k, C 10n, gain K 1.586 |
| Active filters | High-pass (Sallen-Key) | R 10k, C 10n, gain K 1.586 |
| Active filters | Band-pass (multiple feedback) | R1 10k, R2 100k, C 10n |
| Active filters | Band-stop (twin-T) | R 10k, C 100n |

## Entering values

SI prefixes `p n u m k M G` are accepted, as well as the usual shorthand and units:

| You type | Meaning |
|---|---|
| `10k` | 10 000 |
| `4k7` | 4.7 k |
| `100nF` | 100 nF |
| `2.2u` | 2.2 µ |
| `1 kHz` | 1000 Hz |
| `-0,5 V` | −0.5 V (the comma works as a decimal point) |
| `1meg` | 1 M |

Note that `m` means milli and `M` means mega.

## Power supply

| Mode | Description |
|---|---|
| Symmetrical (+V / 0 / −V) | The signal is centred on 0 V. |
| Single (+V / 0 V), divider | The reference is made by two equal resistors and a decoupling capacitor. |
| Single (+V / 0 V), buffered divider | Same, with a follower after the divider. |

The default supply voltage is 15 V.

With a single supply, two couplings are available:

- **AC**: the signal goes through the Cin / Cout capacitors and is centred on Vcc/2.
- **DC**: direct connection, referenced to Vref (0 V = ground). Sine and triangle inputs become ramps from 0 V, square inputs become steps.

The **Rail-to-rail** switch sets the output limit to 50 mV from the rails instead of 1.5 V.

## Simulation model

The op-amp is ideal: no bandwidth limit, slew rate, offset or bias current. Only the output saturation near the supply rails is modelled, along with the effect of the Vcc/2 source on single supply circuits. Check real designs against the datasheet of your op-amp.

## Running the program

**Windows:** the executable is not part of this repository; download it from SourceForge, then run `opamp.exe`. Keep the `langs` folder next to it.

**From the sources:** run `opamp.lua`. It needs the `lib` modules (`lib.skin`, `lib.skinform`), which are not part of this folder.

```
lua opamp.lua
```

## Languages

English, French and Spanish are provided. Choose the language in the top right corner; the theme can be changed next to it.

To add a language:

1. Copy `langs/fr.lua` to `langs/xx.lua` (it contains both the form texts and the program texts).
2. Change `name` and translate the texts, never the ids.
3. Restart the program: the new language appears in the list.

## Files

| File | Content |
|---|---|
| `opamp.lua` | The code: calculations, simulation, drawing of the schematics and plots |
| `opamp.form` | The window layout (made with formedit) |
| `opamp.prjform` | The formedit project |
| `langs/en.lua`, `fr.lua`, `es.lua` | The language files |
| `opamp.ico` | The application icon |
