-- ============================================================
-- Español - archivo de idioma de opamp (leído como datos, lib/i18n.lua).
-- Cada texto tiene un id: forms (los controles y los elementos del formulario,
-- por su id), strings (los textos del programa: "result.gain"...), notes
-- (por el id de cada montaje). Para añadir un idioma: copiar este archivo
-- en xx.lua y traducir los textos (nunca los id).
-- ============================================================
return {
  name = "Español",
  -- the texts of the forms, by the id of their controls and of their items (lib/i18n.lua)
  forms = {
    opamp = {
      _match = {
        ["^p%d_%d$"] = {
          hint = "Unidades: p n u m k M  (10k, 4k7, 100n, 2.2u, 1k)",
        },
      },
      _title = "Montajes con amplificador operacional",
      cdec = {
        hint = "El condensador de desacoplo de la referencia (hacia 0 V)",
      },
      circuits = {
        hint = "Los montajes (Arriba / Abajo)",
      },
      coupling = {
        hint = "AC: una señal alterna a través de condensadores. DC: una señal continua (pila, sensor, sonda), conectada directamente",
        items = {
          ac = "AC (Cin / Cout, centrada en Vcc/2)",
          dc = "DC (directa, referencia Vref)",
        },
      },
      g_params = "Parámetros",
      l_cdec = "C desacoplo",
      l_coupling = "Acoplamiento",
      l_lang = "Idioma",
      l_theme = "Tema",
      theme = {
        hint = "El aspecto de la ventana (se guarda para la próxima vez)",
      },
      l_rdiv = "R del divisor",
      l_supply = "Alimentación",
      l_vref0 = "0 = masa",
      lang = {
        hint = "Los idiomas: un archivo por idioma en la carpeta langs",
      },
      r2r = {
        hint = "AO rail-to-rail: la salida llega a 50 mV de los rieles (si no, 1,5 V)",
        text = "Rail-to-rail",
      },
      rdiv = {
        hint = "Las dos resistencias iguales del divisor Vcc/2",
      },
      scope = {
        hint = "Pase el ratón por la pantalla: los valores bajo el cursor",
      },
      supply = {
        hint = "Simétrica: ±Vcc alrededor de 0 V. Simple: 0 / +Vcc, la señal está centrada en Vcc/2",
        items = {
          buffered = "Simple (+V / 0 V), divisor con buffer",
          single = "Simple (+V / 0 V), divisor resistivo",
          symmetrical = "Simétrica (+V / 0 / −V)",
        },
      },
      title = "Montajes con amplificador operacional",
      vcc = {
        hint = "La tensión de alimentación; la salida se satura a 1,5 V de los rieles",
      },
      view = {
        hint = "Las señales, la explicación del montaje, los consejos para realizarlo",
        items = {
          how = "Funcionamiento",
          scope = "Osciloscopio",
          tips = "Recomendaciones",
        },
      },
      cin = { hint = "El condensador de acoplamiento de entrada (paso alto con la resistencia de entrada)" },
      cout = { hint = "El condensador de acoplamiento de salida (paso alto con una carga de 10 kΩ)" },
      vref = {
        hint = "La referencia de la señal (la entrada + de los montajes inversores): 0 V es la masa",
      },
    },
  },
  -- the texts of the program, by their id: translate("result.gain")
  strings = {
    -- circuit
    ["circuit.bandPass.desc"] = "Deja pasar una banda de frecuencias (realimentación múltiple, 2.º orden, inversor).",
    ["circuit.bandPass.name"] = "Filtro paso banda",
    ["circuit.bandPass.short"] = "Paso banda",
    ["circuit.bandStop.desc"] = "Rechaza una banda de frecuencias (doble T pasivo + seguidor).",
    ["circuit.bandStop.name"] = "Filtro elimina banda",
    ["circuit.bandStop.short"] = "Elimina banda",
    ["circuit.comparatorLed.desc"] = "Enciende un LED cuando Vin supera una referencia fijada por un divisor de tensión.",
    ["circuit.comparatorLed.name"] = "Comparador con LED",
    ["circuit.comparatorLed.short"] = "Comparador + LED",
    ["circuit.comparatorZener.desc"] = "Compara Vin con una referencia mantenida por un diodo Zener (independiente de la alimentación).",
    ["circuit.comparatorZener.name"] = "Comparador con referencia Zener",
    ["circuit.comparatorZener.short"] = "Comparador (ref. Zener)",
    ["circuit.differential.desc"] = "Amplifica la diferencia entre dos tensiones (V1 senoidal 1 kHz, V2 continua).",
    ["circuit.differential.name"] = "Amplificador diferencial",
    ["circuit.differential.short"] = "Diferencial",
    ["circuit.differentiator.desc"] = "Realiza la derivada de la señal: un triángulo se convierte en un cuadrado.",
    ["circuit.differentiator.name"] = "Derivador",
    ["circuit.differentiator.short"] = "Derivador",
    ["circuit.follower.desc"] = "Ganancia 1, adaptación de impedancia (buffer).",
    ["circuit.follower.name"] = "Seguidor de tensión",
    ["circuit.follower.short"] = "Seguidor de tensión",
    ["circuit.highPass.desc"] = "Deja pasar las altas frecuencias (Sallen-Key, 2.º orden, 40 dB/década).",
    ["circuit.highPass.name"] = "Filtro paso alto",
    ["circuit.highPass.short"] = "Paso alto",
    ["circuit.integrator.desc"] = "Realiza la integral de la señal: un cuadrado se convierte en un triángulo.",
    ["circuit.integrator.name"] = "Integrador",
    ["circuit.integrator.short"] = "Integrador",
    ["circuit.inverting.desc"] = "Amplifica invirtiendo la fase (180°).",
    ["circuit.inverting.name"] = "Amplificador inversor",
    ["circuit.inverting.short"] = "Inversor",
    ["circuit.lowPass.desc"] = "Deja pasar las bajas frecuencias (Sallen-Key, 2.º orden, 40 dB/década).",
    ["circuit.lowPass.name"] = "Filtro paso bajo",
    ["circuit.lowPass.short"] = "Paso bajo",
    ["circuit.nonInverting.desc"] = "Amplifica sin invertir la fase.",
    ["circuit.nonInverting.name"] = "Amplificador no inversor",
    ["circuit.nonInverting.short"] = "No inversor",
    ["circuit.schmittZener.desc"] = "Comparador con dos umbrales (histéresis), salida limitada por dos Zener (Vin senoidal 1 kHz).",
    ["circuit.schmittZener.name"] = "Disparador de Schmitt con limitador Zener",
    ["circuit.schmittZener.short"] = "Schmitt + limitador Zener",
    ["circuit.summing.desc"] = "Suma varias tensiones (sumador inversor; V1 senoidal 1 kHz, V2 continua).",
    ["circuit.summing.name"] = "Amplificador sumador",
    ["circuit.summing.short"] = "Sumador",
    -- msg
    ["msg.coupling"] = " Cin: corte {1}, Cout (10 kΩ): {2}.",
    ["msg.single"] = "Alim. simple: Vcc/2 = {1}, fuente {2}. Salida {3} … {4}.",
    ["msg.singleDc"] = "Alim. simple, DC: referencia Vref = {1}. Salida {2} … {3}.",
    ["msg.symmetrical"] = "Saturación de la salida ±{1}.   Unidades: p n u m k M  (4k7 = 4,7 k)",
    -- param
    ["param.c"] = "C",
    ["param.frequency"] = "Frecuencia",
    ["param.gainK"] = "Ganancia K",
    ["param.r"] = "R",
    ["param.r1"] = "R1",
    ["param.r1Feedback"] = "R1 (realimentación)",
    ["param.r1Vcc"] = "R1 (hacia +Vcc)",
    ["param.r2"] = "R2",
    ["param.r2Ground"] = "R2 (hacia 0 V)",
    ["param.rLed"] = "R LED",
    ["param.rOut"] = "R salida",
    ["param.rf"] = "Rf",
    ["param.rin"] = "Rin",
    ["param.rzVcc"] = "Rz (hacia +Vcc)",
    ["param.v1MaxRamp"] = "V1 máx (rampa)",
    ["param.v1Peak"] = "V1 pico",
    ["param.v2Dc"] = "V2 (continua)",
    ["param.vinMaxRamp"] = "Vin máx (rampa)",
    ["param.vinPeak"] = "Vin pico",
    ["param.vinSquare"] = "Vin (cuadrada)",
    ["param.vinStep"] = "Vin (escalón)",
    ["param.vinTriangle"] = "Vin (triangular)",
    ["param.vz"] = "Tensión Zener Vz",
    -- result
    ["result.bandwidth"] = "Ancho de banda (−3 dB)",
    ["result.centreFreq"] = "Frecuencia central",
    ["result.commonMode"] = "Modo común",
    ["result.currentRout"] = "Corriente en R salida",
    ["result.cutoffFreq"] = "Frecuencia de corte",
    ["result.diffGain"] = "Ganancia diferencial",
    ["result.dividerCurrent"] = "Corriente del divisor",
    ["result.gain"] = "Ganancia",
    ["result.gainAtF0"] = "Ganancia en f0",
    ["result.gainResistors"] = "Resistencias de ganancia",
    ["result.hysteresis"] = "Histéresis",
    ["result.inputImpedance"] = "Impedancia de entrada",
    ["result.inputSlope"] = "Pendiente de entrada",
    ["result.ledCurrent"] = "Corriente LED",
    ["result.ledOn"] = "LED encendido",
    ["result.notchFreq"] = "Frecuencia de rechazo",
    ["result.outputHigh"] = "Salida alta",
    ["result.outputImpedance"] = "Impedancia de salida",
    ["result.outputLevels"] = "Niveles de salida",
    ["result.outputOffset"] = "Desplazamiento de salida",
    ["result.outputSlope"] = "Pendiente de salida",
    ["result.passbandGain"] = "Ganancia en la banda",
    ["result.phaseShift"] = "Desfase",
    ["result.refDivider"] = "Referencia (divisor de tensión)",
    ["result.refVz"] = "Referencia = Vz",
    ["result.rejectionAtF0"] = "Rechazo en f0",
    ["result.slope"] = "Pendiente",
    ["result.thresholds"] = "Umbrales",
    ["result.timeToSaturation"] = "Tiempo hasta la saturación",
    ["result.unityGainFreq"] = "Frecuencia de ganancia unidad",
    ["result.voutMinusVref"] = "Vout − Vref",
    ["result.voutPeak"] = "Vout pico",
    ["result.voutPeakTriangle"] = "Vout pico (triangular)",
    ["result.voutRange"] = "Rango de Vout",
    ["result.voutSquare"] = "Vout (cuadrada)",
    ["result.weightV1"] = "Peso de V1",
    ["result.weightV2"] = "Peso de V2",
    ["result.zenerCurrent"] = "Corriente Zener",
    ["result.zenerPower"] = "Potencia Zener",
    -- section
    ["section.amplifiers"] = "Amplificadores",
    ["section.comparators"] = "Comparadores",
    ["section.filters"] = "Filtros activos",
    ["section.signal"] = "Tratamiento de la señal",
    -- ui
    ["ui.bodePlot"] = "Diagrama de Bode",
    ["ui.cDec"] = "C desacoplo",
    ["ui.designTips"] = "recomendaciones",
    ["ui.dividerR"] = "R del divisor",
    ["ui.gain"] = "ganancia",
    ["ui.gainDb"] = "ganancia (dB)",
    ["ui.howItWorks"] = "funcionamiento",
    ["ui.oscilloscope"] = "Osciloscopio",
    ["ui.phase"] = "fase",
    ["ui.phaseDeg"] = "fase (°)",
    ["ui.singleSupply"] = "Alimentación simple (+V / 0 V)",
    ["ui.singleSupplyDc"] = "Alimentación simple (+V / 0 V), señal continua",
    ["ui.supply"] = "Alimentación",
    ["ui.warnings"] = "⚠ Atención",
    ["ui.voltageSingle"] = "Tensión  (+V)",
    ["ui.voltageSym"] = "Tensión  (±V)",
    -- value
    ["value.buffered"] = "{1} (con buffer)",
    ["value.followerNoRaRb"] = "seguidor (sin Ra, Rb)",
    ["value.minusInfinity"] = "−∞ dB (ideal)",
    ["value.off"] = "apagado",
    ["value.percentOfTime"] = "{1} % del tiempo",
    ["value.qPassiveTwinT"] = "0,25 (doble T pasivo)",
    ["value.rbTimesRa"] = "Rb = {1} × Ra",
    ["value.rejectedMatched"] = "rechazado (R emparejadas)",
    ["value.veryHigh"] = "muy alta",
    ["value.veryHighInput"] = "muy alta (entrada del AO)",
    ["value.zeroOhmBuffered"] = "≈ 0 Ω (con buffer)",
    -- warn
    ["warn.belowZeroGiveRef"] = "La salida debería bajar de 0 V: dé una referencia a la entrada + (Vref > 0) o use un montaje no inversor",
    ["warn.belowZeroRaiseVref"] = "La salida debería bajar de 0 V: aumente Vref o reduzca la ganancia",
    ["warn.clipped"] = "Salida recortada por la alimentación",
    ["warn.inputOutOfRange"] = "Una entrada sale del rango 0 … +Vcc: reduzca su amplitud",
    ["warn.kAbove3"] = "K ≥ 3: el filtro oscila",
    ["warn.kBelow1"] = "K debe ser ≥ 1 (ganancia no inversora)",
    ["warn.ledTooHigh"] = "Corriente LED demasiado alta: aumente R LED",
    ["warn.ledTooLow"] = "Corriente LED inferior a 1 mA: reduzca R LED",
    ["warn.noSwitching"] = "Vin nunca cruza los umbrales: no hay conmutación",
    ["warn.notValid"] = "{1}: valor incorrecto",
    ["warn.couplingHigh"] = "Cin / Cout cortan a {1}: auméntelos (la señal está a {2})",
    ["warn.rOutTooSmall"] = "R salida demasiado baja: se piden más de 20 mA al AO",
    ["warn.railToRail"] = "La salida no puede bajar de {1} con este AO: use un AO rail-to-rail",
    ["warn.refSource"] = "La fuente Vcc/2 añade un {1} % a {2}: aumente C desacoplo, reduzca R del divisor o póngale un buffer",
    ["warn.saturatedLower"] = "Saturación: reduzca R·C o la frecuencia",
    ["warn.saturatedRaise"] = "Saturación: aumente R·C o la frecuencia",
    ["warn.vccBelowVz"] = "Vcc inferior a Vz: el Zener no conduce",
    ["warn.vinNeverVref"] = "Vin nunca alcanza Vref: el LED permanece apagado",
    ["warn.vinNeverVz"] = "Vin nunca alcanza Vz: no hay conmutación",
    ["warn.zenerHighPower"] = "Potencia Zener superior a 400 mW: aumente Rz",
    ["warn.zenerLowCurrent"] = "Corriente Zener inferior a 1 mA: referencia inestable, reduzca Rz",
    ["warn.zenersUseless"] = "Vz + 0,7 V supera Vsat: los Zener no tienen efecto",
  },
  -- by the id of each circuit (single, singleDc: the single supply): how (how it works),
  -- tips (design tips). A line: a paragraph; "• ": a tip; "! ": a warning.
  notes = {
    bandPass = {
      how = "Célula de realimentación múltiple (Deliyannis): dos condensadores y dos resistencias alrededor de un AO inversor.\n" ..
            "Solo pasan las frecuencias cercanas a f0; por debajo y por encima, la ganancia baja 20 dB por década.\n" ..
            "f0 = 1 / (2π · C · √(R1 · R2)), la selectividad Q = ½ · √(R2 / R1), y la ganancia en f0 vale −R2 / (2 · R1).",
      tips = "• Una relación R2 / R1 mayor hace el filtro más selectivo: Q = 5 requiere R2 = 100 × R1.\n" ..
             "• La ganancia en f0 crece con Q (2 · Q²): atenúe la entrada si es necesario.\n" ..
             "• Utilizable hasta Q ≈ 10 a 15; más allá, use un filtro de variables de estado.\n" ..
             "! El AO debe tener un GBW muy superior a 20 · Q² · f0.",
    },
    bandStop = {
      how = "El doble T está formado por dos redes en T en paralelo: R – R con 2C hacia masa, y C – C con R / 2 hacia masa.\n" ..
            "En f0 = 1 / (2π · R · C), sus dos señales son iguales y opuestas y se anulan: una muesca profunda. Lejos de f0, uno de los dos caminos deja pasar la señal.\n" ..
            "El seguidor actúa como buffer de la salida; el rechazo es ancho (Q = 0,25).",
      tips = "• Uso clásico: eliminar el zumbido de 50 / 60 Hz.\n" ..
             "• La profundidad de la muesca depende del emparejamiento: componentes al 1 % o mejor, ajuste una R.\n" ..
             "• El bootstrap (una parte de la salida llevada al punto de masa del T) lo hace más selectivo.\n" ..
             "• Atáquelo con una impedancia baja (un seguidor) y cárguelo poco.",
    },
    comparatorLed = {
      how = "Sin realimentación: el AO trabaja con toda su ganancia en lazo abierto (100 000 o más).\n" ..
            "En cuanto Vin supera la referencia de la entrada −, aunque sea por un milivoltio, la salida conmuta a +Vsat; por debajo, a −Vsat.\n" ..
            "El divisor R1 / R2 fija la referencia: Vref = Vcc · R2 / (R1 + R2).\n" ..
            "El LED y su resistencia muestran el estado de la salida (parpadea con el punto del osciloscopio).",
      tips = "• R LED = (Vsat − 2 V) / I LED: de 5 a 15 mA para un LED estándar.\n" ..
             "! En estado bajo el LED recibe −Vsat en inversa (5 V máx.): añada un 1N4148 en serie, o use alimentación simple.\n" ..
             "• Un comparador de verdad (LM393, LM339) conmuta más rápido; su salida en colector abierto necesita una resistencia de pull-up.\n" ..
             "• Una señal ruidosa o lenta hace oscilar la salida alrededor de Vref: use un disparador de Schmitt.\n" ..
             "• 100 nF en paralelo con R2 mantienen limpia la referencia.",
    },
    comparatorZener = {
      how = "El diodo Zener, polarizado en inversa a través de Rz, mantiene en sus bornes una tensión Vz casi constante sea cual sea la alimentación: a diferencia de un divisor de tensión, la referencia ya no sigue a Vcc.\n" ..
            "El AO compara Vin con Vz: la salida pasa a +Vsat cuando Vin > Vz, y a −Vsat en caso contrario.",
      tips = "• Rz = (Vcc − Vz) / Iz: apunte a 2 a 10 mA para que el Zener esté bien en su zona de regulación.\n" ..
             "• La potencia Pz = Vz · Iz debe quedar por debajo del valor nominal (a menudo 400 o 500 mW).\n" ..
             "• Los Zener de 5,1 a 6,2 V son los que menos derivan con la temperatura.\n" ..
             "• Para una referencia precisa, use un TL431, un LM4040 o un REF02.\n" ..
             "• 100 nF en paralelo con el Zener eliminan su ruido.",
    },
    differential = {
      how = "Combina el amplificador inversor (V1) y el no inversor (V2, a través del divisor R1 / R2 en la entrada +).\n" ..
            "Con la misma relación en ambos lados, todo lo que es común a V1 y V2 se anula y solo se amplifica la diferencia: Vout = R2 / R1 · (V2 − V1).\n" ..
            "Sirve para medir un shunt de corriente, un puente de medida o una línea balanceada.",
      tips = "• El rechazo del modo común depende del emparejamiento: resistencias al 0,1 % o red emparejada.\n" ..
             "• Las dos entradas no tienen la misma impedancia (R1 y R1 + R2): ponga un buffer a las fuentes débiles.\n" ..
             "• Para una versión precisa y de alta impedancia, use un amplificador de instrumentación (INA128, AD620).\n" ..
             "! Las tensiones de las entradas deben permanecer en el rango de modo común del AO.",
    },
    differentiator = {
      how = "Aquí el condensador está en la entrada: la corriente que lo atraviesa vale C · dVin / dt, y pasa por R.\n" ..
            "La salida sigue la pendiente de la entrada: Vout = −R · C · dVin / dt. Un triángulo se convierte en un cuadrado, un seno en un coseno.\n" ..
            "La ganancia sube 20 dB por década: amplifica las variaciones rápidas, y el ruido.",
      tips = "! Solo, es inestable y muy ruidoso: añada una resistencia Rs (R / 10 a R / 50) en serie con C.\n" ..
             "• Un pequeño condensador en paralelo con R también limita la ganancia en alta frecuencia.\n" ..
             "• Ganancia 1 en f = 1 / (2π · R · C): por debajo, la señal se atenúa.\n" ..
             "• Útil para detectar flancos y variaciones; en regulación, prefiera un PID con un término D filtrado.",
    },
    follower = {
      how = "La salida está conectada a la entrada −: el AO copia exactamente la entrada + en su salida (ganancia 1).\n" ..
            "Casi no toma corriente de la fuente y puede suministrar varias decenas de mA: aísla una fuente débil de una carga pesada (adaptación de impedancia, buffer).",
      tips = "• Se coloca tras un divisor de tensión, un potenciómetro o un filtro, para que la carga no modifique su tensión.\n" ..
             "• Elija un AO estable con ganancia unidad (la mayoría lo son, algunos AO rápidos no).\n" ..
             "• 100 Ω en serie con la salida evitan las oscilaciones con un cable largo o una carga capacitiva.\n" ..
             "! La corriente de salida es limitada (unos 20 mA): añada un transistor para más.",
    },
    highPass = {
      how = "La misma célula Sallen-Key con R y C intercambiados: los condensadores bloquean las bajas frecuencias.\n" ..
            "Por encima de fc la señal pasa con la ganancia K; por debajo, la ganancia baja 40 dB por década.\n" ..
            "fc = 1 / (2π · R · C), y Q = 1 / (3 − K).",
      tips = "• Elimina la continua, el zumbido o las vibraciones por debajo de fc (20 Hz en audio, por ejemplo).\n" ..
             "• K = 1,586 para una respuesta Butterworth (Q = 0,707).\n" ..
             "• El ancho de banda del AO (GBW) limita la parte alta de la banda.\n" ..
             "! Los condensadores bloquean la continua: la entrada + debe conservar un camino de continua (aquí a través de R).",
    },
    integrator = {
      how = "El condensador del lazo de realimentación se carga con la corriente Vin / R procedente de la masa virtual: su tensión, la salida, es la integral de la entrada: Vout = −1 / (R · C) · ∫ Vin dt.\n" ..
            "Una entrada constante da una rampa, un cuadrado da un triángulo.\n" ..
            "La ganancia baja 20 dB por década y vale 1 en f = 1 / (2π · R · C).",
      tips = "! Cualquier offset de continua también se integra y lleva la salida al tope: coloque una resistencia Rp (unas 10 × R) en paralelo con C.\n" ..
             "• Con Rp, el montaje se convierte en un paso bajo de frecuencia fc = 1 / (2π · Rp · C).\n" ..
             "• Use un condensador de película (poliéster, polipropileno): estable, pocas fugas.\n" ..
             "• Un interruptor o un transistor en paralelo con C pone el integrador a 0.\n" ..
             "• Elija R · C para que el pico A / (4 · f · R · C) quede por debajo de Vsat.",
    },
    inverting = {
      how = "El AO mantiene sus dos entradas a la misma tensión. La entrada + está a 0 V, así que la entrada − es una «masa virtual»: la corriente Vin / Rin que atraviesa Rin no puede entrar en el AO y pasa en su totalidad por Rf.\n" ..
            "La salida vale por tanto Vout = −Rf · Vin / Rin: la ganancia solo depende de la relación entre las dos resistencias, y la señal sale invertida (180°).\n" ..
            "La impedancia de entrada es simplemente Rin.",
      tips = "• Rin entre 1 kΩ y 100 kΩ: más baja, la fuente se carga; más alta, aumentan el ruido y el offset.\n" ..
             "• Una resistencia igual a Rin ‖ Rf entre + y masa compensa el offset debido a las corrientes de polarización.\n" ..
             "• Ancho de banda ≈ GBW / (1 + Rf / Rin): un AO de 1 MHz con una ganancia de 10 da unos 90 kHz.\n" ..
             "• Un pequeño condensador Cf en paralelo con Rf limita el ancho de banda y el ruido: fc = 1 / (2π · Rf · Cf).\n" ..
             "! Mantenga la salida a 1,5 V de los rieles de alimentación, o use un AO rail-to-rail.",
    },
    lowPass = {
      how = "Célula Sallen-Key: dos células RC, con el AO (ganancia K) llevando la salida al primer condensador.\n" ..
            "Por debajo de fc la señal pasa con la ganancia K; por encima, la ganancia baja 40 dB por década (2.º orden).\n" ..
            "Con R y C iguales, fc = 1 / (2π · R · C), y la ganancia K fija Q, la forma alrededor de fc: Q = 1 / (3 − K).",
      tips = "• K = 1,586 (Rb = 0,586 · Ra) da una respuesta Butterworth: la más plana, Q = 0,707.\n" ..
             "• K = 1 (seguidor, sin Ra / Rb): Q = 0,5, muy estable, sin ganancia.\n" ..
             "! K ≥ 3 hace oscilar el filtro; cerca de 3, Q se dispara.\n" ..
             "• Resistencias al 1 % y condensadores C0G o de película: fc sigue su tolerancia.\n" ..
             "• ¿Más pendiente? Dos células en serie dan un 4.º orden, 80 dB por década.",
    },
    nonInverting = {
      how = "La señal llega directamente a la entrada +, que no consume corriente: la impedancia de entrada es muy alta.\n" ..
            "El AO ajusta su salida hasta que la entrada −, alimentada por el divisor Rf / R1, sea igual a Vin: Vin = Vout · R1 / (R1 + Rf), por tanto Vout = (1 + Rf / R1) · Vin.\n" ..
            "La salida está en fase con la entrada, y la ganancia nunca puede ser inferior a 1.",
      tips = "• Ideal tras una fuente de alta impedancia: sensor, piezo, micrófono electret.\n" ..
             "• En alterna, una resistencia entre + y masa da un camino de continua a la corriente de polarización.\n" ..
             "• Ganancia 1 + Rf / R1: para una ganancia de 2, Rf = R1 (10 kΩ y 10 kΩ).\n" ..
             "• Ancho de banda ≈ GBW / ganancia.\n" ..
             "! Vin debe permanecer en el rango de modo común del AO.",
    },
    schmittZener = {
      how = "R1 y R2 llevan una parte de la salida a la entrada + (realimentación positiva): el umbral se desplaza con la salida. Mientras la salida está alta, Vin debe superar +VT para hacerla conmutar; una vez baja, Vin debe volver a bajar de −VT.\n" ..
            "Esta diferencia (la histéresis) elimina los rebotes en las señales ruidosas.\n" ..
            "R salida y los dos Zener en serie, en oposición, limitan la salida a ±(Vz + 0,7 V): estable, independiente de la alimentación.",
      tips = "• Histéresis 2 · VT: tómela mayor que el ruido de la señal (a menudo de 0,1 a 1 V).\n" ..
             "• VT = Vo · R2 / (R1 + R2): R1 de unas 5 a 10 × R2 da una histéresis baja.\n" ..
             "• (Vsat − Vo) / R salida es la corriente pedida al AO: no supere unos 20 mA.\n" ..
             "• La salida limitada (±5,4 V con Zener de 4,7 V) puede atacar lógica a través de una resistencia.\n" ..
             "! La carga en Vout también toma corriente a través de R salida: manténgala ligera (10 kΩ o más).",
    },
    single = {
      tips = "• Vcc/2 se obtiene con dos resistencias iguales (10 a 100 kΩ) y un condensador de 10 a 100 µF hacia 0 V; un solo divisor para todo el montaje.\n" ..
             "• Visto desde el montaje, el divisor es una fuente de resistencia R/2: falsea los elementos conectados a Vcc/2 por los que pasa corriente (R1 del no inversor, R2 del Schmitt, elementos de los filtros).\n" ..
             "• El condensador solo corrige en alterna: su impedancia debe ser baja frente a R/2 a la frecuencia más baja.\n" ..
             "• Para una referencia exacta, también en continua, ponga un buffer a Vcc/2 con un seguidor o un TLE2426.\n" ..
             "• Entrada y salida pasan por condensadores de acoplamiento (Cin, Cout): paso alto 1 / (2π · R · C), a situar 10 veces por debajo de la frecuencia útil.\n" ..
             "! Prefiera un AO rail-to-rail (MCP6002, LMV358, TLV2372): un LM358 solo sube hasta Vcc − 1,5 V.",
    },
    singleDc = {
      tips = "• Una señal continua (pila, sensor, sonda, shunt) se conecta directamente, sin condensador: quedaría bloqueada.\n" ..
             "• La referencia del montaje es 0 V (la masa), o una tensión Vref para desplazar el nivel.\n" ..
             "• El no inversor y el seguidor sirven tal cual para una señal positiva: 0–1 V × 5 da 0–5 V.\n" ..
             "! Un inversor con la entrada + a 0 V da una tensión negativa: imposible. Ponga la entrada + a Vref: Vout = Vref − Rf / Rin · (Vin − Vref).\n" ..
             "• Diferencial: la resistencia inferior va a Vref (el pin REF de los amplificadores de instrumentación): Vout = Vref + ganancia · (V2 − V1).\n" ..
             "• Para llegar a 0 V en la salida, hace falta un AO rail-to-rail (MCP6002, TLV2372); un LM358 baja cerca de 0 V solo con poca corriente.\n" ..
             "• Un integrador sobre un nivel continuo deriva hasta la saturación: es una rampa, útil para un temporizador o un generador de rampa.",
    },
    summing = {
      how = "La entrada − es una masa virtual: cada entrada envía una corriente Vi / Ri al nodo, y estas corrientes se suman en Rf.\n" ..
            "La salida es la suma ponderada, invertida: Vout = −Rf · (V1 / R1 + V2 / R2).\n" ..
            "Las entradas no se perturban entre sí: es la base de los mezcladores de audio y de los convertidores D/A sencillos.",
      tips = "• Ri = Rf en todas da una suma simple (invertida); un inversor detrás la vuelve a poner en fase.\n" ..
             "• Ri distintas dan un peso a cada entrada (mezclador, CDA de ponderación binaria).\n" ..
             "• Aquí V2 añade un offset de continua: práctico para desplazar una señal.\n" ..
             "! Sume los picos de todas las entradas: la salida debe quedar por debajo de Vsat.",
    },
  },
}
