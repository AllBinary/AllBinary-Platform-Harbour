// Generated Code Do Not Modify
// package org.allbinary.emulator.device
#include "hbclass.ch"

CREATE CLASS TrueTypeFontUtilBase INHERIT JObject
   VAR f_shortPattern
   VAR f_patternAsBytes
   VAR f_pattern
   VAR f_charArray
   VAR f__characterWidth
   VAR f_characterArray
   VAR f_size INIT 0
   VAR f_lastCapIndex INIT 0
   VAR f_currentFont
   VAR f_scale INIT 0
   VAR f_CELLS_PER_ROW INIT 0
   VAR f_fontSize INIT 0
   VAR f_baseCharWidth INIT 0
   VAR f_cellSize INIT 0
   VAR f_textureSize INIT 0
   VAR f_actualCellsPerRow INIT 0
   METHOD initFields_TrueTypeFontUtilBase()
   METHOD jinit_TrueTypeFontUtilBase_1(l_scale)
   METHOD getAsTextureSize_1(l_textureSize)
   METHOD getCellSize_1(l_cellSize)
   METHOD getYOffset_0()
ENDCLASS

CREATE CLASS TrueTypeFontUtilBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrueTypeFontUtilBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrueTypeFontUtilBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrueTypeFontUtilBase_jstatics
   RETURN Self

METHOD initFields_TrueTypeFontUtilBase() CLASS TrueTypeFontUtilBase
   TrueTypeFontUtilBase_jcls()
    ::f_patternAsBytes := { 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 32, 32, 32, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 32, 32, 32, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 32, 32, 32, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 32, 32, 32, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 32, 32, 32, 33, 36, 37, 96, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 84 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 84 ) ) ), 34, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 93 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 93 ) ) ), 94, 38, 42, 40, 32, 32, 32, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 32, 32, 32, 64, 126, 44, 47, 60, 62, 92, 124, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 82 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 82 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 87 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 87 ) ) ) }
    ::f_pattern := String_jcls():newString_1( Self:f_patternAsBytes )
    ::f_charArray := { 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x6f, 0x50, 0x56, 0x6b, 0x51, 0x52, 0x5a, 0x6a, 0x5c, 0x60, 0x5b, 0x62, 0x72, 0x63, 0x4b, 0x73, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8, 0x9, 0xa, 0x6c, 0x69, 0x74, 0x64, 0x75, 0x4c, 0x70, 0xb, 0xc, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28, 0x29, 0x2a, 0x65, 0x76, 0x66, 0x59, 0x61, 0x53, 0x2b, 0x2c, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3a, 0x3b, 0x3c, 0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x67, 0x77, 0x68, 0x71, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x58, 0x0, 0x0, 0x0, 0x0, 0x0, 0x7b, 0x0, 0x0, 0x55, 0x0, 0x79, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0, 0x0 }
    ::f__characterWidth := JR_NewArray( Self:f_pattern:length_0(), 0 )
    ::f_characterArray := JR_NewArray( 1, 0 )
    ::f_size := Self:f_pattern:length_0()
    ::f_lastCapIndex := Self:f_pattern:indexOf_1( JR_CharString( 90 ) )
    ::f_currentFont := Font_jcls():getDefaultFont_0()
   RETURN Self

    
METHOD jinit_TrueTypeFontUtilBase_1(l_scale) CLASS TrueTypeFontUtilBase
   LOCAL l_shortPattern, l_shortPatterAsByteArray
   ::JObject:jinit_JObject_0()
   ::initFields_TrueTypeFontUtilBase()
        l_shortPattern := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        IF AvianUtil_jcls():isAvian_0()
            l_shortPatterAsByteArray := { 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 84 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 84 ) ) ), 34, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 93 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 93 ) ) ), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 82 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 82 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 87 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 87 ) ) ) }
            l_shortPattern := String_jcls():newString_1( l_shortPatterAsByteArray )
        ELSE
            l_shortPatterAsByteArray := { 32, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 46, 63, 33, 36, 37, 96, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 84 ) ) ), 34, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 93 ) ) ), 94, 38, 42, 40, 41, 95, 43, 45, 61, 91, 93, 123, 125, 59, 39, 35, 58, 64, 126, 44, 47, 60, 62, 92, 124, JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 82 ) ) ), JR_I8( JR_I32( - ( 62 ) ) ), JR_I8( JR_I32( - ( 87 ) ) ) }
            l_shortPattern := String_jcls():newString_1( l_shortPatterAsByteArray )
        ENDIF
        Self:f_shortPattern := l_shortPattern
        Self:f_scale := l_scale
        Self:f_CELLS_PER_ROW := 16
        Self:f_fontSize := JR_I32( (JR_I32( 20 + 6 )) * Self:f_scale )
        Self:f_baseCharWidth := JR_I32( Self:f_fontSize + (JR_I32( 6 * Self:f_scale )) )
        Self:f_cellSize := JR_I32( Self:f_fontSize + (JR_I32( 6 * Self:f_scale )) )
        Self:f_textureSize := ::getAsTextureSize_1( JR_I32( Self:f_CELLS_PER_ROW * Self:f_cellSize ) )
        Self:f_actualCellsPerRow := JR_IDiv( Self:f_textureSize, Self:f_cellSize )
   RETURN Self

    
METHOD getAsTextureSize_1(l_textureSize) CLASS TrueTypeFontUtilBase
        IF ( l_textureSize <= 64 )
            l_textureSize := 64
        ELSEIF ( l_textureSize <= 128 )
            l_textureSize := 128
        ELSEIF ( l_textureSize <= 256 )
            l_textureSize := 256
        ELSEIF ( l_textureSize <= 512 )
            l_textureSize := 512
        ELSEIF ( l_textureSize <= 1024 )
            l_textureSize := 1024
        ENDIF
        RETURN l_textureSize

    
METHOD getCellSize_1(l_cellSize) CLASS TrueTypeFontUtilBase
        IF ( l_cellSize <= 16 )
            l_cellSize := 16
        ELSEIF ( l_cellSize <= 32 )
            l_cellSize := 32
        ELSEIF ( l_cellSize <= 64 )
            l_cellSize := 64
        ELSEIF ( l_cellSize <= 128 )
            l_cellSize := 128
        ELSEIF ( l_cellSize <= 256 )
            l_cellSize := 256
        ENDIF
        RETURN l_cellSize

    
METHOD getYOffset_0() CLASS TrueTypeFontUtilBase
        RETURN (JR_I32( (JR_I32( Self:f_scale - 1 )) * Self:f_cellSize ))



