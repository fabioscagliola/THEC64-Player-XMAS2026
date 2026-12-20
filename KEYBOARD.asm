; Keyboard visualizer for XMAS2026.
; ACME syntax, plain binary at $C000.
; acme -f plain -o KEYBOARD.bin KEYBOARD.asm
; Only the display and private RAM are changed. BASIC owns the SID and clock.
* = $c000
    jmp draw
    jmp update
    jmp clear

; DIM P%(2) first. ARYTAB points at the first array header, which
; moves as BASIC creates scalars. Skip its seven bytes and the high
; byte of each signed integer. Low bytes are at offsets 8, 10 and 12.
; Adding one maps hold to 0, release to 1, and A2 through E5 to 11..42.
update:
    lda $2f
    sta fetch+1
    lda $30
    sta fetch+2
    ldx #2
    ldy #12
fetch:
    lda $ffff,y
    clc
    adc #1
    sta incoming,x
    dey
    dey
    dex
    bpl fetch
apply:
    ldx #2
merge:
    lda incoming,x
    beq hold
    sta active,x
hold:
    dex
    bpl merge

; Restore a previous key only if no voice still owns it.
    ldx #2
restore:
    stx voice
    lda previous,x
    cmp active
    beq keep
    cmp active+1
    beq keep
    cmp active+2
    beq keep
    jsr idle
keep:
    ldx voice
    dex
    bpl restore

; Show the resulting chord. Out-of-range pitches have no visible key.
    ldx #2
highlight:
    stx voice
    lda active,x
    cmp previous,x
    beq same
    sta previous,x
    sec
    sbc #11
    cmp #32
    bcs same
    tax
    lda #2
    jsr paint
same:
    ldx voice
    dex
    bpl highlight
    rts

clear:
    lda #1
    sta incoming
    sta incoming+1
    sta incoming+2
    jmp apply

draw:
    ldx #31
drawkey:
    stx voice
    jsr natural
    ldx voice
    dex
    bpl drawkey
    rts

idle:
    sec
    sbc #11
    cmp #32
    bcs skip
    tax
natural:
    ldy left,x
    tya
    and #1
    bne white
    lda #0
    jmp paint
white:
    lda #1

; White keys start in odd columns. A black key occupies the top
; three cells on either side of the gap between two white keys.
paint:
    sta colour
    ldy left,x
    tya
    and #1
    beq black
    lda #229
    jsr half
    lda #231
    ldy right,x
    jsr half
skip:
    rts
black:
    lda #225
    jsr short
    lda #97
    ldy right,x
    jmp short

; Screen row 13. An offset of 120 skips the top three rows.
half:
    cpy #120
    bcs short
    pha
    jsr short
    pla
short:
    sta glyph
    lda #3
    sta count
cell:
    lda glyph
    sta $0608,y
    lda colour
    sta $da08,y
    tya
    clc
    adc #40
    tay
    dec count
    bne cell
    rts

voice:
    !byte 0
colour:
    !byte 0
glyph:
    !byte 0
count:
    !byte 0
incoming:
    !byte 0,0,0
active:
    !byte 1,1,1
previous:
    !byte 1,1,1

; Offsets for the two halves of each key in ascending pitch order.
left:
    !byte 1,2,123,5,6,127,8,129
    !byte 11,12,133,14,135,16,137,19
    !byte 20,141,22,143,25,26,147,28
    !byte 149,30,151,33,34,155,36,157
right:
    !byte 122,3,4,126,7,128,9,10
    !byte 132,13,134,15,136,17,18,140
    !byte 21,142,23,24,146,27,148,29
    !byte 150,31,32,154,35,156,37,38
