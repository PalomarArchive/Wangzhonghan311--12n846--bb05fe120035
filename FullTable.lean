module
public import Coverage
public import Anchors
public import Row1
public import Row2
public import Row3
public import Row4
public import Row5
public import Row6
public import Row7
public import Row8
public import Row9
public import Row10
public import Row12
public import Row13
public import Row14
public import Row15
public import Row16
public import Row17
public import Row18
public import Row19
public import Row20
public import Row21
public import Row23
public import Row24
public import Row25
public import Row26
public import Row27
public import Row28
public import Row29
public import Row30
public import Row31
public import Row32
public import Row34
public import Row35
public import Row36
public import Row37
public import Row38
public import Row39
public import Row40
public import Row41
public import Row42
public import Row43
public import Row45
public import Row46
public import Row47
public import Row48
public import Row49
public import Row50
public import Row51
public import Row52
public import Row53
public import Row54
public import Row58
public import Row60
public import Row61
public import Row63
public import Row64
public import Row69
public import Row70
public import Row72
public import Row73
public import Row74
public import Row75
public import Row76
public import Row78
public import Row80
public import Row81
public import Row82
public import Row83
public import Row84
public import Row85
public import Row86
public import Row90
public import Row91
public import Row92
public import Row93
public import Row94
public import Row96
public import Row98
public import Row101
public import Row102
public import Row104
public import Row105
public import Row106
public import Row108
public import Row113
public import Row116
public import Row120
public import Row123
public import Row125
public import Row126
public import Row128
public import Row129
public import Row131
public import Row138
public import Row140
public import Row141
public import Row145
public import Row146
public import Row148
public import Row149
public import Row152
public import Row153
public import Row156
public import Row160
public import Row161
public import Row163
public import Row169
public import Row170
public import Row172
public import Row173
public import Row179
public import Row185
public import Row193
public import Row196
public import Row202
public import Row203
public import Row208
public import Row212
public import Row216
public import Row219
public import Row225
public import Row226
public import Row235
public import Row240
public import Row247
public import Row249
public import Row250
public import Row256
public import Row259
public import Row273
public import Row279
public import Row282
public import Row290
public import Row303
public import Row306
public import Row312
public import Row359
public import Row370
public import Row423
public import Row447
public import Row480

@[expose] public section
namespace Knot846
open Rotation
set_option maxHeartbeats 2000000 in
theorem batch : Band 1 701 :=
  covered
    (from_block (n := 1) Strict.row1)
    (from_block (n := 2) Strict.row2)
    (from_block (n := 3) Strict.row3)
    (from_block (n := 4) Strict.row4)
    (from_block (n := 5) Strict.row5)
    (from_block (n := 6) Strict.row6)
    (from_block (n := 7) Strict.row7)
    (from_block (n := 8) Strict.row8)
    (from_block (n := 9) Strict.row9)
    (from_block (n := 10) Strict.row10)
    (from_block (n := 12) Strict.row12)
    (from_block (n := 13) Strict.row13)
    (from_block (n := 14) Strict.row14)
    (from_block (n := 15) Strict.row15)
    (from_block (n := 16) Strict.row16)
    (from_block (n := 17) Strict.row17)
    (from_block (n := 18) Strict.row18)
    (from_block (n := 19) Strict.row19)
    (from_block (n := 20) Strict.row20)
    (from_block (n := 21) Strict.row21)
    (from_block (n := 23) Strict.row23)
    (from_block (n := 24) Strict.row24)
    (from_block (n := 25) Strict.row25)
    (from_block (n := 26) Strict.row26)
    (from_block (n := 27) Strict.row27)
    (from_block (n := 28) Strict.row28)
    (from_block (n := 29) Strict.row29)
    (from_block (n := 30) Strict.row30)
    (from_block (n := 31) Strict.row31)
    (from_block (n := 32) Strict.row32)
    (from_block (n := 34) Strict.row34)
    (from_block (n := 35) Strict.row35)
    (from_block (n := 36) Strict.row36)
    (from_block (n := 37) Strict.row37)
    (from_block (n := 38) Strict.row38)
    (from_block (n := 39) Strict.row39)
    (from_block (n := 40) Strict.row40)
    (from_block (n := 41) Strict.row41)
    (from_block (n := 42) Strict.row42)
    (from_block (n := 43) Strict.row43)
    (from_block (n := 45) Strict.row45)
    (from_block (n := 46) Strict.row46)
    (from_block (n := 47) Strict.row47)
    (from_block (n := 48) Strict.row48)
    (from_block (n := 49) Strict.row49)
    (from_block (n := 50) Strict.row50)
    (from_block (n := 51) Strict.row51)
    (from_block (n := 52) Strict.row52)
    (from_block (n := 53) Strict.row53)
    (from_block (n := 54) Strict.row54)
    (from_block (n := 58) Strict.row58)
    (from_block (n := 60) Strict.row60)
    (from_block (n := 61) Strict.row61)
    (from_block (n := 63) Strict.row63)
    (from_block (n := 64) Strict.row64)
    (from_block (n := 69) Strict.row69)
    (from_block (n := 70) Strict.row70)
    (from_block (n := 72) Strict.row72)
    (from_block (n := 73) Strict.row73)
    (from_block (n := 74) Strict.row74)
    (from_block (n := 75) Strict.row75)
    (from_block (n := 76) Strict.row76)
    (from_block (n := 78) Strict.row78)
    (from_block (n := 80) Strict.row80)
    (from_block (n := 81) Strict.row81)
    (from_block (n := 82) Strict.row82)
    (from_block (n := 83) Strict.row83)
    (from_block (n := 84) Strict.row84)
    (from_block (n := 85) Strict.row85)
    (from_block (n := 86) Strict.row86)
    (from_block (n := 90) Strict.row90)
    (from_block (n := 91) Strict.row91)
    (from_block (n := 92) Strict.row92)
    (from_block (n := 93) Strict.row93)
    (from_block (n := 94) Strict.row94)
    (from_block (n := 96) Strict.row96)
    (from_block (n := 98) Strict.row98)
    (from_block (n := 101) Strict.row101)
    (from_block (n := 102) Strict.row102)
    (from_block (n := 104) Strict.row104)
    (from_block (n := 105) Strict.row105)
    (from_block (n := 106) Strict.row106)
    (from_block (n := 108) Strict.row108)
    (from_block (n := 113) Strict.row113)
    (from_block (n := 116) Strict.row116)
    (from_block (n := 120) Strict.row120)
    (from_block (n := 123) Strict.row123)
    (from_block (n := 125) Strict.row125)
    (from_block (n := 126) Strict.row126)
    (from_block (n := 128) Strict.row128)
    (from_block (n := 129) Strict.row129)
    (from_block (n := 131) Strict.row131)
    (from_block (n := 138) Strict.row138)
    (from_block (n := 140) Strict.row140)
    (from_block (n := 141) Strict.row141)
    (from_block (n := 145) Strict.row145)
    (from_block (n := 146) Strict.row146)
    (from_block (n := 148) Strict.row148)
    (from_block (n := 149) Strict.row149)
    (from_block (n := 152) Strict.row152)
    (from_block (n := 153) Strict.row153)
    (from_block (n := 156) Strict.row156)
    (from_block (n := 160) Strict.row160)
    (from_block (n := 161) Strict.row161)
    (from_block (n := 163) Strict.row163)
    (from_block (n := 169) Strict.row169)
    (from_block (n := 170) Strict.row170)
    (from_block (n := 172) Strict.row172)
    (from_block (n := 173) Strict.row173)
    (from_block (n := 179) Strict.row179)
    (from_block (n := 185) Strict.row185)
    (from_block (n := 193) Strict.row193)
    (from_block (n := 196) Strict.row196)
    (from_block (n := 202) Strict.row202)
    (from_block (n := 203) Strict.row203)
    (from_block (n := 208) Strict.row208)
    (from_block (n := 212) Strict.row212)
    (from_block (n := 216) Strict.row216)
    (from_block (n := 219) Strict.row219)
    (from_block (n := 225) Strict.row225)
    (from_block (n := 226) Strict.row226)
    (from_block (n := 235) Strict.row235)
    (from_block (n := 240) Strict.row240)
    (from_block (n := 247) Strict.row247)
    (from_block (n := 249) Strict.row249)
    (from_block (n := 250) Strict.row250)
    (from_block (n := 256) Strict.row256)
    (from_block (n := 259) Strict.row259)
    (from_block (n := 273) Strict.row273)
    (from_block (n := 279) Strict.row279)
    (from_block (n := 282) Strict.row282)
    (from_block (n := 290) Strict.row290)
    (from_block (n := 303) Strict.row303)
    (from_block (n := 306) Strict.row306)
    (from_block (n := 312) Strict.row312)
    (from_block (n := 359) Strict.row359)
    (from_block (n := 370) Strict.row370)
    (from_block (n := 423) Strict.row423)
    (from_block (n := 447) Strict.row447)
    (from_block (n := 480) Strict.row480)

theorem arithmetic_checked : Sufficient :=
  Rotation.assemble trivialSimpleRoot Strict.mixedRoot Strict.zeroRegular batch
end Knot846
