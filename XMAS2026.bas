1000 REM RESERVE SPRITE MEMORY AT 15872
1010 POKE 55, 0
1020 POKE 56, 62
1030 CLR

1040 REM INITIALIZE THE SID
1050 SID = 54272
1060 FOR I = 0 TO 24
1070   POKE SID + I, 0
1080 NEXT
1090 POKE SID + 24, 15
1100 A = 3
1110 D = 7
1120 S = 10
1130 R = 9
1140 FOR I = 0 TO 2
1150   POKE SID + 5 + 7 * I, A * 16 + D
1160   POKE SID + 6 + 7 * I, S * 16 + R
1170 NEXT

1180 W = 16 : REM TRIANGLE WAVEFORM
1190 DIM P%(2) : REM PITCH/HOLD/REST FOR EACH VOICE

1200 REM READ THE BASE FREQUENCIES
1210 DIM FT(11) : REM FREQUENCY TABLE
1220 FOR I = 0 TO 11
1230   READ FT(I)
1240 NEXT

1250 REM SET THE TEMPO (JIFFIES PER BEAT)
1260 TP = 16

1270 REM PRECOMPUTE THE FREQUENCIES
1280 DIM NT(7), FH(60), FL(60) : REM NOTE TABLE AND FREQUENCY HIGH/LOW BYTES
1290 FOR I = 1 TO 7
1300   READ NT(I)
1310 NEXT
1320 PRINT CHR$(147)
1330 PRINT "PRECOMPUTING THE FREQUENCIES.."
1340 FOR O = 2 TO 6
1350   PRINT "OCTAVE";O
1360   FOR I = 0 TO 11
1370     P = 12 * (O - 2) + I + 1
1380     F = INT(FT(I) * 2 ^ (O - 4))
1390     FH(P) = INT(F / 256)
1400     FL(P) = F - 256 * FH(P)
1410   NEXT
1420 NEXT

1430 REM SET THE VOICE ADDRESSES
1440 VA = SID
1450 VB = SID + 7
1460 VC = SID + 14

1470 REM LOAD THE KEYBOARD
1480 KA = 49152 : REM KEYBOARD ADDRESS
1490 PRINT "LOADING THE KEYBOARD.."
1500 FOR I = 0 TO 374
1510   READ B
1520   POKE KA + I, B
1530 NEXT

1540 PRINT CHR$(147)
1550 PRINT "XMAS 2026"
1560 PRINT
1570 PRINT "LAURA AND FABIO WISH YOU"
1580 PRINT "HAPPY WINTER HOLIDAYS"
1590 PRINT
1600 PRINT "LET IT SNOW! LET IT SNOW! LET IT SNOW!"
1610 PRINT "BY JULE STYNE AND SAMMY CAHN"

1620 REM DRAW THE KEYBOARD
1630 SYS KA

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
3050 REM RESTORE THE BASIC MEMORY LIMIT
3060 POKE 56, 160
3070 CLR
3080 END

8000 REM **** DATA ****

8100 REM BASE FREQUENCIES (OCTAVE 4)
8110 DATA 4291, 4547, 4817, 5103, 5407, 5728, 6069, 6430, 6812, 7217, 7647, 8101
8120 REM SEMITONE OFFSETS A TO G
8130 DATA 9, 11, 0, 2, 4, 5, 7

8200 REM ASSEMBLED KEYBOARD.ASM, COURTESY OF ASTRA
8210 DATA 76,132,192,76,9,192,76,118,192,165,47,141,24,192
8220 DATA 165,48,141,25,192,162,2,160,12,185,255,255,24,105
8230 DATA 1,157,70,193,136,136,202,16,242,162,2,189,70,193
8240 DATA 240,3,157,73,193,202,16,245,162,2,142,66,193,189
8250 DATA 76,193,205,73,193,240,13,205,74,193,240,8,205,75
8260 DATA 193,240,3,32,223,192,174,66,193,202,16,226,162,2
8270 DATA 142,66,193,189,73,193,221,76,193,240,16,157,76,193
8280 DATA 56,233,11,201,32,176,6,170,169,10,32,233,192,174
8290 DATA 66,193,202,16,223,96,169,1,141,70,193,141,71,193
8300 DATA 141,72,193,76,37,192,169,0,141,21,208,141,27,208
8310 DATA 141,29,208,162,0,157,0,62,157,0,63,232,208,247
8320 DATA 162,7,169,0,157,39,208,138,24,105,248,157,248,7
8330 DATA 138,10,168,189,79,193,153,0,208,169,154,153,1,208
8340 DATA 202,16,227,169,192,141,16,208,169,255,141,28,208,141
8350 DATA 23,208,169,10,141,37,208,162,31,142,66,193,32,231
8360 DATA 192,174,66,193,202,16,244,169,255,141,21,208,96,56
8370 DATA 233,11,201,32,176,48,170,169,1,141,67,193,188,87
8380 DATA 193,152,41,1,240,35,169,6,141,69,193,169,229,153
8390 DATA 8,6,169,231,153,9,6,173,67,193,153,8,218,153
8400 DATA 9,218,152,24,105,40,168,206,69,193,208,227,96,224
8410 DATA 15,169,62,105,0,141,56,193,173,67,193,201,10,240
8420 DATA 5,169,170,76,46,193,169,85,141,68,193,162,14,173
8430 DATA 68,193,153,0,62,152,24,105,3,168,202,208,242,96
8440 DATA 0,0,0,0,0,0,0,1,1,1,1,1,1,44
8450 DATA 76,124,156,188,236,12,44,1,0,3,5,64,7,66
8460 DATA 9,11,128,13,130,15,192,17,19,0,21,2,23,25
8470 DATA 64,27,66,29,128,31,33,192,35,194,37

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

