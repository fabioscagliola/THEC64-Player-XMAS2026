1000 REM INITIALIZE THE SID
1010 SID = 54272
1020 FOR I = 0 TO 24
1030   POKE SID + I, 0
1040 NEXT
1050 POKE SID + 24, 15
1060 A = 3
1070 D = 7
1080 S = 10
1090 R = 9
1100 FOR I = 0 TO 2
1110   POKE SID + 5 + 7 * I, A * 16 + D
1120   POKE SID + 6 + 7 * I, S * 16 + R
1130 NEXT

1140 W = 16 : REM TRIANGLE WAVEFORM
1150 DIM P%(2) : REM PITCH/HOLD/REST FOR EACH VOICE

1160 REM READ THE BASE FREQUENCIES
1170 DIM FT(11) : REM FREQUENCY TABLE
1180 FOR I = 0 TO 11
1190   READ FT(I)
1200 NEXT

1210 REM SET THE TEMPO (JIFFIES PER BEAT)
1220 TP = 16

1230 REM PRECOMPUTE THE FREQUENCIES
1240 DIM NT(7), FH(60), FL(60) : REM NOTE TABLE AND FREQUENCY HIGH/LOW BYTES
1250 FOR I = 1 TO 7
1260   READ NT(I)
1270 NEXT
1280 PRINT CHR$(147)
1290 PRINT "PRECOMPUTING THE FREQUENCIES.."
1300 FOR O = 2 TO 6
1310   PRINT "OCTAVE";O
1320   FOR I = 0 TO 11
1330     P = 12 * (O - 2) + I + 1
1340     F = INT(FT(I) * 2 ^ (O - 4))
1350     FH(P) = INT(F / 256)
1360     FL(P) = F - 256 * FH(P)
1370   NEXT
1380 NEXT

1390 REM SET THE VOICE ADDRESSES
1400 VA = SID
1410 VB = SID + 7
1420 VC = SID + 14

1430 REM LOAD THE KEYBOARD
1440 KA = 49152 : REM KEYBOARD ADDRESS
1450 PRINT "LOADING THE KEYBOARD.."
1460 FOR I = 0 TO 324
1470   READ B
1480   POKE KA + I, B
1490 NEXT

1500 PRINT CHR$(147)
1510 PRINT "XMAS 2026"
1520 PRINT
1530 PRINT "LAURA AND FABIO WISH YOU"
1540 PRINT "HAPPY WINTER HOLIDAYS"
1550 PRINT
1560 PRINT "LET IT SNOW! LET IT SNOW! LET IT SNOW!"
1570 PRINT "BY JULE STYNE AND SAMMY CAHN"

1580 REM DRAW THE KEYBOARD
1590 SYS KA

2000 REM **** MAIN LOOP ****
2010 DIM N$(2) : REM NOTE STRINGS READ FROM THE SCORE
2020 T = -1 : REM PLAYBACK TIME (JIFFIES)

2030 REM READ THE SCORE
2040 READ D, N$(0), N$(1), N$(2)

2050 REM DECODE THE NOTES
2060 FOR I = 0 TO 2
2070   N$ = N$(I)
2080   C = ASC(N$)
2090   IF C = 32 THEN P%(I) = -1 : GOTO 2140 : REM HOLD
2100   IF C = 45 THEN P%(I) = 0 : GOTO 2140 : REM REST
2110   P = NT(C - 64) + 12 * (VAL(RIGHT$(N$, 1)) - 2) + 1
2120   IF MID$(N$, 2, 1) = "#" THEN P = P + 1
2130   P%(I) = P
2140 NEXT

2150 REM KEEP THE TEMPO
2160 IF T < 0 THEN T = TI
2170 T = T + TP
2180 IF TI < T THEN 2180
2190 IF D = 0 THEN 3010

2200 REM PLAY THE FIRST VOICE
2210 IF P%(0) < 0 THEN 2280
2220 POKE VA + 4, W
2230 IF P%(0) = 0 THEN 2280
2240 POKE VA, FL(P%(0))
2250 POKE VA + 1, FH(P%(0))
2260 POKE VA + 4, W + 1

2270 REM PLAY THE SECOND VOICE
2280 IF P%(1) < 0 THEN 2350
2290 POKE VB + 4, W
2300 IF P%(1) = 0 THEN 2350
2310 POKE VB, FL(P%(1))
2320 POKE VB + 1, FH(P%(1))
2330 POKE VB + 4, W + 1

2340 REM PLAY THE THIRD VOICE
2350 IF P%(2) < 0 THEN 2410
2360 POKE VC + 4, W
2370 IF P%(2) = 0 THEN 2410
2380 POKE VC, FL(P%(2))
2390 POKE VC + 1, FH(P%(2))
2400 POKE VC + 4, W + 1

2410 REM UPDATE THE KEYBOARD
2420 SYS KA + 3
2430 GOTO 2040 : REM **** END OF MAIN LOOP ****

3000 REM STOP THE MUSIC
3010 FOR I = 0 TO 2
3020   POKE SID + 4 + 7 * I, W
3030 NEXT
3040 SYS KA + 6 : REM RESET THE KEYBOARD
3050 END

8000 REM **** DATA ****

8100 REM BASE FREQUENCIES (OCTAVE 4)
8110 DATA 4291, 4547, 4817, 5103, 5407, 5728, 6069, 6430, 6812, 7217, 7647, 8101
8120 REM SEMITONE OFFSETS A TO G
8130 DATA 9, 11, 0, 2, 4, 5, 7

8200 REM ASSEMBLED KEYBOARD.ASM, COURTESY OF ASTRA
8210 DATA 76,132,192,76,9,192,76,118,192,165,47,141,24,192
8220 DATA 165,48,141,25,192,162,2,160,12,185,255,255,24,105
8230 DATA 1,157,252,192,136,136,202,16,242,162,2,189,252,192
8240 DATA 240,3,157,255,192,202,16,245,162,2,142,248,192,189
8250 DATA 2,193,205,255,192,240,13,205,0,193,240,8,205,1
8260 DATA 193,240,3,32,147,192,174,248,192,202,16,226,162,2
8270 DATA 142,248,192,189,255,192,221,2,193,240,16,157,2,193
8280 DATA 56,233,11,201,32,176,6,170,169,2,32,170,192,174
8290 DATA 248,192,202,16,223,96,169,1,141,252,192,141,253,192
8300 DATA 141,254,192,76,37,192,162,31,142,248,192,32,155,192
8310 DATA 174,248,192,202,16,244,96,56,233,11,201,32,176,40
8320 DATA 170,188,5,193,152,41,1,208,5,169,0,76,170,192
8330 DATA 169,1,141,249,192,188,5,193,152,41,1,240,14,169
8340 DATA 229,32,208,192,169,231,188,37,193,32,208,192,96,169
8350 DATA 225,32,217,192,169,97,188,37,193,76,217,192,192,120
8360 DATA 176,5,72,32,217,192,104,141,250,192,169,3,141,251
8370 DATA 192,173,250,192,153,8,6,173,249,192,153,8,218,152
8380 DATA 24,105,40,168,206,251,192,208,234,96,0,0,0,0
8390 DATA 0,0,0,1,1,1,1,1,1,1,2,123,5,6
8400 DATA 127,8,129,11,12,133,14,135,16,137,19,20,141,22
8410 DATA 143,25,26,147,28,149,30,151,33,34,155,36,157,122
8420 DATA 3,4,126,7,128,9,10,132,13,134,15,136,17,18
8430 DATA 140,21,142,23,24,146,27,148,29,150,31,32,154,35
8440 DATA 156,37,38

9000 REM SCORE

9031 DATA 4, "   ", "   ", "C 4"
9032 DATA 4, "   ", "   ", "C 4"
9033 DATA 4, "   ", "A 3", "C 5"
9034 DATA 4, "   ", "   ", "C 5"
9035 DATA 4, "   ", "G 3", "A#4"
9036 DATA 4, "   ", "   ", "   "
9037 DATA 4, "   ", "F 3", "A 4"
9038 DATA 4, "   ", "   ", "   "

9041 DATA 4, "   ", "E 3", "G 4"
9042 DATA 4, "   ", "   ", "   "
9043 DATA 4, "   ", "F 3", "F 4"
9044 DATA 4, "   ", "   ", "   "
9045 DATA 4, "   ", "A 3", "C 3"
9046 DATA 4, "   ", "   ", "   "
9047 DATA 4, "   ", "C 3", "   "
9048 DATA 4, "   ", "   ", "   "

9051 DATA 4, "   ", "A 3", "C 4"
9052 DATA 4, "   ", "   ", "C 4"
9053 DATA 4, "   ", "A 3", "G 4"
9054 DATA 4, "   ", "   ", "   "
9055 DATA 4, "   ", "   ", "   "
9056 DATA 4, "   ", "   ", "F 4"
9057 DATA 4, "   ", "G#3", "G 4"
9058 DATA 4, "   ", "   ", "   "

9061 DATA 4, "   ", "   ", "   "
9062 DATA 4, "   ", "   ", "F 4"
9063 DATA 4, "   ", "G 3", "E 4"
9064 DATA 4, "   ", "   ", "   "
9065 DATA 4, "   ", "A#3", "C 4"
9066 DATA 4, "   ", "   ", "   "
9067 DATA 4, "   ", "C 3", "   "
9068 DATA 4, "   ", "   ", "   "

9071 DATA 4, "   ", "-  ", "D 4"
9072 DATA 4, "   ", "   ", "   "
9073 DATA 4, "   ", "A#3", "D 5"
9074 DATA 4, "   ", "   ", "D 5"
9075 DATA 4, "   ", "A 3", "C 5"
9076 DATA 4, "   ", "   ", "   "
9077 DATA 4, "   ", "G 3", "A#4"
9078 DATA 4, "   ", "   ", "   "

9081 DATA 4, "   ", "F#3", "A 4"
9082 DATA 4, "   ", "   ", "   "
9083 DATA 4, "   ", "G 3", "G 4"
9084 DATA 4, "   ", "   ", "   "
9085 DATA 4, "   ", "A#3", "   "
9086 DATA 4, "   ", "   ", "   "
9087 DATA 4, "   ", "D 4", "   "
9088 DATA 4, "   ", "   ", "   "

9091 DATA 4, "   ", "G 4", "E 5"
9092 DATA 4, "   ", "F 4", "D 5"
9093 DATA 4, "   ", "E 4", "C 5"
9094 DATA 4, "   ", "   ", "   "
9095 DATA 4, "   ", "E 4", "C 5"
9096 DATA 4, "   ", "D 4", "A#4"
9097 DATA 4, "   ", "C 4", "A 4"
9098 DATA 4, "   ", "   ", "   "

9101 DATA 4, "   ", "C 4", "A 4"
9102 DATA 4, "   ", "A#3", "G 4"
9103 DATA 4, "   ", "A 3", "F 4"
9104 DATA 4, "   ", "   ", "   "
9105 DATA 4, "   ", "C 3", "   "
9106 DATA 4, "   ", "   ", "   "
9107 DATA 4, "   ", "F 3", "   "
9108 DATA 4, "   ", "   ", "   "

9111 DATA 4, "   ", "-  ", "E 4"
9112 DATA 4, "   ", "   ", "F 4"
9113 DATA 4, "   ", "E 3", "G 4"
9114 DATA 4, "   ", "   ", "A 4"
9115 DATA 4, "   ", "G 3", "G 4"
9116 DATA 4, "   ", "   ", "   "
9117 DATA 4, "   ", "C 3", "E 4"
9118 DATA 4, "   ", "   ", "   "

9121 DATA 4, "   ", "G 3", "C 5"
9122 DATA 4, "   ", "   ", "   "
9123 DATA 4, "   ", "E 3", "G 4"
9124 DATA 4, "   ", "   ", "   "
9125 DATA 4, "   ", "G 3", "   "
9126 DATA 4, "   ", "   ", "   "
9127 DATA 4, "   ", "C#3", "   "
9128 DATA 4, "   ", "   ", "   "

9131 DATA 4, "   ", "G 3", "E 4"
9132 DATA 4, "   ", "   ", "G 4"
9133 DATA 4, "   ", "D 3", "F 4"
9134 DATA 4, "   ", "   ", "   "
9135 DATA 4, "   ", "G 3", "F 4"
9136 DATA 4, "   ", "   ", "E 4"
9137 DATA 4, "   ", "B 2", "D 4"
9138 DATA 4, "   ", "   ", "   "

9141 DATA 4, "   ", "G 3", "C 4"
9142 DATA 4, "   ", "   ", "D 4"
9143 DATA 4, "   ", "C 3", "E 4"
9144 DATA 4, "   ", "   ", "   "
9145 DATA 4, "   ", "G 3", "   "
9146 DATA 4, "   ", "   ", "   "
9147 DATA 4, "   ", "C 3", "   "
9148 DATA 4, "   ", "   ", "   "

9151 DATA 4, "   ", "-  ", "E 4"
9152 DATA 4, "   ", "   ", "F 4"
9153 DATA 4, "   ", "E 3", "G 4"
9154 DATA 4, "   ", "   ", "   "
9155 DATA 4, "   ", "G 3", "A 4"
9156 DATA 4, "   ", "   ", "G 4"
9157 DATA 4, "   ", "C 3", "E 4"
9158 DATA 4, "   ", "   ", "   "

9161 DATA 4, "   ", "G 3", "C 5"
9162 DATA 4, "   ", "   ", "   "
9163 DATA 4, "   ", "C 4", "G 4"
9164 DATA 4, "   ", "   ", "   "
9165 DATA 4, "   ", "B 3", "   "
9166 DATA 4, "   ", "   ", "   "
9167 DATA 4, "   ", "A 3", "   "
9168 DATA 4, "   ", "   ", "   "

9171 DATA 4, "   ", "G 3", "   "
9172 DATA 4, "   ", "   ", "   "
9173 DATA 4, "   ", "A 3", "C 5"
9174 DATA 4, "   ", "   ", "B 4"
9175 DATA 4, "   ", "   ", "A 4"
9176 DATA 4, "   ", "   ", "   "
9177 DATA 4, "   ", "G 3", "B 4"
9178 DATA 4, "   ", "   ", "   "

9181 DATA 4, "   ", "   ", "A 4"
9182 DATA 4, "   ", "   ", "B 4"
9183 DATA 4, "   ", "C 4", "C 5"
9184 DATA 4, "   ", "   ", "   "
9185 DATA 4, "   ", "G 3", "   "
9186 DATA 4, "   ", "   ", "   "
9187 DATA 4, "   ", "C 3", "   "
9188 DATA 4, "   ", "   ", "   "

9191 DATA 4, "   ", "   ", "C 4"
9192 DATA 4, "   ", "   ", "C 4"
9193 DATA 4, "   ", "A 3", "C 5"
9194 DATA 4, "   ", "   ", "C 5"
9195 DATA 4, "   ", "G 3", "A#4"
9196 DATA 4, "   ", "   ", "   "
9197 DATA 4, "   ", "F 3", "A 4"
9198 DATA 4, "   ", "   ", "   "

9201 DATA 4, "   ", "E 3", "G 4"
9202 DATA 4, "   ", "   ", "   "
9203 DATA 4, "   ", "F 3", "F 4"
9204 DATA 4, "   ", "   ", "   "
9205 DATA 4, "   ", "A 3", "C 3"
9206 DATA 4, "   ", "   ", "   "
9207 DATA 4, "   ", "C 3", "   "
9208 DATA 4, "   ", "   ", "   "

9211 DATA 4, "   ", "A 3", "C 4"
9212 DATA 4, "   ", "   ", "C 4"
9213 DATA 4, "   ", "A 3", "G 4"
9214 DATA 4, "   ", "   ", "   "
9215 DATA 4, "   ", "   ", "   "
9216 DATA 4, "   ", "   ", "F 4"
9217 DATA 4, "   ", "G#3", "G 4"
9218 DATA 4, "   ", "   ", "   "

9221 DATA 4, "   ", "   ", "   "
9222 DATA 4, "   ", "   ", "F 4"
9223 DATA 4, "   ", "G 3", "E 4"
9224 DATA 4, "   ", "   ", "   "
9225 DATA 4, "   ", "A#3", "C 4"
9226 DATA 4, "   ", "   ", "   "
9227 DATA 4, "   ", "C 3", "   "
9228 DATA 4, "   ", "   ", "   "

9231 DATA 4, "   ", "-  ", "D 4"
9232 DATA 4, "   ", "   ", "   "
9233 DATA 4, "   ", "A#3", "D 5"
9234 DATA 4, "   ", "   ", "D 5"
9235 DATA 4, "   ", "A 3", "C 5"
9236 DATA 4, "   ", "   ", "   "
9237 DATA 4, "   ", "G 3", "A#4"
9238 DATA 4, "   ", "   ", "   "

9241 DATA 4, "   ", "F#3", "A 4"
9242 DATA 4, "   ", "   ", "   "
9243 DATA 4, "   ", "G 3", "G 4"
9244 DATA 4, "   ", "   ", "   "
9245 DATA 4, "   ", "A#3", "   "
9246 DATA 4, "   ", "   ", "   "
9247 DATA 4, "   ", "D 4", "   "
9248 DATA 4, "   ", "   ", "   "

9251 DATA 4, "   ", "G 4", "E 5"
9252 DATA 4, "   ", "F 4", "D 5"
9253 DATA 4, "   ", "E 4", "C 5"
9254 DATA 4, "   ", "   ", "   "
9255 DATA 4, "   ", "E 4", "C 5"
9256 DATA 4, "   ", "D 4", "A#4"
9257 DATA 4, "   ", "C 4", "A 4"
9258 DATA 4, "   ", "   ", "   "

9261 DATA 4, "   ", "C 4", "A 4"
9262 DATA 4, "   ", "A#3", "G 4"
9263 DATA 4, "   ", "A 3", "F 4"
9264 DATA 4, "   ", "   ", "   "
9265 DATA 4, "   ", "C 3", "   "
9266 DATA 4, "   ", "   ", "   "
9267 DATA 4, "   ", "F 3", "   "
9268 DATA 4, "   ", "   ", "   "

9999 DATA 0, "   ", "   ", "   "

