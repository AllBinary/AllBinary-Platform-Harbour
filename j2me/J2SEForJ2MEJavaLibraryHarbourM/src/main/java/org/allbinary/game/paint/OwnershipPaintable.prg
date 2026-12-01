// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS OwnershipPaintable INHERIT Paintable
   VAR f_logUtil
   VAR f_displayInfo
   VAR f_myFontProcessor
   VAR f_COPYRIGHT
   VAR f_basicColor
   VAR f_color INIT 0
   VAR f_anchor INIT 0
   VAR f_COPYRIGHT_Y INIT 0
   VAR f_beginWidth INIT 0
   METHOD initFields_OwnershipPaintable()
   METHOD jifaces()
   METHOD jinit_OwnershipPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS OwnershipPaintable_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OwnershipPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OwnershipPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OwnershipPaintable_jstatics
   RETURN Self

METHOD initFields_OwnershipPaintable() CLASS OwnershipPaintable
   OwnershipPaintable_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_COPYRIGHT := e"AllBinary Copyright (c) 2011"
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
    ::f_color := Self:f_basicColor:intValue_0()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS OwnershipPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD getInstance_0() CLASS OwnershipPaintable_jstatics
        RETURN OwnershipPaintable():jinit_OwnershipPaintable_0()

    
METHOD jinit_OwnershipPaintable_0() CLASS OwnershipPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_OwnershipPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS OwnershipPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_COPYRIGHT_Y := JR_I32( 2 * l_font:getHeight_0() )
        Self:f_beginWidth := (hb_bitShift( l_font:stringWidth_1( Self:f_COPYRIGHT ), - hb_bitAnd( 1, 31 ) ))
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS OwnershipPaintable
        Self:f_basicColor := l_basicColor
        Self:f_color := l_basicColor:intValue_0()
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS OwnershipPaintable
        RETURN Self:f_basicColor

    
METHOD paint_1(l_graphics) CLASS OwnershipPaintable
   LOCAL l_halfWidth, l_height
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:setColor_1( Self:f_color )
        l_halfWidth := Self:f_displayInfo:getLastHalfWidth_0()
        l_height := Self:f_displayInfo:getLastHeight_0()
        l_graphics:drawString_4( Self:f_COPYRIGHT, JR_I32( l_halfWidth - Self:f_beginWidth ), JR_I32( l_height - Self:f_COPYRIGHT_Y ), Self:f_anchor )
    RETURN NIL



