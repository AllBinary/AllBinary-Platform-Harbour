// Generated Code Do Not Modify
// package org.allbinary.game.paint.help
#include "hbclass.ch"

CREATE CLASS HelpPaintable INHERIT Paintable
   VAR f_displayInfo
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_anchor INIT 0
   VAR f_title
   VAR f_inputInfo
   VAR f_basicColor
   VAR f_titleBeginWidth INIT 0
   VAR f_beginWidthArray
   VAR f_charHeight INIT 0
   METHOD initFields_HelpPaintable()
   METHOD jifaces()
   METHOD jinit_HelpPaintable_3(l_title, l_backgroundBasicColor, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD setInputInfoP_1(l_inputInfo)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS HelpPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HelpPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HelpPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HelpPaintable_jstatics
   RETURN Self

METHOD initFields_HelpPaintable() CLASS HelpPaintable
   HelpPaintable_jcls()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_inputInfo := StringUtil_jcls():getInstance_0():getArrayInstance_0()
    ::f_beginWidthArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
   RETURN Self

METHOD jifaces() CLASS HelpPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD jinit_HelpPaintable_3(l_title, l_backgroundBasicColor, l_basicColor) CLASS HelpPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_HelpPaintable()
        Self:f_title := l_title
        Self:f_basicColor := l_basicColor
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS HelpPaintable
   LOCAL l_font, l_size, l_index, jvforN70496
        l_font := l_graphics:getFont_0()
        Self:f_titleBeginWidth := (hb_bitShift( l_font:stringWidth_1( Self:f_title ), - hb_bitAnd( 1, 31 ) ))
        Self:f_charHeight := l_font:getHeight_0()
        l_size := Len( Self:f_inputInfo )
        l_index := 0
        jvforN70496 := .T.
        DO WHILE IIF( jvforN70496, ( jvforN70496 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_beginWidthArray[ l_index + 1 ] := (hb_bitShift( l_font:stringWidth_1( Self:f_inputInfo[ l_index + 1 ] ), - hb_bitAnd( 1, 31 ) ))
        ENDDO
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD setInputInfoP_1(l_inputInfo) CLASS HelpPaintable
        Self:f_inputInfo := l_inputInfo
        Self:f_beginWidthArray := JR_NewArray( Len( Self:f_inputInfo ), 0 )
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HelpPaintable
   LOCAL l_halfWidth, l_size, l_index, jvforN71186
        Self:f_myFontProcessor:process_1( l_graphics )
        l_halfWidth := Self:f_displayInfo:getLastHalfWidth_0()
        l_graphics:setColor_1( Self:f_basicColor:intValue_0() )
        l_graphics:drawString_4( Self:f_title, JR_I32( l_halfWidth - Self:f_titleBeginWidth ), Self:f_charHeight, Self:f_anchor )
        l_size := Len( Self:f_inputInfo )
        l_index := 0
        jvforN71186 := .T.
        DO WHILE IIF( jvforN71186, ( jvforN71186 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphics:drawString_4( Self:f_inputInfo[ l_index + 1 ], JR_I32( l_halfWidth - Self:f_beginWidthArray[ l_index + 1 ] ), JR_I32( (JR_I32( l_index + 3 )) * Self:f_charHeight ), Self:f_anchor )
        ENDDO
    RETURN NIL



