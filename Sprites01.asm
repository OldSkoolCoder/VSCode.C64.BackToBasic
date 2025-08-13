#importonce
#import "VICII-Constants.asm"

BasicUpstart2(Start)

*=$0900 "Sprite Memory"
SpriteAddress:
    .fill 64, 255

* =$8000 "Main Program Code"
Start:
    // To place Sprite 0 on the screen at coords 128,128
    lda #128
    sta VIC.SP0Y
    lda #160
    sta VIC.SP0X

    lda #VIC.SPENA_SP0_On
    sta VIC.SPENA

    // Out First Sprite will be located at memeory address $2000
    // To workout the Pointer for this memeory location = $2000 (#8192) / $40 (#64)

    lda #(SpriteAddress / 64)
    sta VIC.SP0_Pointer

    lda #GREEN
    sta VIC.SP0COL
    rts