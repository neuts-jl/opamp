-- ============================================================
-- Français - fichier de langue de opamp (lu comme des données, lib/i18n.lua).
-- Chaque texte a un id : forms (les contrôles et les items du formulaire,
-- par leur id), strings (les textes du programme : "result.gain"...), notes
-- (par l'id de chaque montage). Pour ajouter une langue : copier ce fichier
-- en xx.lua et traduire les textes (jamais les id).
-- ============================================================
return {
  name = "Français",
  -- the texts of the forms, by the id of their controls and of their items (lib/i18n.lua)
  forms = {
    opamp = {
      _match = {
        ["^p%d_%d$"] = {
          hint = "Unités : p n u m k M  (10k, 4k7, 100n, 2.2u, 1k)",
        },
      },
      _title = "Montages à amplificateur opérationnel",
      cdec = {
        hint = "Le condensateur de découplage de la référence (vers 0 V)",
      },
      circuits = {
        hint = "Les montages (Haut / Bas)",
      },
      coupling = {
        hint = "AC : un signal alternatif à travers des condensateurs. DC : un signal continu (pile, capteur, sonde), relié directement",
        items = {
          ac = "AC (Cin / Cout, centré sur Vcc/2)",
          dc = "DC (direct, référence Vref)",
        },
      },
      g_params = "Paramètres",
      l_cdec = "C découpl.",
      l_coupling = "Couplage",
      l_lang = "Langue",
      l_theme = "Thème",
      theme = {
        hint = "L'apparence de la fenêtre (gardée pour la prochaine fois)",
      },
      l_rdiv = "R du pont",
      l_supply = "Alimentation",
      l_vref0 = "0 = masse",
      lang = {
        hint = "Les langues : un fichier par langue dans le dossier langs",
      },
      r2r = {
        hint = "AOP rail-to-rail : la sortie va à 50 mV des rails (sinon 1,5 V)",
        text = "Rail-to-rail",
      },
      rdiv = {
        hint = "Les deux résistances égales du pont Vcc/2",
      },
      scope = {
        hint = "Passez la souris sur l'écran : les valeurs sous le curseur",
      },
      supply = {
        hint = "Symétrique : ±Vcc autour de 0 V. Simple : 0 / +Vcc, le signal est centré sur Vcc/2",
        items = {
          buffered = "Simple (+V / 0 V), pont tamponné",
          single = "Simple (+V / 0 V), pont diviseur",
          symmetrical = "Symétrique (+V / 0 / −V)",
        },
      },
      title = "Montages à amplificateur opérationnel",
      vcc = {
        hint = "La tension d'alimentation ; la sortie sature à 1,5 V des rails",
      },
      view = {
        hint = "Les signaux, l'explication du montage, les conseils pour le réaliser",
        items = {
          how = "Fonctionnement",
          scope = "Oscilloscope",
          tips = "Préconisations",
        },
      },
      cin = { hint = "Le condensateur de liaison d'entrée (passe-haut avec la résistance d'entrée)" },
      cout = { hint = "Le condensateur de liaison de sortie (passe-haut avec une charge de 10 kΩ)" },
      vref = {
        hint = "La référence du signal (l'entrée + des montages inverseurs) : 0 V, c'est la masse",
      },
    },
  },
  -- the texts of the program, by their id: translate("result.gain")
  strings = {
    -- circuit
    ["circuit.bandPass.desc"] = "Laisse passer une bande de fréquences (contre-réaction multiple, 2e ordre, inverseur).",
    ["circuit.bandPass.name"] = "Filtre passe-bande",
    ["circuit.bandPass.short"] = "Passe-bande",
    ["circuit.bandStop.desc"] = "Rejette une bande de fréquences (double T passif + suiveur).",
    ["circuit.bandStop.name"] = "Filtre coupe-bande",
    ["circuit.bandStop.short"] = "Coupe-bande",
    ["circuit.comparatorLed.desc"] = "Allume une LED quand Vin dépasse une référence fixée par un pont diviseur.",
    ["circuit.comparatorLed.name"] = "Comparateur avec LED",
    ["circuit.comparatorLed.short"] = "Comparateur + LED",
    ["circuit.comparatorZener.desc"] = "Compare Vin à une référence tenue par une diode Zener (indépendante de l'alimentation).",
    ["circuit.comparatorZener.name"] = "Comparateur à référence Zener",
    ["circuit.comparatorZener.short"] = "Comparateur (réf. Zener)",
    ["circuit.differential.desc"] = "Amplifie la différence entre deux tensions (V1 sinus 1 kHz, V2 continue).",
    ["circuit.differential.name"] = "Amplificateur différentiel",
    ["circuit.differential.short"] = "Différentiel",
    ["circuit.differentiator.desc"] = "Réalise la dérivation du signal : un triangle devient un carré.",
    ["circuit.differentiator.name"] = "Dérivateur",
    ["circuit.differentiator.short"] = "Dérivateur",
    ["circuit.follower.desc"] = "Gain de 1, adaptation d'impédance (tampon).",
    ["circuit.follower.name"] = "Suiveur de tension",
    ["circuit.follower.short"] = "Suiveur de tension",
    ["circuit.highPass.desc"] = "Laisse passer les hautes fréquences (Sallen-Key, 2e ordre, 40 dB/décade).",
    ["circuit.highPass.name"] = "Filtre passe-haut",
    ["circuit.highPass.short"] = "Passe-haut",
    ["circuit.integrator.desc"] = "Réalise l'intégration du signal : un carré devient un triangle.",
    ["circuit.integrator.name"] = "Intégrateur",
    ["circuit.integrator.short"] = "Intégrateur",
    ["circuit.inverting.desc"] = "Amplifie en inversant la phase (180°).",
    ["circuit.inverting.name"] = "Amplificateur inverseur",
    ["circuit.inverting.short"] = "Inverseur",
    ["circuit.lowPass.desc"] = "Laisse passer les basses fréquences (Sallen-Key, 2e ordre, 40 dB/décade).",
    ["circuit.lowPass.name"] = "Filtre passe-bas",
    ["circuit.lowPass.short"] = "Passe-bas",
    ["circuit.nonInverting.desc"] = "Amplifie sans inverser la phase.",
    ["circuit.nonInverting.name"] = "Amplificateur non-inverseur",
    ["circuit.nonInverting.short"] = "Non-inverseur",
    ["circuit.schmittZener.desc"] = "Comparateur à deux seuils (hystérésis), sortie limitée par deux Zener (Vin sinus 1 kHz).",
    ["circuit.schmittZener.name"] = "Trigger de Schmitt à limiteur Zener",
    ["circuit.schmittZener.short"] = "Schmitt + limiteur Zener",
    ["circuit.summing.desc"] = "Additionne plusieurs tensions (sommateur inverseur ; V1 sinus 1 kHz, V2 continue).",
    ["circuit.summing.name"] = "Amplificateur sommateur",
    ["circuit.summing.short"] = "Sommateur",
    -- msg
    ["msg.coupling"] = " Cin : coupure {1}, Cout (10 kΩ) : {2}.",
    ["msg.single"] = "Alim. simple : Vcc/2 = {1}, source {2}. Sortie {3} … {4}.",
    ["msg.singleDc"] = "Alim. simple, DC : référence Vref = {1}. Sortie {2} … {3}.",
    ["msg.symmetrical"] = "Saturation de la sortie ±{1}.   Unités : p n u m k M  (4k7 = 4,7 k)",
    -- param
    ["param.c"] = "C",
    ["param.frequency"] = "Fréquence",
    ["param.gainK"] = "Gain K",
    ["param.r"] = "R",
    ["param.r1"] = "R1",
    ["param.r1Feedback"] = "R1 (réaction)",
    ["param.r1Vcc"] = "R1 (vers +Vcc)",
    ["param.r2"] = "R2",
    ["param.r2Ground"] = "R2 (vers 0 V)",
    ["param.rLed"] = "R LED",
    ["param.rOut"] = "R sortie",
    ["param.rf"] = "Rf",
    ["param.rin"] = "Rin",
    ["param.rzVcc"] = "Rz (vers +Vcc)",
    ["param.v1MaxRamp"] = "V1 max (rampe)",
    ["param.v1Peak"] = "V1 crête",
    ["param.v2Dc"] = "V2 (continue)",
    ["param.vinMaxRamp"] = "Vin max (rampe)",
    ["param.vinPeak"] = "Vin crête",
    ["param.vinSquare"] = "Vin (carré)",
    ["param.vinStep"] = "Vin (échelon)",
    ["param.vinTriangle"] = "Vin (triangle)",
    ["param.vz"] = "Tension Zener Vz",
    -- result
    ["result.bandwidth"] = "Bande passante (−3 dB)",
    ["result.centreFreq"] = "Fréquence centrale",
    ["result.commonMode"] = "Mode commun",
    ["result.currentRout"] = "Courant dans R sortie",
    ["result.cutoffFreq"] = "Fréquence de coupure",
    ["result.diffGain"] = "Gain différentiel",
    ["result.dividerCurrent"] = "Courant du pont",
    ["result.gain"] = "Gain",
    ["result.gainAtF0"] = "Gain à f0",
    ["result.gainResistors"] = "Résistances de gain",
    ["result.hysteresis"] = "Hystérésis",
    ["result.inputImpedance"] = "Impédance d'entrée",
    ["result.inputSlope"] = "Pente d'entrée",
    ["result.ledCurrent"] = "Courant LED",
    ["result.ledOn"] = "LED allumée",
    ["result.notchFreq"] = "Fréquence de réjection",
    ["result.outputHigh"] = "Sortie haute",
    ["result.outputImpedance"] = "Impédance de sortie",
    ["result.outputLevels"] = "Niveaux de sortie",
    ["result.outputOffset"] = "Décalage de sortie",
    ["result.outputSlope"] = "Pente de sortie",
    ["result.passbandGain"] = "Gain dans la bande",
    ["result.phaseShift"] = "Déphasage",
    ["result.refDivider"] = "Référence (pont diviseur)",
    ["result.refVz"] = "Référence = Vz",
    ["result.rejectionAtF0"] = "Réjection à f0",
    ["result.slope"] = "Pente",
    ["result.thresholds"] = "Seuils",
    ["result.timeToSaturation"] = "Temps avant saturation",
    ["result.unityGainFreq"] = "Fréquence de gain unité",
    ["result.voutMinusVref"] = "Vout − Vref",
    ["result.voutPeak"] = "Vout crête",
    ["result.voutPeakTriangle"] = "Vout crête (triangle)",
    ["result.voutRange"] = "Plage de Vout",
    ["result.voutSquare"] = "Vout (carré)",
    ["result.weightV1"] = "Poids de V1",
    ["result.weightV2"] = "Poids de V2",
    ["result.zenerCurrent"] = "Courant Zener",
    ["result.zenerPower"] = "Puissance Zener",
    -- section
    ["section.amplifiers"] = "Amplificateurs",
    ["section.comparators"] = "Comparateurs",
    ["section.filters"] = "Filtres actifs",
    ["section.signal"] = "Traitement du signal",
    -- ui
    ["ui.bodePlot"] = "Diagramme de Bode",
    ["ui.cDec"] = "C découpl.",
    ["ui.designTips"] = "préconisations",
    ["ui.dividerR"] = "R du pont",
    ["ui.gain"] = "gain",
    ["ui.gainDb"] = "gain (dB)",
    ["ui.howItWorks"] = "fonctionnement",
    ["ui.oscilloscope"] = "Oscilloscope",
    ["ui.phase"] = "phase",
    ["ui.phaseDeg"] = "phase (°)",
    ["ui.singleSupply"] = "Alimentation simple (+V / 0 V)",
    ["ui.singleSupplyDc"] = "Alimentation simple (+V / 0 V), signal continu",
    ["ui.supply"] = "Alimentation",
    ["ui.warnings"] = "⚠ Attention",
    ["ui.voltageSingle"] = "Tension  (+V)",
    ["ui.voltageSym"] = "Tension  (±V)",
    -- value
    ["value.buffered"] = "{1} (tamponné)",
    ["value.followerNoRaRb"] = "suiveur (sans Ra, Rb)",
    ["value.minusInfinity"] = "−∞ dB (idéal)",
    ["value.off"] = "éteinte",
    ["value.percentOfTime"] = "{1} % du temps",
    ["value.qPassiveTwinT"] = "0,25 (double T passif)",
    ["value.rbTimesRa"] = "Rb = {1} × Ra",
    ["value.rejectedMatched"] = "rejeté (R appairées)",
    ["value.veryHigh"] = "très élevée",
    ["value.veryHighInput"] = "très élevée (entrée de l'AOP)",
    ["value.zeroOhmBuffered"] = "≈ 0 Ω (tamponné)",
    -- warn
    ["warn.belowZeroGiveRef"] = "La sortie devrait passer sous 0 V : donnez une référence à l'entrée + (Vref > 0) ou prenez un montage non inverseur",
    ["warn.belowZeroRaiseVref"] = "La sortie devrait passer sous 0 V : augmentez Vref ou diminuez le gain",
    ["warn.clipped"] = "Sortie écrêtée par l'alimentation",
    ["warn.inputOutOfRange"] = "Une entrée sort de la plage 0 … +Vcc : réduisez son amplitude",
    ["warn.kAbove3"] = "K ≥ 3 : le filtre oscille",
    ["warn.kBelow1"] = "K doit être ≥ 1 (gain non inverseur)",
    ["warn.ledTooHigh"] = "Courant LED trop fort : augmentez R LED",
    ["warn.ledTooLow"] = "Courant LED sous 1 mA : diminuez R LED",
    ["warn.noSwitching"] = "Vin ne franchit jamais les seuils : pas de basculement",
    ["warn.notValid"] = "{1} : valeur incorrecte",
    ["warn.couplingHigh"] = "Cin / Cout coupent à {1} : augmentez-les (le signal est à {2})",
    ["warn.rOutTooSmall"] = "R sortie trop faible : plus de 20 mA demandés à l'AOP",
    ["warn.railToRail"] = "La sortie ne peut pas descendre sous {1} avec cet AOP : prenez un AOP rail-to-rail",
    ["warn.refSource"] = "La source Vcc/2 ajoute {1} % à {2} : augmentez C découpl., baissez R du pont ou tamponnez-le",
    ["warn.saturatedLower"] = "Saturation : diminuez R·C ou la fréquence",
    ["warn.saturatedRaise"] = "Saturation : augmentez R·C ou la fréquence",
    ["warn.vccBelowVz"] = "Vcc inférieure à Vz : la Zener ne conduit pas",
    ["warn.vinNeverVref"] = "Vin n'atteint jamais Vref : la LED reste éteinte",
    ["warn.vinNeverVz"] = "Vin n'atteint jamais Vz : pas de basculement",
    ["warn.zenerHighPower"] = "Puissance Zener au-delà de 400 mW : augmentez Rz",
    ["warn.zenerLowCurrent"] = "Courant Zener sous 1 mA : référence instable, diminuez Rz",
    ["warn.zenersUseless"] = "Vz + 0,7 V dépasse Vsat : les Zener sont sans effet",
  },
  -- by the id of each circuit (single, singleDc: the single supply): how (how it works),
  -- tips (design tips). A line: a paragraph; "• ": a tip; "! ": a warning.
  notes = {
    bandPass = {
      how = "Cellule à contre-réaction multiple (Deliyannis) : deux condensateurs et deux résistances autour d'un AOP inverseur.\n" ..
            "Seules les fréquences proches de f0 passent ; en dessous et au-dessus, le gain baisse de 20 dB par décade.\n" ..
            "f0 = 1 / (2π · C · √(R1 · R2)), la sélectivité Q = ½ · √(R2 / R1), et le gain à f0 vaut −R2 / (2 · R1).",
      tips = "• Un rapport R2 / R1 plus grand rend le filtre plus sélectif : Q = 5 demande R2 = 100 × R1.\n" ..
             "• Le gain à f0 croît avec Q (2 · Q²) : atténuez l'entrée si besoin.\n" ..
             "• Utilisable jusqu'à Q ≈ 10 à 15 ; au-delà, prenez un filtre à variables d'état.\n" ..
             "! L'AOP doit avoir un GBW bien supérieur à 20 · Q² · f0.",
    },
    bandStop = {
      how = "Le double T est formé de deux réseaux en T en parallèle : R – R avec 2C vers la masse, et C – C avec R / 2 vers la masse.\n" ..
            "À f0 = 1 / (2π · R · C), leurs deux signaux sont égaux et opposés et s'annulent : un creux profond. Loin de f0, l'un des deux chemins laisse passer le signal.\n" ..
            "Le suiveur tamponne la sortie ; la réjection est large (Q = 0,25).",
      tips = "• Usage classique : supprimer le ronflement 50 / 60 Hz.\n" ..
             "• La profondeur du creux dépend de l'appairage : composants à 1 % ou mieux, ajustez une R.\n" ..
             "• Le bootstrap (une partie de la sortie ramenée au point de masse du T) le rend plus sélectif.\n" ..
             "• Attaquez-le avec une basse impédance (un suiveur) et chargez-le peu.",
    },
    comparatorLed = {
      how = "Aucune contre-réaction : l'AOP travaille avec tout son gain en boucle ouverte (100 000 ou plus).\n" ..
            "Dès que Vin dépasse la référence de l'entrée −, même d'un millivolt, la sortie bascule à +Vsat ; en dessous, à −Vsat.\n" ..
            "Le pont R1 / R2 fixe la référence : Vref = Vcc · R2 / (R1 + R2).\n" ..
            "La LED et sa résistance montrent l'état de la sortie (elle clignote avec le spot de l'oscilloscope).",
      tips = "• R LED = (Vsat − 2 V) / I LED : 5 à 15 mA pour une LED standard.\n" ..
             "! À l'état bas la LED reçoit −Vsat en inverse (5 V maxi) : ajoutez une 1N4148 en série, ou alimentez en simple tension.\n" ..
             "• Un vrai comparateur (LM393, LM339) bascule plus vite ; sa sortie à collecteur ouvert demande une résistance de tirage.\n" ..
             "• Un signal bruité ou lent fait osciller la sortie autour de Vref : utilisez un trigger de Schmitt.\n" ..
             "• 100 nF aux bornes de R2 gardent la référence propre.",
    },
    comparatorZener = {
      how = "La diode Zener, polarisée en inverse à travers Rz, garde à ses bornes une tension Vz presque constante quelle que soit l'alimentation : contrairement à un pont diviseur, la référence ne suit plus Vcc.\n" ..
            "L'AOP compare Vin à Vz : la sortie passe à +Vsat quand Vin > Vz, à −Vsat sinon.",
      tips = "• Rz = (Vcc − Vz) / Iz : visez 2 à 10 mA pour que la Zener soit bien dans sa zone de régulation.\n" ..
             "• La puissance Pz = Vz · Iz doit rester sous la valeur nominale (souvent 400 ou 500 mW).\n" ..
             "• Les Zener de 5,1 à 6,2 V dérivent le moins avec la température.\n" ..
             "• Pour une référence précise, utilisez un TL431, un LM4040 ou un REF02.\n" ..
             "• 100 nF aux bornes de la Zener suppriment son bruit.",
    },
    differential = {
      how = "Il combine l'amplificateur inverseur (V1) et le non-inverseur (V2, à travers le pont R1 / R2 sur l'entrée +).\n" ..
            "Avec le même rapport des deux côtés, tout ce qui est commun à V1 et V2 s'annule et seule la différence est amplifiée : Vout = R2 / R1 · (V2 − V1).\n" ..
            "Il sert à mesurer un shunt de courant, un pont de mesure ou une ligne symétrique.",
      tips = "• La réjection du mode commun dépend de l'appairage : résistances à 0,1 % ou réseau appairé.\n" ..
             "• Les deux entrées n'ont pas la même impédance (R1 et R1 + R2) : bufferisez les sources faibles.\n" ..
             "• Pour une version précise et à forte impédance, prenez un amplificateur d'instrumentation (INA128, AD620).\n" ..
             "! Les tensions des entrées doivent rester dans la plage de mode commun de l'AOP.",
    },
    differentiator = {
      how = "Ici le condensateur est à l'entrée : le courant qui le traverse vaut C · dVin / dt, et il passe dans R.\n" ..
            "La sortie suit la pente de l'entrée : Vout = −R · C · dVin / dt. Un triangle devient un carré, un sinus un cosinus.\n" ..
            "Le gain monte de 20 dB par décade : il amplifie les variations rapides, et le bruit.",
      tips = "! Seul, il est instable et très bruyant : ajoutez une résistance Rs (R / 10 à R / 50) en série avec C.\n" ..
             "• Un petit condensateur aux bornes de R limite aussi le gain en haute fréquence.\n" ..
             "• Gain 1 à f = 1 / (2π · R · C) : en dessous, le signal est atténué.\n" ..
             "• Utile pour détecter les fronts et les variations ; en régulation, préférez un PID avec un terme D filtré.",
    },
    follower = {
      how = "La sortie est reliée à l'entrée − : l'AOP recopie exactement l'entrée + sur sa sortie (gain 1).\n" ..
            "Il ne prélève presque aucun courant à la source et peut fournir plusieurs dizaines de mA : il isole une source faible d'une charge lourde (adaptation d'impédance, tampon).",
      tips = "• À placer après un pont diviseur, un potentiomètre ou un filtre, pour que la charge ne modifie pas leur tension.\n" ..
             "• Choisissez un AOP stable en gain unité (la plupart le sont, certains AOP rapides non).\n" ..
             "• 100 Ω en série avec la sortie évitent les oscillations sur un câble long ou une charge capacitive.\n" ..
             "! Le courant de sortie est limité (environ 20 mA) : ajoutez un transistor pour plus.",
    },
    highPass = {
      how = "La même cellule de Sallen-Key avec R et C permutés : les condensateurs bloquent les basses fréquences.\n" ..
            "Au-dessus de fc le signal passe avec le gain K ; en dessous, le gain baisse de 40 dB par décade.\n" ..
            "fc = 1 / (2π · R · C), et Q = 1 / (3 − K).",
      tips = "• Élimine le continu, le ronflement ou les vibrations sous fc (20 Hz en audio, par exemple).\n" ..
             "• K = 1,586 pour une réponse de Butterworth (Q = 0,707).\n" ..
             "• La bande passante de l'AOP (GBW) limite le haut de la bande.\n" ..
             "! Les condensateurs bloquent le continu : l'entrée + doit garder un chemin continu (ici à travers R).",
    },
    integrator = {
      how = "Le condensateur de la boucle de réaction se charge avec le courant Vin / R venant de la masse virtuelle : sa tension, la sortie, est l'intégrale de l'entrée : Vout = −1 / (R · C) · ∫ Vin dt.\n" ..
            "Une entrée constante donne une rampe, un carré donne un triangle.\n" ..
            "Le gain baisse de 20 dB par décade et vaut 1 à f = 1 / (2π · R · C).",
      tips = "! Tout décalage continu est intégré lui aussi et envoie la sortie en butée : placez une résistance Rp (environ 10 × R) aux bornes de C.\n" ..
             "• Avec Rp, le montage devient un passe-bas de fréquence fc = 1 / (2π · Rp · C).\n" ..
             "• Prenez un condensateur film (polyester, polypropylène) : stable, faibles fuites.\n" ..
             "• Un interrupteur ou un transistor aux bornes de C remet l'intégrateur à 0.\n" ..
             "• Choisissez R · C pour que la crête A / (4 · f · R · C) reste sous Vsat.",
    },
    inverting = {
      how = "L'AOP maintient ses deux entrées à la même tension. L'entrée + est à 0 V, donc l'entrée − est une « masse virtuelle » : le courant Vin / Rin qui traverse Rin ne peut pas entrer dans l'AOP et passe en totalité dans Rf.\n" ..
            "La sortie vaut donc Vout = −Rf · Vin / Rin : le gain ne dépend que du rapport des deux résistances, et le signal sort inversé (180°).\n" ..
            "L'impédance d'entrée est simplement Rin.",
      tips = "• Rin entre 1 kΩ et 100 kΩ : plus bas, la source est chargée ; plus haut, bruit et décalage augmentent.\n" ..
             "• Une résistance égale à Rin ‖ Rf entre + et la masse compense le décalage dû aux courants de polarisation.\n" ..
             "• Bande passante ≈ GBW / (1 + Rf / Rin) : un AOP à 1 MHz avec un gain de 10 donne environ 90 kHz.\n" ..
             "• Un petit condensateur Cf aux bornes de Rf limite la bande passante et le bruit : fc = 1 / (2π · Rf · Cf).\n" ..
             "! Gardez la sortie à 1,5 V des rails d'alimentation, ou prenez un AOP rail-to-rail.",
    },
    lowPass = {
      how = "Cellule de Sallen-Key : deux cellules RC, l'AOP (gain K) ramenant la sortie sur le premier condensateur.\n" ..
            "Sous fc le signal passe avec le gain K ; au-dessus, le gain baisse de 40 dB par décade (2e ordre).\n" ..
            "Avec R et C égaux, fc = 1 / (2π · R · C), et le gain K fixe Q, la forme autour de fc : Q = 1 / (3 − K).",
      tips = "• K = 1,586 (Rb = 0,586 · Ra) donne une réponse de Butterworth : la plus plate, Q = 0,707.\n" ..
             "• K = 1 (suiveur, sans Ra / Rb) : Q = 0,5, très stable, sans gain.\n" ..
             "! K ≥ 3 fait osciller le filtre ; près de 3, Q s'envole.\n" ..
             "• Résistances à 1 % et condensateurs C0G ou film : fc suit leur tolérance.\n" ..
             "• Plus raide ? Deux cellules en série donnent un 4e ordre, 80 dB par décade.",
    },
    nonInverting = {
      how = "Le signal arrive directement sur l'entrée +, qui ne consomme aucun courant : l'impédance d'entrée est très élevée.\n" ..
            "L'AOP ajuste sa sortie jusqu'à ce que l'entrée −, alimentée par le pont Rf / R1, soit égale à Vin : Vin = Vout · R1 / (R1 + Rf), donc Vout = (1 + Rf / R1) · Vin.\n" ..
            "La sortie est en phase avec l'entrée, et le gain ne peut jamais être inférieur à 1.",
      tips = "• Idéal derrière une source à forte impédance : capteur, piézo, micro électret.\n" ..
             "• En alternatif, une résistance entre + et la masse donne un chemin continu au courant de polarisation.\n" ..
             "• Gain 1 + Rf / R1 : pour un gain de 2, Rf = R1 (10 kΩ et 10 kΩ).\n" ..
             "• Bande passante ≈ GBW / gain.\n" ..
             "! Vin doit rester dans la plage de mode commun de l'AOP.",
    },
    schmittZener = {
      how = "R1 et R2 ramènent une partie de la sortie sur l'entrée + (réaction positive) : le seuil se déplace avec la sortie. Tant que la sortie est haute, Vin doit dépasser +VT pour la faire basculer ; une fois basse, Vin doit redescendre sous −VT.\n" ..
            "Cet écart (l'hystérésis) supprime les rebonds sur les signaux bruités.\n" ..
            "R sortie et les deux Zener en série, tête-bêche, limitent la sortie à ±(Vz + 0,7 V) : stable, indépendante de l'alimentation.",
      tips = "• Hystérésis 2 · VT : prenez-la plus grande que le bruit du signal (souvent 0,1 à 1 V).\n" ..
             "• VT = Vo · R2 / (R1 + R2) : R1 environ 5 à 10 × R2 donne une faible hystérésis.\n" ..
             "• (Vsat − Vo) / R sortie est le courant demandé à l'AOP : restez sous 20 mA environ.\n" ..
             "• La sortie limitée (±5,4 V avec des Zener de 4,7 V) peut attaquer de la logique à travers une résistance.\n" ..
             "! La charge sur Vout tire aussi du courant à travers R sortie : gardez-la légère (10 kΩ ou plus).",
    },
    single = {
      tips = "• Vcc/2 se fait avec deux résistances égales (10 à 100 kΩ) et un condensateur de 10 à 100 µF vers 0 V ; un seul pont pour tout le montage.\n" ..
             "• Vu du montage, le pont est une source de résistance R/2 : il fausse les éléments reliés à Vcc/2 qui y font passer du courant (R1 du non-inverseur, R2 du Schmitt, éléments des filtres).\n" ..
             "• Le condensateur corrige en alternatif seulement : son impédance doit être faible devant R/2 à la plus basse fréquence.\n" ..
             "• Pour une référence exacte, y compris en continu, tamponnez Vcc/2 avec un suiveur ou un TLE2426.\n" ..
             "• Entrée et sortie passent par des condensateurs de liaison (Cin, Cout) : passe-haut 1 / (2π · R · C), à placer 10 fois sous la fréquence utile.\n" ..
             "! Préférez un AOP rail-to-rail (MCP6002, LMV358, TLV2372) : un LM358 ne monte qu'à Vcc − 1,5 V.",
    },
    singleDc = {
      tips = "• Un signal continu (pile, capteur, sonde, shunt) se relie directement, sans condensateur : il serait bloqué.\n" ..
             "• La référence du montage est 0 V (la masse), ou une tension Vref pour décaler le niveau.\n" ..
             "• Non-inverseur et suiveur conviennent tels quels à un signal positif : 0–1 V × 5 donne 0–5 V.\n" ..
             "! Un inverseur avec l'entrée + à 0 V sort une tension négative : impossible. Mettez l'entrée + à Vref : Vout = Vref − Rf / Rin · (Vin − Vref).\n" ..
             "• Différentiel : la résistance du bas va à Vref (la broche REF des amplis d'instrumentation) : Vout = Vref + gain · (V2 − V1).\n" ..
             "• Pour aller jusqu'à 0 V en sortie, il faut un AOP rail-to-rail (MCP6002, TLV2372) ; un LM358 descend près de 0 V seulement à faible courant.\n" ..
             "• Un intégrateur sur un niveau continu dérive jusqu'à la saturation : c'est une rampe, utile pour un minuteur ou un générateur de rampe.",
    },
    summing = {
      how = "L'entrée − est une masse virtuelle : chaque entrée envoie un courant Vi / Ri dans le nœud, et ces courants s'additionnent dans Rf.\n" ..
            "La sortie est la somme pondérée, inversée : Vout = −Rf · (V1 / R1 + V2 / R2).\n" ..
            "Les entrées ne se perturbent pas entre elles : c'est la base des mélangeurs audio et des convertisseurs N/A simples.",
      tips = "• Ri = Rf partout donne une simple somme (inversée) ; un inverseur derrière la remet en phase.\n" ..
             "• Des Ri différentes donnent un poids à chaque entrée (mélangeur, CNA à pondération binaire).\n" ..
             "• Ici V2 ajoute un décalage continu : pratique pour décaler un signal.\n" ..
             "! Additionnez les crêtes de toutes les entrées : la sortie doit rester sous Vsat.",
    },
  },
}
