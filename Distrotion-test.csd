<Cabbage>
form caption("FixDist V6 - Final") size(300, 280), guiMode("queue"), pluginId("fx06")
display bounds(10, 10, 280, 40), text("Extreme Distorter + Mix Control"), textAlign("center")
rslider bounds(20, 60, 80, 80), channel("strength"), range(200, 5000, 500, 1, 100), text("Strength")
rslider bounds(110, 60, 80, 80), channel("cutoff"), range(2000, 6000, 4000, 1, 1), text("Freq")
rslider bounds(200, 60, 80, 80), channel("gain"), range(0, 1, 0.1, 1, 0.001), text("Gain")
hslider bounds(20, 160, 260, 50), channel("mix"), range(0, 1, 1, 1, 0.01), text("Dry/Wet Mix"), trackerColour(0, 255, 255)
</Cabbage>

<CsoundSynthesizer>
<CsOptions>
-n -d
</CsOptions>
<CsInstruments>

ksmps = 1
nchnls = 2
0dbfs = 1

instr 1
    kStrength chnget "strength"
    kCutoff chnget "cutoff"
    kGain chnget "gain"
    kMix chnget "mix"
    
    aInL, aInR ins

    aPrevL delay1 aInL
    aPrevR delay1 aInR
    
    aDistL = aInL - (kStrength * aPrevL)
    aDistR = aInR - (kStrength * aPrevR)

    aOutL = aDistL * 0.5
    aOutR = aDistR * 0.5

    aLimL limit aOutL, -1, 1
    aLimR limit aOutR, -1, 1

    aFiltL butterlp aLimL, kCutoff
    aFiltL butterlp aFiltL, kCutoff
    aFiltR butterlp aLimR, kCutoff
    aFiltR butterlp aFiltR, kCutoff

    aDC_L dcblock2 aFiltL
    aDC_R dcblock2 aFiltR
    
    aWetL = aDC_L * kGain
    aWetR = aDC_R * kGain

    aFinalL = (aInL * (1 - kMix)) + (aWetL * kMix)
    aFinalR = (aInR * (1 - kMix)) + (aWetR * kMix)

    outs aFinalL, aFinalR
endin

</CsInstruments>
<CsScore>
i 1 0 [60*60*24]
</CsScore>
</CsoundSynthesizer>