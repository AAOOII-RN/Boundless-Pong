function rgba(a, b, c, d)
    local t = {a/255, b/255, c/255, d}
    return t
end

FCC = {}

FCC["brown1"]   = rgba(219, 145, 145)
FCC["brown2"]   = rgba(187, 103, 122)
FCC["brown3"]   = rgba(144, 79, 90)
FCC["peach1"]   = rgba(255, 227, 227)
FCC["peach2"]   = rgba(255, 202, 184)
FCC["peach3"]   = rgba(245, 171, 160)
FCC["purple1"]  = rgba(171, 134, 255)
FCC["purple2"]  = rgba(137, 107, 214)
FCC["purple3"]  = rgba(102, 81, 158)
FCC["pink1"]    = rgba(255, 179, 228)
FCC["pink2"]    = rgba(255, 144, 202)
FCC["pink3"]    = rgba(230, 108, 167)
FCC["red1"]     = rgba(255, 150, 150)
FCC["red2"]     = rgba(255, 72, 101)
FCC["red3"]     = rgba(187, 52, 77)
FCC["orange1"]  = rgba(255, 163, 125)
FCC["orange2"]  = rgba(255, 108, 80)
FCC["orange3"]  = rgba(200, 77, 61)
FCC["yellow1"]  = rgba(255, 255, 117)
FCC["yellow2"]  = rgba(255, 205, 0)
FCC["yellow3"]  = rgba(233, 163, 0)
FCC["green1"]   = rgba(171, 255, 104)
FCC["green2"]   = rgba(62, 186, 73)
FCC["green3"]   = rgba(0, 134, 74)
FCC["blue1"]    = rgba(0, 194, 255)
FCC["blue2"]    = rgba(0, 140, 255)
FCC["blue3"]    = rgba(0, 106, 212)
FCC["white1"]   = rgba(135, 139, 160)
FCC["white2"]   = rgba(221, 224, 240)
FCC["white3"]   = rgba(254, 255, 255)
FCC["black1"]   = rgba(91, 91, 118)
FCC["black2"]   = rgba(60, 60, 80)
FCC["black3"]   = rgba(26, 26, 37)

function fcv(fcc, a)
    local fcc2 = FCC[fcc]
    fcc2[4] = a or 1
    return fcc2
end

function fcvlerp(fcv1, fcv2, t)
    return {fcv1[1]+t*(fcv2[1]-fcv1[1]), fcv1[2]+t*(fcv2[2]-fcv1[2]), fcv1[3]+t*(fcv2[3]-fcv1[3]), fcv1[4]+t*(fcv2[4]-fcv1[4])}
end