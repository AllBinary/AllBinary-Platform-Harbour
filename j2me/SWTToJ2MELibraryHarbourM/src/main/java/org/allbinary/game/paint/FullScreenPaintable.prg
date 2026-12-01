// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS FullScreenPaintable INHERIT Paintable
   VAR f_displayInfo
   VAR f_myFontProcessor
   VAR f_FULLSCREEN_TEXT
   VAR f_anchor INIT 0
   VAR f_Y INIT 0
   VAR f_beginWidth INIT 0
   METHOD initFields_FullScreenPaintable()
   METHOD jifaces()
   METHOD jinit_FullScreenPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS FullScreenPaintable_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FullScreenPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FullScreenPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FullScreenPaintable_jstatics
   RETURN Self

METHOD initFields_FullScreenPaintable() CLASS FullScreenPaintable
   FullScreenPaintable_jcls()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_FULLSCREEN_TEXT := e"F11 - Toggle Fullscreen"
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS FullScreenPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD getInstance_0() CLASS FullScreenPaintable_jstatics
        RETURN FullScreenPaintable():jinit_FullScreenPaintable_0()

    
METHOD jinit_FullScreenPaintable_0() CLASS FullScreenPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_FullScreenPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS FullScreenPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_Y := JR_I32( 4 * l_font:getHeight_0() )
        Self:f_beginWidth := (hb_bitShift( l_font:stringWidth_1( Self:f_FULLSCREEN_TEXT ), - hb_bitAnd( 1, 31 ) ))
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS FullScreenPaintable
   LOCAL l_halfWidth, l_height
        Self:f_myFontProcessor:process_1( l_graphics )
        l_halfWidth := Self:f_displayInfo:getLastHalfWidth_0()
        l_height := Self:f_displayInfo:getLastHeight_0()
        l_graphics:drawString_4( Self:f_FULLSCREEN_TEXT, JR_I32( l_halfWidth - Self:f_beginWidth ), JR_I32( l_height - Self:f_Y ), Self:f_anchor )
    RETURN NIL



