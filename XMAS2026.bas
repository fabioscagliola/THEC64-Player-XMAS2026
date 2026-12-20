1000 REM INITIALIZE THE SID
1010 S = 54272
1020 FOR I = 0 TO 24
1030   POKE S + I, 0
1040 NEXT
1050 POKE S + 24, 15
1060 A = 3: D = 7: SUS = 10: R = 9
1070 FOR I = 0 TO 2
1080   POKE S + 5 + 7 * I, A * 16 + D
1090   POKE S + 6 + 7 * I, SUS * 16 + R
1100 NEXT
1110 W = 16

1120 REM READ THE BASE FREQUENCIES
1130 DIM FT(11)
1140 FOR I = 0 TO 11
1150   READ FT(I)
1160 NEXT

1170 REM SET THE TEMPO
1180 TP = 16

1190 REM PRECOMPUTE THE FREQUENCIES
1200 DIM NT(7), FH(60), FL(60)
1210 FOR I = 1 TO 7 : READ NT(I) : NEXT
1220 PRINT CHR$(147)
1230 PRINT "PRECOMPUTING FREQUENCIES.."
1240 FOR O = 2 TO 6
1250   PRINT "OCTAVE";O
1260   FOR I = 0 TO 11
1270     P = 12 * (O - 2) + I + 1
1280     F = INT(FT(I) * 2 ^ (O - 4))
1290     FH(P) = INT(F / 256)
1300     FL(P) = F - 256 * FH(P)
1310   NEXT
1320 NEXT

1330 REM SET THE VOICE ADDRESSES
1340 VA = S : VB = S + 7 : VC = S + 14

1400 PRINT CHR$(147)
1410 PRINT "XMAS 2026"
1420 PRINT
1430 PRINT "LAURA AND FABIO WISH YOU"
1440 PRINT "HAPPY WINTER HOLIDAYS"
1450 PRINT
1460 PRINT "LET IT SNOW! LET IT SNOW! LET IT SNOW!"
1470 PRINT "BY JULE STYNE AND SAMMY CAHN"

2000 REM **** MAIN LOOP ****

2010 DIM N$(2), P(2)
2020 T = -1

2030 REM READ THE SCORE
2040 READ D, N$(0), N$(1), N$(2)

2060 REM DECODE THE NOTES
2070 FOR I = 0 TO 2
2080   N$ = N$(I)
2090   C = ASC(N$)
2100   IF C = 32 THEN P(I) = -1 : GOTO 2150 : REM HOLD
2110   IF C = 45 THEN P(I) = 0 : GOTO 2150 : REM REST
2120   P = NT(C - 64) + 12 * (VAL(RIGHT$(N$, 1)) - 2) + 1
2130   IF MID$(N$, 2, 1) = "#" THEN P = P + 1
2140   P(I) = P
2150 NEXT

2160 REM HOLD THE NOTE
2170 IF T < 0 THEN T = TI
2180 T = T + TP
2190 IF TI < T THEN 2190
2200 IF D = 0 THEN 3010

2210 REM PLAY THE FIRST VOICE
2220 IF P(0) < 0 THEN 2280
2230 POKE VA + 4, W
2240 IF P(0) = 0 THEN 2280
2250 POKE VA, FL(P(0)) : POKE VA + 1, FH(P(0))
2260 POKE VA + 4, W + 1

2270 REM PLAY THE SECOND VOICE
2280 IF P(1) < 0 THEN 2340
2290 POKE VB + 4, W
2300 IF P(1) = 0 THEN 2340
2310 POKE VB, FL(P(1)) : POKE VB + 1, FH(P(1))
2320 POKE VB + 4, W + 1

2330 REM PLAY THE THIRD VOICE
2340 IF P(2) < 0 THEN 2390
2350 POKE VC + 4, W
2360 IF P(2) = 0 THEN 2390
2370 POKE VC, FL(P(2)) : POKE VC + 1, FH(P(2))
2380 POKE VC + 4, W + 1

2390 GOTO 2040

3000 REM STOP THE MUSIC
3010 FOR I = 0 TO 2
3020   POKE S + 4 + 7 * I, W
3030 NEXT
3040 END

8000 REM **** DATA ****

8100 REM BASE FREQUENCIES (OCTAVE 4)
8110 DATA 4291, 4547, 4817, 5103, 5407, 5728, 6069, 6430, 6812, 7217, 7647, 8101
8120 REM SEMITONE OFFSETS A TO G
8130 DATA 9, 11, 0, 2, 4, 5, 7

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

