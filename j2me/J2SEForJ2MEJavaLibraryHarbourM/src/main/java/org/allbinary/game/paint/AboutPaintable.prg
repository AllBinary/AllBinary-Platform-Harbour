// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS AboutPaintable INHERIT Paintable
   VAR f_displayInfoSingleton
   VAR f_ABOUT
   VAR f_info_0
   VAR f_developers_0
   VAR f_paintableArray
   VAR f_myFontProcessor
   VAR f_charHeight INIT 0
   VAR f_aboutBeginWidth INIT 0
   VAR f_infoBeginWidth
   VAR f_developersBeginWidth
   VAR f_anchor INIT 0
   METHOD initFields_AboutPaintable()
   METHOD jifaces()
   METHOD jinit_AboutPaintable_2(l_info, l_developers)
   METHOD updateMeasurement_1(l_graphics)
   METHOD getPaintableArrayInstance_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS AboutPaintable_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_info, l_developers)
ENDCLASS

FUNCTION AboutPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AboutPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AboutPaintable_jstatics
   RETURN Self

METHOD initFields_AboutPaintable() CLASS AboutPaintable
   AboutPaintable_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_ABOUT := CanvasStrings_jcls():getInstance_0():f_ABOUT
    ::f_paintableArray := { Self }
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS AboutPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD getInstance_2(l_info, l_developers) CLASS AboutPaintable_jstatics
        RETURN AboutPaintable():jinit_AboutPaintable_2( l_info, l_developers )

    
METHOD jinit_AboutPaintable_2(l_info, l_developers) CLASS AboutPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_AboutPaintable()
        Self:f_info_0 := l_info
        Self:f_infoBeginWidth := JR_NewArray( Len( Self:f_info_0 ), 0 )
        Self:f_developers_0 := l_developers
        Self:f_developersBeginWidth := JR_NewArray( Len( Self:f_developers_0 ), 0 )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS AboutPaintable
   LOCAL l_font, l_infoSize, l_index, jvforN70389, l_size, jvforN70599
        l_font := l_graphics:getFont_0()
        Self:f_charHeight := l_font:getHeight_0()
        Self:f_aboutBeginWidth := (hb_bitShift( l_font:stringWidth_1( Self:f_ABOUT ), - hb_bitAnd( 1, 31 ) ))
        l_infoSize := Len( Self:f_info_0 )
        l_index := 0
        jvforN70389 := .T.
        DO WHILE IIF( jvforN70389, ( jvforN70389 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_infoSize ) )
            Self:f_infoBeginWidth[ l_index + 1 ] := (hb_bitShift( l_font:stringWidth_1( Self:f_info_0[ l_index + 1 ] ), - hb_bitAnd( 1, 31 ) ))
        ENDDO
        l_size := Len( Self:f_developers_0 )
        l_index := 0
        jvforN70599 := .T.
        DO WHILE IIF( jvforN70599, ( jvforN70599 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            Self:f_developersBeginWidth[ l_index + 1 ] := (hb_bitShift( l_font:stringWidth_1( Self:f_developers_0[ l_index + 1 ] ), - hb_bitAnd( 1, 31 ) ))
        ENDDO
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD getPaintableArrayInstance_0() CLASS AboutPaintable
        RETURN Self:f_paintableArray

    
METHOD paint_1(l_graphics) CLASS AboutPaintable
   LOCAL l_halfWidth, l_infoSize, l_index, jvforN71132, l_size, jvforN71385
        Self:f_myFontProcessor:process_1( l_graphics )
        l_halfWidth := Self:f_displayInfoSingleton:getLastHalfWidth_0()
        l_graphics:drawString_4( Self:f_ABOUT, JR_I32( l_halfWidth - Self:f_aboutBeginWidth ), JR_I32( 2 * Self:f_charHeight ), Self:f_anchor )
        l_infoSize := Len( Self:f_info_0 )
        l_index := 0
        jvforN71132 := .T.
        DO WHILE IIF( jvforN71132, ( jvforN71132 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_infoSize ) )
            l_graphics:drawString_4( Self:f_info_0[ l_index + 1 ], JR_I32( l_halfWidth - Self:f_infoBeginWidth[ l_index + 1 ] ), JR_I32( (JR_I32( 4 + l_index )) * Self:f_charHeight ), Self:f_anchor )
        ENDDO
        l_size := Len( Self:f_developers_0 )
        l_index := 0
        jvforN71385 := .T.
        DO WHILE IIF( jvforN71385, ( jvforN71385 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_graphics:drawString_4( Self:f_developers_0[ l_index + 1 ], JR_I32( l_halfWidth - Self:f_developersBeginWidth[ l_index + 1 ] ), JR_I32( (JR_I32( JR_I32( 5 + l_infoSize ) + l_index )) * Self:f_charHeight ), Self:f_anchor )
        ENDDO
    RETURN NIL



