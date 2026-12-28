-- ============================================================
-- English - language file of opamp (read as data, lib/i18n.lua).
-- Every text has an id: forms (the controls and items of the form, by
-- their id), strings (the texts of the program: "result.gain"...), notes
-- (by the id of each circuit). To add a language: copy this file to xx.lua
-- and translate the texts (never the ids).
-- ============================================================
return {
  name = "English",
  -- the texts of the forms, by the id of their controls and of their items (lib/i18n.lua)
  forms = {
  },
  -- the texts of the program, by their id: translate("result.gain")
  strings = {
    -- circuit
    ["circuit.bandPass.desc"] = "Lets a band of frequencies through (multiple feedback, 2nd order, inverting).",
    ["circuit.bandPass.name"] = "Band-pass filter",
    ["circuit.bandPass.short"] = "Band-pass",
    ["circuit.bandStop.desc"] = "Rejects a band of frequencies (passive twin-T notch + follower).",
    ["circuit.bandStop.name"] = "Band-stop filter",
    ["circuit.bandStop.short"] = "Band-stop",
    ["circuit.comparatorLed.desc"] = "Lights a LED when Vin goes above a reference set by a divider.",
    ["circuit.comparatorLed.name"] = "Comparator with LED",
    ["circuit.comparatorLed.short"] = "Comparator + LED",
    ["circuit.comparatorZener.desc"] = "Compares Vin with a reference held by a Zener diode (independent of the supply).",
    ["circuit.comparatorZener.name"] = "Comparator with Zener reference",
    ["circuit.comparatorZener.short"] = "Comparator (Zener ref.)",
    ["circuit.differential.desc"] = "Amplifies the difference between two voltages (V1 sine 1 kHz, V2 DC).",
    ["circuit.differential.name"] = "Differential amplifier",
    ["circuit.differential.short"] = "Differential",
    ["circuit.differentiator.desc"] = "Differentiates the signal: a triangle becomes a square wave.",
    ["circuit.differentiator.name"] = "Differentiator",
    ["circuit.differentiator.short"] = "Differentiator",
    ["circuit.follower.desc"] = "Gain of 1, impedance matching (buffer).",
    ["circuit.follower.name"] = "Voltage follower",
    ["circuit.follower.short"] = "Voltage follower",
    ["circuit.highPass.desc"] = "Lets the high frequencies through (Sallen-Key, 2nd order, 40 dB/decade).",
    ["circuit.highPass.name"] = "High-pass filter",
    ["circuit.highPass.short"] = "High-pass",
    ["circuit.integrator.desc"] = "Integrates the signal: a square wave becomes a triangle.",
    ["circuit.integrator.name"] = "Integrator",
    ["circuit.integrator.short"] = "Integrator",
    ["circuit.inverting.desc"] = "Amplifies and inverts the phase (180°).",
    ["circuit.inverting.name"] = "Inverting amplifier",
    ["circuit.inverting.short"] = "Inverting",
    ["circuit.lowPass.desc"] = "Lets the low frequencies through (Sallen-Key, 2nd order, 40 dB/decade).",
    ["circuit.lowPass.name"] = "Low-pass filter",
    ["circuit.lowPass.short"] = "Low-pass",
    ["circuit.nonInverting.desc"] = "Amplifies without inverting the phase.",
    ["circuit.nonInverting.name"] = "Non-inverting amplifier",
    ["circuit.nonInverting.short"] = "Non-inverting",
    ["circuit.schmittZener.desc"] = "Comparator with two thresholds (hysteresis), output clamped by two Zeners (Vin sine 1 kHz).",
    ["circuit.schmittZener.name"] = "Schmitt trigger with Zener limiter",
    ["circuit.schmittZener.short"] = "Schmitt + Zener limiter",
    ["circuit.summing.desc"] = "Adds several voltages (inverting summer; V1 sine 1 kHz, V2 DC).",
    ["circuit.summing.name"] = "Summing amplifier",
    ["circuit.summing.short"] = "Summing",
    -- msg
    ["msg.coupling"] = " Cin: cut-off {1}, Cout (10 kΩ): {2}.",
    ["msg.single"] = "Single supply: Vcc/2 = {1}, source {2}. Output {3} … {4}.",
    ["msg.singleDc"] = "Single supply, DC: reference Vref = {1}. Output {2} … {3}.",
    ["msg.symmetrical"] = "Output saturation ±{1}.   Units: p n u m k M  (4k7 = 4.7 k)",
    -- param
    ["param.c"] = "C",
    ["param.frequency"] = "Frequency",
    ["param.gainK"] = "Gain K",
    ["param.r"] = "R",
    ["param.r1"] = "R1",
    ["param.r1Feedback"] = "R1 (feedback)",
    ["param.r1Vcc"] = "R1 (to +Vcc)",
    ["param.r2"] = "R2",
    ["param.r2Ground"] = "R2 (to 0 V)",
    ["param.rLed"] = "R LED",
    ["param.rOut"] = "R out",
    ["param.rf"] = "Rf",
    ["param.rin"] = "Rin",
    ["param.rzVcc"] = "Rz (to +Vcc)",
    ["param.v1MaxRamp"] = "V1 max (ramp)",
    ["param.v1Peak"] = "V1 peak",
    ["param.v2Dc"] = "V2 (DC)",
    ["param.vinMaxRamp"] = "Vin max (ramp)",
    ["param.vinPeak"] = "Vin peak",
    ["param.vinSquare"] = "Vin (square)",
    ["param.vinStep"] = "Vin (step)",
    ["param.vinTriangle"] = "Vin (triangle)",
    ["param.vz"] = "Zener voltage Vz",
    -- result
    ["result.bandwidth"] = "Bandwidth (−3 dB)",
    ["result.centreFreq"] = "Centre frequency",
    ["result.commonMode"] = "Common mode",
    ["result.currentRout"] = "Current in R out",
    ["result.cutoffFreq"] = "Cut-off frequency",
    ["result.diffGain"] = "Differential gain",
    ["result.dividerCurrent"] = "Divider current",
    ["result.gain"] = "Gain",
    ["result.gainAtF0"] = "Gain at f0",
    ["result.gainResistors"] = "Gain resistors",
    ["result.hysteresis"] = "Hysteresis",
    ["result.inputImpedance"] = "Input impedance",
    ["result.inputSlope"] = "Input slope",
    ["result.ledCurrent"] = "LED current",
    ["result.ledOn"] = "LED on",
    ["result.notchFreq"] = "Notch frequency",
    ["result.outputHigh"] = "Output high",
    ["result.outputImpedance"] = "Output impedance",
    ["result.outputLevels"] = "Output levels",
    ["result.outputOffset"] = "Output offset",
    ["result.outputSlope"] = "Output slope",
    ["result.passbandGain"] = "Pass-band gain",
    ["result.phaseShift"] = "Phase shift",
    ["result.refDivider"] = "Reference (divider)",
    ["result.refVz"] = "Reference = Vz",
    ["result.rejectionAtF0"] = "Rejection at f0",
    ["result.slope"] = "Slope",
    ["result.thresholds"] = "Thresholds",
    ["result.timeToSaturation"] = "Time to saturation",
    ["result.unityGainFreq"] = "Unity gain frequency",
    ["result.voutMinusVref"] = "Vout − Vref",
    ["result.voutPeak"] = "Vout peak",
    ["result.voutPeakTriangle"] = "Vout peak (triangle)",
    ["result.voutRange"] = "Vout range",
    ["result.voutSquare"] = "Vout (square)",
    ["result.weightV1"] = "Weight of V1",
    ["result.weightV2"] = "Weight of V2",
    ["result.zenerCurrent"] = "Zener current",
    ["result.zenerPower"] = "Zener power",
    -- section
    ["section.amplifiers"] = "Amplifiers",
    ["section.comparators"] = "Comparators",
    ["section.filters"] = "Active filters",
    ["section.signal"] = "Signal processing",
    -- ui
    ["ui.bodePlot"] = "Bode plot",
    ["ui.cDec"] = "C dec.",
    ["ui.designTips"] = "design tips",
    ["ui.dividerR"] = "Divider R",
    ["ui.gain"] = "gain",
    ["ui.gainDb"] = "gain (dB)",
    ["ui.howItWorks"] = "how it works",
    ["ui.oscilloscope"] = "Oscilloscope",
    ["ui.phase"] = "phase",
    ["ui.phaseDeg"] = "phase (°)",
    ["ui.singleSupply"] = "Single supply (+V / 0 V)",
    ["ui.singleSupplyDc"] = "Single supply (+V / 0 V), DC signal",
    ["ui.supply"] = "Supply",
    ["ui.warnings"] = "⚠ Warnings",
    ["ui.voltageSingle"] = "Voltage  (+V)",
    ["ui.voltageSym"] = "Voltage  (±V)",
    -- value
    ["value.buffered"] = "{1} (buffered)",
    ["value.followerNoRaRb"] = "follower (no Ra, Rb)",
    ["value.minusInfinity"] = "−∞ dB (ideal)",
    ["value.off"] = "off",
    ["value.percentOfTime"] = "{1} % of the time",
    ["value.qPassiveTwinT"] = "0.25 (passive twin-T)",
    ["value.rbTimesRa"] = "Rb = {1} × Ra",
    ["value.rejectedMatched"] = "rejected (matched R)",
    ["value.veryHigh"] = "very high",
    ["value.veryHighInput"] = "very high (op-amp input)",
    ["value.zeroOhmBuffered"] = "≈ 0 Ω (buffered)",
    -- warn
    ["warn.belowZeroGiveRef"] = "The output would go below 0 V: give the + input a reference (Vref > 0) or use a non-inverting circuit",
    ["warn.belowZeroRaiseVref"] = "The output would go below 0 V: raise Vref or lower the gain",
    ["warn.clipped"] = "Output clipped by the supply rails",
    ["warn.inputOutOfRange"] = "An input goes outside 0 … +Vcc: lower its amplitude",
    ["warn.kAbove3"] = "K ≥ 3: the filter oscillates",
    ["warn.kBelow1"] = "K must be ≥ 1 (non-inverting gain)",
    ["warn.ledTooHigh"] = "LED current too high: raise R LED",
    ["warn.ledTooLow"] = "LED current under 1 mA: lower R LED",
    ["warn.noSwitching"] = "Vin never crosses the thresholds: no switching",
    ["warn.notValid"] = "{1}: not a valid value",
    ["warn.couplingHigh"] = "Cin / Cout cut at {1}: raise them (the signal is at {2})",
    ["warn.rOutTooSmall"] = "R out too small: over 20 mA from the op-amp",
    ["warn.railToRail"] = "The output cannot go below {1} with this op-amp: choose a rail-to-rail op-amp",
    ["warn.refSource"] = "The Vcc/2 source adds {1} % to {2}: raise C dec., lower the divider R or buffer it",
    ["warn.saturatedLower"] = "Saturated: lower R·C or the frequency",
    ["warn.saturatedRaise"] = "Saturated: raise R·C or the frequency",
    ["warn.vccBelowVz"] = "Vcc below Vz: the Zener does not conduct",
    ["warn.vinNeverVref"] = "Vin never reaches Vref: the LED stays off",
    ["warn.vinNeverVz"] = "Vin never reaches Vz: no switching",
    ["warn.zenerHighPower"] = "Zener power over 400 mW: raise Rz",
    ["warn.zenerLowCurrent"] = "Zener current under 1 mA: unstable reference, lower Rz",
    ["warn.zenersUseless"] = "Vz + 0.7 V is above Vsat: the Zeners do nothing",
  },
  -- by the id of each circuit (single, singleDc: the single supply): how (how it works),
  -- tips (design tips). A line: a paragraph; "• ": a tip; "! ": a warning.
  notes = {
    bandPass = {
      how = "Multiple feedback cell (Deliyannis): two capacitors and two resistors around an inverting op-amp.\n" ..
            "Only the frequencies near f0 get through; below and above, the gain falls 20 dB per decade.\n" ..
            "f0 = 1 / (2π · C · √(R1 · R2)), the selectivity Q = ½ · √(R2 / R1), and the gain at f0 is −R2 / (2 · R1).",
      tips = "• A larger R2 / R1 makes it sharper: Q = 5 needs R2 = 100 × R1.\n" ..
             "• The gain at f0 grows with Q (2 · Q²): attenuate the input if needed.\n" ..
             "• Practical up to Q ≈ 10 to 15; above, use a state variable filter.\n" ..
             "! The op-amp needs a GBW well above 20 · Q² · f0.",
    },
    bandStop = {
      how = "The twin-T is two T networks in parallel: R – R with 2C to ground, and C – C with R / 2 to ground.\n" ..
            "At f0 = 1 / (2π · R · C) their two signals are equal and opposite and cancel: a deep notch. Away from f0, one of the paths lets the signal through.\n" ..
            "The follower buffers the output; the notch is wide (Q = 0.25).",
      tips = "• Classic use: removing the 50 / 60 Hz hum.\n" ..
             "• The depth of the notch depends on the matching: 1 % parts or better, trim one R.\n" ..
             "• Bootstrapping (part of the output fed back to the ground point of the T) makes it sharper.\n" ..
             "• Drive it from a low impedance (a follower) and load it lightly.",
    },
    comparatorLed = {
      how = "No feedback: the op-amp works at its full open-loop gain (100 000 or more).\n" ..
            "As soon as Vin is above the reference on the − input, even by a millivolt, the output swings to +Vsat; below it, to −Vsat.\n" ..
            "The divider R1 / R2 sets the reference: Vref = Vcc · R2 / (R1 + R2).\n" ..
            "The LED and its resistor show the state of the output (it blinks with the beam of the oscilloscope).",
      tips = "• R LED = (Vsat − 2 V) / I LED: 5 to 15 mA for a standard LED.\n" ..
             "! In the low state the LED gets −Vsat in reverse (5 V max): add a 1N4148 in series, or use a single supply.\n" ..
             "• A real comparator (LM393, LM339) switches faster; its open collector output needs a pull-up.\n" ..
             "• Noisy or slow signals make the output chatter around Vref: use a Schmitt trigger.\n" ..
             "• 100 nF across R2 keeps the reference clean.",
    },
    comparatorZener = {
      how = "The Zener diode, reverse biased through Rz, keeps an almost constant voltage Vz across it whatever the supply: unlike a divider, the reference no longer follows Vcc.\n" ..
            "The op-amp compares Vin with Vz: the output goes to +Vsat when Vin > Vz, to −Vsat otherwise.",
      tips = "• Rz = (Vcc − Vz) / Iz: aim for 2 to 10 mA, so that the Zener is well into its regulation zone.\n" ..
             "• The Zener power Pz = Vz · Iz must stay below its rating (often 400 or 500 mW).\n" ..
             "• Zeners of 5.1 to 6.2 V drift the least with the temperature.\n" ..
             "• For a precise reference use a TL431, an LM4040 or a REF02.\n" ..
             "• 100 nF across the Zener removes its noise.",
    },
    differential = {
      how = "It combines the inverting amplifier (V1) and the non-inverting one (V2, through the divider R1 / R2 on the + input).\n" ..
            "With the same ratio on both sides, everything common to V1 and V2 cancels out and only the difference is amplified: Vout = R2 / R1 · (V2 − V1).\n" ..
            "Used to read a current shunt, a bridge or a balanced line.",
      tips = "• The common mode rejection depends on the matching: use 0.1 % resistors or a matched network.\n" ..
             "• The two inputs have different impedances (R1 and R1 + R2): buffer weak sources.\n" ..
             "• For a precise, high impedance version use an instrumentation amplifier (INA128, AD620).\n" ..
             "! The voltages on the inputs must stay inside the common mode range of the op-amp.",
    },
    differentiator = {
      how = "Here the capacitor is at the input: the current through it is C · dVin / dt, and it flows through R.\n" ..
            "The output follows the slope of the input: Vout = −R · C · dVin / dt. A triangle becomes a square wave, a sine a cosine.\n" ..
            "The gain rises 20 dB per decade: it amplifies the fast changes, and the noise.",
      tips = "! Alone it is unstable and very noisy: add a resistor Rs (R / 10 to R / 50) in series with C.\n" ..
             "• A small capacitor across R also limits the gain at high frequencies.\n" ..
             "• Gain 1 at f = 1 / (2π · R · C): below it the signal is attenuated.\n" ..
             "• Useful for edge and rate of change detection; for control, prefer a PID with a filtered D term.",
    },
    follower = {
      how = "The output is wired to the − input: the op-amp makes the output copy the + input exactly (gain 1).\n" ..
            "It takes almost no current from the source and can deliver tens of mA: it isolates a weak source from a heavy load (impedance matching, buffer).",
      tips = "• Use it after a divider, a potentiometer or a filter, so that the load does not change their voltage.\n" ..
             "• Choose an op-amp that is stable at unity gain (most are, some fast ones are not).\n" ..
             "• 100 Ω in series with the output keeps it stable on long cables or capacitive loads.\n" ..
             "! The output current is limited (about 20 mA): add a transistor for more.",
    },
    highPass = {
      how = "The same Sallen-Key cell with R and C swapped: the capacitors block the low frequencies.\n" ..
            "Above fc the signal goes through with the gain K; below it the gain falls 40 dB per decade.\n" ..
            "fc = 1 / (2π · R · C), and Q = 1 / (3 − K).",
      tips = "• Removes DC, hum or rumble below fc (20 Hz for audio, for example).\n" ..
             "• K = 1.586 for a Butterworth response (Q = 0.707).\n" ..
             "• The bandwidth of the op-amp (GBW) limits the top of the pass band.\n" ..
             "! The capacitors block DC: the + input still needs a DC path (here through R).",
    },
    integrator = {
      how = "The capacitor in the feedback loop charges with the current Vin / R coming from the virtual ground: its voltage, the output, is the integral of the input: Vout = −1 / (R · C) · ∫ Vin dt.\n" ..
            "A constant input gives a ramp, a square wave a triangle.\n" ..
            "The gain falls 20 dB per decade, and is 1 at f = 1 / (2π · R · C).",
      tips = "! Any DC offset is integrated too and drives the output to a rail: put a resistor Rp (about 10 × R) across C.\n" ..
             "• With Rp the circuit becomes a low-pass filter at fc = 1 / (2π · Rp · C).\n" ..
             "• Use a film capacitor (polyester, polypropylene): stable, low leakage.\n" ..
             "• A switch or a transistor across C resets it to 0.\n" ..
             "• Choose R · C so that the peak A / (4 · f · R · C) stays below Vsat.",
    },
    inverting = {
      how = "The op-amp keeps its two inputs at the same voltage. The + input is at 0 V, so the − input is a \"virtual ground\": the current Vin / Rin through Rin cannot enter the op-amp and all of it flows through Rf.\n" ..
            "The output must therefore be Vout = −Rf · Vin / Rin: the gain depends only on the ratio of the two resistors, and the signal comes out inverted (180°).\n" ..
            "The input impedance is simply Rin.",
      tips = "• Rin between 1 kΩ and 100 kΩ: lower loads the source, higher adds noise and offset.\n" ..
             "• A resistor equal to Rin ‖ Rf from + to ground cancels the offset of the bias currents.\n" ..
             "• Bandwidth ≈ GBW / (1 + Rf / Rin): a 1 MHz op-amp with a gain of 10 gives about 90 kHz.\n" ..
             "• A small capacitor Cf across Rf limits the bandwidth and the noise: fc = 1 / (2π · Rf · Cf).\n" ..
             "! Keep the output 1.5 V away from the rails, or use a rail-to-rail op-amp.",
    },
    lowPass = {
      how = "Sallen-Key cell: two RC sections, the op-amp (gain K) feeding the output back to the first capacitor.\n" ..
            "Below fc the signal goes through with the gain K; above it the gain falls 40 dB per decade (2nd order).\n" ..
            "With equal R and C, fc = 1 / (2π · R · C), and the gain K sets Q, the shape around fc: Q = 1 / (3 − K).",
      tips = "• K = 1.586 (Rb = 0.586 · Ra) gives a Butterworth response: the flattest, Q = 0.707.\n" ..
             "• K = 1 (follower, no Ra / Rb): Q = 0.5, very stable, no gain.\n" ..
             "! K ≥ 3 makes it oscillate; near 3, Q explodes.\n" ..
             "• 1 % resistors and C0G or film capacitors: fc follows their tolerance.\n" ..
             "• Steeper? Two cells in series give a 4th order, 80 dB per decade.",
    },
    nonInverting = {
      how = "The input goes straight to the + input, which takes no current: the input impedance is very high.\n" ..
            "The op-amp drives its output until the − input, fed by the divider Rf / R1, equals Vin: Vin = Vout · R1 / (R1 + Rf), so Vout = (1 + Rf / R1) · Vin.\n" ..
            "The output is in phase with the input, and the gain can never be below 1.",
      tips = "• Ideal behind a high impedance source: sensor, piezo, electret microphone.\n" ..
             "• For AC signals, a resistor from + to ground gives the bias current a DC path.\n" ..
             "• Gain 1 + Rf / R1: for a gain of 2, Rf = R1 (10 kΩ and 10 kΩ).\n" ..
             "• Bandwidth ≈ GBW / gain.\n" ..
             "! Vin must stay inside the common mode range of the op-amp.",
    },
    schmittZener = {
      how = "R1 and R2 bring part of the output back to the + input (positive feedback): the threshold moves with the output. While the output is high, Vin must go above +VT to switch it; once it is low, Vin must drop below −VT.\n" ..
            "This gap (the hysteresis) stops the chatter on noisy signals.\n" ..
            "R out and the two Zeners in series, opposite, clamp the output to ±(Vz + 0.7 V): stable, independent of the supply.",
      tips = "• Hysteresis 2 · VT: make it larger than the noise of the signal (often 0.1 to 1 V).\n" ..
             "• VT = Vo · R2 / (R1 + R2): R1 about 5 to 10 × R2 gives a small hysteresis.\n" ..
             "• (Vsat − Vo) / R out is the op-amp current: keep it under about 20 mA.\n" ..
             "• The clamped output (±5.4 V with 4.7 V Zeners) can drive logic through a resistor.\n" ..
             "! The load on Vout also draws current through R out: keep it light (10 kΩ or more).",
    },
    single = {
      tips = "• Vcc/2 is made with two equal resistors (10 to 100 kΩ) and a 10 to 100 µF capacitor to 0 V; one divider for the whole circuit.\n" ..
             "• Seen from the circuit, the divider is a source of resistance R/2: it shifts the parts tied to Vcc/2 that carry a current (R1 of the non-inverting amplifier, R2 of the Schmitt trigger, parts of the filters).\n" ..
             "• The capacitor only corrects it in AC: its impedance must be small against R/2 at the lowest frequency.\n" ..
             "• For an exact reference, DC included, buffer Vcc/2 with a follower or a TLE2426.\n" ..
             "• The input and the output go through coupling capacitors (Cin, Cout): a high-pass 1 / (2π · R · C), to put 10 times below the useful frequency.\n" ..
             "! Prefer a rail-to-rail op-amp (MCP6002, LMV358, TLV2372): an LM358 only goes up to Vcc − 1.5 V.",
    },
    singleDc = {
      tips = "• A DC signal (battery, sensor, probe, shunt) is connected directly, without a capacitor: it would block it.\n" ..
             "• The reference of the circuit is 0 V (the ground), or a voltage Vref to shift the level.\n" ..
             "• The non-inverting amplifier and the follower suit a positive signal as they are: 0–1 V × 5 gives 0–5 V.\n" ..
             "! An inverting amplifier with its + input at 0 V gives a negative output: impossible. Put the + input at Vref: Vout = Vref − Rf / Rin · (Vin − Vref).\n" ..
             "• Differential: the bottom resistor goes to Vref (the REF pin of instrumentation amplifiers): Vout = Vref + gain · (V2 − V1).\n" ..
             "• To reach 0 V at the output, use a rail-to-rail op-amp (MCP6002, TLV2372); an LM358 only gets near 0 V at a low current.\n" ..
             "• An integrator on a DC level drifts to saturation: it is a ramp, useful for a timer or a ramp generator.",
    },
    summing = {
      how = "The − input is a virtual ground: each input sends a current Vi / Ri into the node, and they all add up in Rf.\n" ..
            "The output is the weighted sum, inverted: Vout = −Rf · (V1 / R1 + V2 / R2).\n" ..
            "The inputs do not disturb each other: it is the base of audio mixers and of simple D/A converters.",
      tips = "• Equal Ri = Rf gives a plain (inverted) sum; an inverter after it puts it back in phase.\n" ..
             "• Different Ri give each input its own weight (a mixer, a binary weighted DAC).\n" ..
             "• Here V2 adds a DC offset: a handy way to shift a signal.\n" ..
             "! Add the peaks of all the inputs: the output must stay below Vsat.",
    },
  },
}
