.namespace VIC 
{
    //===============================================================================
    // $D000-$DFFF  IO (4K)

    // These are some of the C64 registers that are mapped into
    // IO memory space
    // Names taken from 'Mapping the Commodore 64' book

    .label SP0_Pointer  = $07F8

    .label SP0X            = $D000
    .label SP0Y            = $D001

    .label MSIGX           = $D010
                        // Bit 0:  Most significant bit of Sprite 0 horizontal position
                        // Bit 1:  Most significant bit of Sprite 1 horizontal position
                        // Bit 2:  Most significant bit of Sprite 2 horizontal position
                        // Bit 3:  Most significant bit of Sprite 3 horizontal position
                        // Bit 4:  Most significant bit of Sprite 4 horizontal position
                        // Bit 5:  Most significant bit of Sprite 5 horizontal position
                        // Bit 6:  Most significant bit of Sprite 6 horizontal position
                        // Bit 7:  Most significant bit of Sprite 7 horizontal position
    .label MSGX_SP0_On = %00000001
    .label MSGX_SP1_On = %00000010
    .label MSGX_SP2_On = %00000100
    .label MSGX_SP3_On = %00001000
    .label MSGX_SP4_On = %00010000
    .label MSGX_SP5_On = %00100000
    .label MSGX_SP6_On = %01000000
    .label MSGX_SP7_On = %10000000

    .label MSGX_SP0_Off = 255 - MSGX_SP0_On
    .label MSGX_SP1_Off = 255 - MSGX_SP1_On
    .label MSGX_SP2_Off = 255 - MSGX_SP2_On
    .label MSGX_SP3_Off = 255 - MSGX_SP3_On
    .label MSGX_SP4_Off = 255 - MSGX_SP4_On
    .label MSGX_SP5_Off = 255 - MSGX_SP5_On
    .label MSGX_SP6_Off = 255 - MSGX_SP6_On
    .label MSGX_SP7_Off = 255 - MSGX_SP7_On

    .label RASTER          = $D012
    .label SPENA           = $D015
    // Sprite Enable Register
                            // Bit 0:  Enable Sprite 0 (1=sprite is on, 0=sprite is off)
                            // Bit 1:  Enable Sprite 1 (1=sprite is on, 0=sprite is off)
                            // Bit 2:  Enable Sprite 2 (1=sprite is on, 0=sprite is off)
                            // Bit 3:  Enable Sprite 3 (1=sprite is on, 0=sprite is off)
                            // Bit 4:  Enable Sprite 4 (1=sprite is on, 0=sprite is off)
                            // Bit 5:  Enable Sprite 5 (1=sprite is on, 0=sprite is off)
                            // Bit 6:  Enable Sprite 6 (1=sprite is on, 0=sprite is off)
                            // Bit 7:  Enable Sprite 7 (1=sprite is on, 0=sprite is off)

    // In order for any sprite to be displayed, the corresponding bit in this register must be set to 1 (the default for this location is 0). Of course, just setting this bit along will not guarantee that a sprite will be shown on the screen.  The Sprite Data Pointer must indicate a data area that holds some values other than 0.  The Sprite Color Register must also contain a value other than that of the background color.  In addition, the Sprite Horizontal and Vertical Position Registers must be set for positions that lie within the visible screen eange in order for a sprite to appear on screen.

    .label SPENA_SP0_On = %00000001
    .label SPENA_SP1_On = %00000010
    .label SPENA_SP2_On = %00000100
    .label SPENA_SP3_On = %00001000
    .label SPENA_SP4_On = %00010000
    .label SPENA_SP5_On = %00100000
    .label SPENA_SP6_On = %01000000
    .label SPENA_SP7_On = %10000000

    .label SPENA_SP0_Off = 255 - SPENA_SP0_On
    .label SPENA_SP1_Off = 255 - SPENA_SP1_On
    .label SPENA_SP2_Off = 255 - SPENA_SP2_On
    .label SPENA_SP3_Off = 255 - SPENA_SP3_On
    .label SPENA_SP4_Off = 255 - SPENA_SP4_On
    .label SPENA_SP5_Off = 255 - SPENA_SP5_On
    .label SPENA_SP6_Off = 255 - SPENA_SP6_On
    .label SPENA_SP7_Off = 255 - SPENA_SP7_On

    .label YXPAND          = $D017
    // Sprite Vertical Expansion Register
                                // Bit 0:  Expand Sprite 0 vertically (1=double height, 0=normal height)
                                // Bit 1:  Expand Sprite 1 vertically (1=double height, 0=normal height)
                                // Bit 2:  Expand Sprite 2 vertically (1=double height, 0=normal height)
                                // Bit 3:  Expand Sprite 3 vertically (1=double height, 0=normal height)
                                // Bit 4:  Expand Sprite 4 vertically (1=double height, 0=normal height)
                                // Bit 5:  Expand Sprite 5 vertically (1=double height, 0=normal height)
                                // Bit 6:  Expand Sprite 6 vertically (1=double height, 0=normal height)
                                // Bit 7:  Expand Sprite 7 vertically (1=double height, 0=normal height)

    // This register can be used to double the height of any sprite.  When the bit in this register that corresponds to a particular sprite is
    // set to 1, each dot of the 24 by 21 sprite dot matrix will become two raster scan lines high instead of one.
    .label YXPAND_SP0_On = %00000001
    .label YXPAND_SP1_On = %00000010
    .label YXPAND_SP2_On = %00000100
    .label YXPAND_SP3_On = %00001000
    .label YXPAND_SP4_On = %00010000
    .label YXPAND_SP5_On = %00100000
    .label YXPAND_SP6_On = %01000000
    .label YXPAND_SP7_On = %10000000

    .label YXPAND_SP0_Off = 255 - YXPAND_SP0_On 
    .label YXPAND_SP1_Off = 255 - YXPAND_SP1_On  
    .label YXPAND_SP2_Off = 255 - YXPAND_SP2_On  
    .label YXPAND_SP3_Off = 255 - YXPAND_SP3_On  
    .label YXPAND_SP4_Off = 255 - YXPAND_SP4_On 
    .label YXPAND_SP5_Off = 255 - YXPAND_SP5_On  
    .label YXPAND_SP6_Off = 255 - YXPAND_SP6_On  
    .label YXPAND_SP7_Off = 255 - YXPAND_SP7_On  

    .label SPBGPR          = $D01B
// Sprite to Foreground Display Priority Register

// Bit 0:  Select display priority of Sprite 0 to foreground (0=sprite appears in front of foreground)
// Bit 1:  Select display priority of Sprite 1 to foreground (0=sprite appears in front of foreground)
// Bit 2:  Select display priority of Sprite 2 to foreground (0=sprite appears in front of foreground)
// Bit 3:  Select display priority of Sprite 3 to foreground (0=sprite appears in front of foreground)
// Bit 4:  Select display priority of Sprite 4 to foreground (0=sprite appears in front of foreground)
// Bit 5:  Select display priority of Sprite 5 to foreground (0=sprite appears in front of foreground)
// Bit 6:  Select display priority of Sprite 6 to foreground (0=sprite appears in front of foreground)
// Bit 7:  Select display priority of Sprite 7 to foreground (0=sprite appears in front of foreground)

// If a sprite is positioned to appear at a spot on the screen that is already occupied by text or bitmap graphics, a conflict arises.  The contents of this register determines which one will be displayed in such a situation.  If the bit that corresponds to a particular sprite is set to 0, the sprite will be displayed in front of the foreground graphics data.  If that bit is set to 1, the foreground data will be displayed in front of the sprite.  The default value that this register is set to at power-on is 0, so all sprites start out with priority over foreground graphics.

// Note that for the purpose of priority, the 01 bit-pair of multicolor graphics modes is considered to display a background color, and therefore will be shown behind sprite graphics even if the foreground graphics data takes priority.  Also, between the sprites themselves there is a fixed priority.  Each sprite has priority over all higher-number sprites, so that Sprite 0 is displayed in front of all the others.

// The use of priority can aid in creating three-dimensional effects, by allowing some objects on the screen to pass in front of or behind other objects.

    .label SPMC            = $D01C
// Bit 0:  Select multicolor mode for Sprite 0 (1=multicolor, 0=hi-res)
// Bit 1:  Select multicolor mode for Sprite 1 (1=multicolor, 0=hi-res)
// Bit 2:  Select multicolor mode for Sprite 2 (1=multicolor, 0=hi-res)
// Bit 3:  Select multicolor mode for Sprite 3 (1=multicolor, 0=hi-res)
// Bit 4:  Select multicolor mode for Sprite 4 (1=multicolor, 0=hi-res)
// Bit 5:  Select multicolor mode for Sprite 5 (1=multicolor, 0=hi-res)
// Bit 6:  Select multicolor mode for Sprite 6 (1=multicolor, 0=hi-res)
// Bit 7:  Select multicolor mode for Sprite 7 (1=multicolor, 0=hi-res)

    .label SPMC_SP0_On = %00000001
    .label SPMC_SP1_On = %00000010
    .label SPMC_SP2_On = %00000100
    .label SPMC_SP3_On = %00001000
    .label SPMC_SP4_On = %00010000
    .label SPMC_SP5_On = %00100000
    .label SPMC_SP6_On = %01000000
    .label SPMC_SP7_On = %10000000

    .label SPMC_SP0_Off = 255 - SPMC_SP0_On 
    .label SPMC_SP1_Off = 255 - SPMC_SP1_On  
    .label SPMC_SP2_Off = 255 - SPMC_SP2_On  
    .label SPMC_SP3_Off = 255 - SPMC_SP3_On  
    .label SPMC_SP4_Off = 255 - SPMC_SP4_On 
    .label SPMC_SP5_Off = 255 - SPMC_SP5_On  
    .label SPMC_SP6_Off = 255 - SPMC_SP6_On  
    .label SPMC_SP7_Off = 255 - SPMC_SP7_On  

// Sprite multicolor mode is very similar to text and bitmap multicolor modes (see Bit 4 of 53270, $D016).  Normally, the color of each dot of the sprite is controlled by a single bit of sprite shape data.  When this mode is enabled for a sprite, by setting the corresponding bit of this register to 1, the bits of sprite shape data are grouped together in pairs, with each pair of bits controlling a double-wide dot of the sprite display.  By sacrificing some of the horizontal resolution (the sprite, although the same size, is now only 12 dots wide), you gain the use of two additional colors.  The four possible combinations of these bit-pairs display dot colors from the following sources:

// 00 Background Color Register 0 (transparent)
// 01 Sprite Multicolor Register 0 (53285, $D025)
// 10 Sprite Color Registers (53287-94, $D027-E)
// 11 Sprite Multicolor Register 1 (53286, $D026)

// Like multicolor text characters, multicolor sprites all share two color registers.  While each sprite can display three foreground colors, only one of these colors in unique to that sprite.  The number of unique colors may be increated by combining more than one sprite into a single character.


    .label XXPAND          = $D01D
// Sprite Horizontal Expansion Register

// Bit 0:  Expand Sprite 0 horizontally (1=double-width sprite, 0=normal width)
// Bit 1:  Expand Sprite 1 horizontally (1=double-width sprite, 0=normal width)
// Bit 2:  Expand Sprite 2 horizontally (1=double-width sprite, 0=normal width)
// Bit 3:  Expand Sprite 3 horizontally (1=double-width sprite, 0=normal width)
// Bit 4:  Expand Sprite 4 horizontally (1=double-width sprite, 0=normal width)
// Bit 5:  Expand Sprite 5 horizontally (1=double-width sprite, 0=normal width)
// Bit 6:  Expand Sprite 6 horizontally (1=double-width sprite, 0=normal width)
// Bit 7:  Expand Sprite 7 horizontally (1=double-width sprite, 0=normal width)

    .label XXPAND_SP0_On = %00000001
    .label XXPAND_SP1_On = %00000010
    .label XXPAND_SP2_On = %00000100
    .label XXPAND_SP3_On = %00001000
    .label XXPAND_SP4_On = %00010000
    .label XXPAND_SP5_On = %00100000
    .label XXPAND_SP6_On = %01000000
    .label XXPAND_SP7_On = %10000000

    .label XXPAND_SP0_Off = 255 - XXPAND_SP0_On 
    .label XXPAND_SP1_Off = 255 - XXPAND_SP1_On  
    .label XXPAND_SP2_Off = 255 - XXPAND_SP2_On  
    .label XXPAND_SP3_Off = 255 - XXPAND_SP3_On  
    .label XXPAND_SP4_Off = 255 - XXPAND_SP4_On 
    .label XXPAND_SP5_Off = 255 - XXPAND_SP5_On  
    .label XXPAND_SP6_Off = 255 - XXPAND_SP6_On  
    .label XXPAND_SP7_Off = 255 - XXPAND_SP7_On  

// This register can be used to double the width of any sprite.  Setting any bit of this register to 1 will cause each dot of the corresponding sprite shape to be displayed twice as wide as normal, so that without changing its horizontal resolution, the sprite takes up twice as much space.  The horizontal expansion feature can be used alone, or in
// combination with the vertical expansion register at 53271 ($D017).

// Location Range: 53278-53279 ($D01E-$D01F)
// Sprite Collision Detection Registers

// While Bit 2 of the VIC IRQ Register at 53273 ($D019) is set to 1 anytime two sprites overlap, and Bit 1 is set to 1, when a sprite shape is touching the foreground text or bit-graphics display, these registers specify which sprites were involved in the collision.  Every bit that is set to 1 indicates that the corresponding sprite was involved in the collision.  Reading these registers clears them so that they can detect the next collision.  Therefore, if you plan to make multiple tests on the values stored here, it may be necessary to copy it to a RAM variable for further reference.

// Note that while these registers tell you what sprites were involved in a collision, they do not necessarily tell you what objects have collided with each other.  It is quite possible to have three sprites lined up in a row, where Sprite A is on the left, Sprite B is in the middle, touching Sprite A, and Sprite C is on the right, touching Sprite B but not touching Sprite A.  The Sprite-Sprite Collision register would show that all three are involved.  The only way to make absolutely certain which collided with which is to check the position of each sprite, and calculate for each sprite display line if a sprite of that size would touch either of the others.  As you can imagine, this is no easy task.

// There are a few simple rules concerning what does or does not cause a collision.  Though the sprite character consists of 504 dots in a 24 by 21 matrix, does which represent data bits that are equal to 0 (or multicolor bit- pairs equal to 00), and therefore always displayed in the background color, do not count when it comes to collision.

// A collision can occur only if a dot which represents a sprite shape data bit of 1 touches another dot of nonzero graphics data.  Consider the case of two invisible sprites.  The first sprite is enabled, its color set to contrast the background, and it is positioned on the screen, but its shape data bytes are all 0.  This sprite can never be involved in a collision, because it displays no nonzero data.  The second sprite is enabled, positioned on the screen, and its shape pointer set for a data read that is filled with bytes having a value of 255.  Even if that sprite's color is set to the same value as the background color, making the sprite invisible, it can still be involved in collisions.  The only exception to this rule is the 01 bit-pair of multicolor graphics data.  This bit-pair is considered part of the background, and the dot it displays can never be involved in a collision.

// The other rule to remember about collisions is that they can occur in areas that are covered by the screen border.  Collision between sprites can occur when the sprites are offscreen, and collisions between sprites and foreground display data can occur when that data is in an area that is covered by the border due to the reduction of the display to 38 columns or 24 rows.

    .label SPSPCL          = $D01E
// Sprite to Sprite Collision Register

// Bit 0:  Did Sprite 0 collide with another sprite?  (1=yes)
// Bit 1:  Did Sprite 1 collide with another sprite?  (1=yes)
// Bit 2:  Did Sprite 2 collide with another sprite?  (1=yes)
// Bit 3:  Did Sprite 3 collide with another sprite?  (1=yes)
// Bit 4:  Did Sprite 4 collide with another sprite?  (1=yes)
// Bit 5:  Did Sprite 5 collide with another sprite?  (1=yes)
// Bit 6:  Did Sprite 6 collide with another sprite?  (1=yes)
// Bit 7:  Did Sprite 7 collide with another sprite?  (1=yes)

    .label SPBGCL          = $D01F
// Sprite to Foreground Collision Register

// Bit 0:  Did Sprite 0 collide with the foreground display?  (1=yes)
// Bit 1:  Did Sprite 1 collide with the foreground display?  (1=yes)
// Bit 2:  Did Sprite 2 collide with the foreground display?  (1=yes)
// Bit 3:  Did Sprite 3 collide with the foreground display?  (1=yes)
// Bit 4:  Did Sprite 4 collide with the foreground display?  (1=yes)
// Bit 5:  Did Sprite 5 collide with the foreground display?  (1=yes)
// Bit 6:  Did Sprite 6 collide with the foreground display?  (1=yes)
// Bit 7:  Did Sprite 7 collide with the foreground display?  (1=yes)
    
// Location Range: 53280-53294 ($D020-$D02E)
// VIC-II Color Register

// Although these color registers are used for various purposes, all of them have one thing in common.  Like the Color RAM Nybbles, only the lower four bits are connected.  Therefore, when reading these registers, you must mask out the upper four bits (that is, BORDERCOLOR=PEEK(53280)AND15) in order to get a true reading.

    .label EXTCOL          = $D020
// Border Color Register

// The color value here determines the color of the border or frame around the central display area.  The entire screen is set to this color when the blanking feature of Bit 4 of 53265 ($D011) is enabled. The default color value is 14 (light blue).

    .label BGCOL0          = $D021
// Background Color 0

// This register sets the background color for all text modes, sprite graphics, and multicolor bitmap graphics.  The default color value is 6 (blue).

    .label BGCOL1          = $D022
// Background Color 1

// This register sets the color for the 01 bit-pair of multicolor character graphics, and the background color for characters having screen codes 64-127 in extended background color text mode.  The default color value is 1 (white).

    .label BGCOL2          = $D023
// Background Color 2

// This register sets the color for the 10 bit-pair of multicolor character graphics, and the background color for characters habing screen codes 128-191 in extended background color text mode.  The default color value is 2 (red).

    .label BGCOL3          = $D024
// Background Color 3

// This register sets the background color for characters having screen codes between 192 and 255 in extended background color text mode.  The default color value is 3 (cyan).

    .label SPMC0           = $D025
// Sprite Multicolor Register 0

// This register sets the color that is displayed by the 01 bit-pair in multicolor sprite graphics.  The default color value is 4 (purple).

    .label SPMC1           = $D026
// Sprite Multicolor Register 1

// This register sets the color that is displayed by the 11 bit-pair in multicolor sprite graphics.  The default color value is 0 (black).

// Location Range: 53287-53294 ($D027-$D02E)
// Sprite Color Registers

// These registers are used to set the color to be displayed by bits of hi-res sprite data having a value of 1, and by bit-pairs of multicolor sprite data having a value of 10.  The color of each sprite is determined by its own individual color register.

    .label SP0COL          = $D027
    
}
