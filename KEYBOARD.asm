; Keyboard visualizer for XMAS2026.
; ACME syntax, plain binary at $C000.
; acme -f plain -o KEYBOARD.bin KEYBOARD.asm
; Uses sprites 0-7, screen RAM and $3e00-$3fff. BASIC owns SID and clock.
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
    lda #10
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
    lda #0
    sta $d015
    sta $d01b
    sta $d01d
    ldx #0
erase:
    sta $3e00,x
    sta $3f00,x
    inx
    bne erase

; All eight sprites are in front of the white keys. The first
; byte and (for pairs) the third byte of a raster row are keys.
; 00 is transparent, 10 is individual black and 01 is shared red.
    ldx #7
sprites:
    lda #0
    sta $d027,x
    txa
    clc
    adc #248
    sta $07f8,x
    txa
    asl
    tay
    lda xpos,x
    sta $d000,y
    lda #154
    sta $d001,y
    dex
    bpl sprites
    lda #192
    sta $d010
    lda #255
    sta $d01c
    sta $d017
    lda #10
    sta $d025
    ldx #31
drawkey:
    stx voice
    jsr natural
    ldx voice
    dex
    bpl drawkey
    lda #255
    sta $d015
    rts

idle:
    sec
    sbc #11
    cmp #32
    bcs skip
    tax
natural:
    lda #1
paint:
    sta colour
    ldy location,x
    tya
    and #1
    beq black

; White keys are six rows tall. Each starts at an odd column.
    lda #6
    sta count
cell:
    lda #229
    sta $0608,y
    lda #231
    sta $0609,y
    lda colour
    sta $da08,y
    sta $da09,y
    tya
    clc
    adc #40
    tay
    dec count
    bne cell
skip:
    rts

; Even offsets select one of the two outer bytes of a sprite.
; C4 and higher use the second page. Double 14 painted rows to 28 pixels.
; The last seven rows stay transparent.
black:
    cpx #15
    lda #62
    adc #0
    sta stripe+2
    lda colour
    cmp #10
    beq red
    lda #170
    jmp fill
red:
    lda #85
fill:
    sta glyph
    ldx #14
row:
    lda glyph
stripe:
    sta $3e00,y
    tya
    clc
    adc #3
    tay
    dex
    bne row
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


; X positions 44,76,124,156,188,236,268,300. D010 supplies the MSBs.
xpos:
    !byte 44,76,124,156,188,236,12,44
location:
    !byte 1,0,3,5,64,7,66,9
    !byte 11,128,13,130,15,192,17,19
    !byte 0,21,2,23,25,64,27,66
    !byte 29,128,31,33,192,35,194,37
