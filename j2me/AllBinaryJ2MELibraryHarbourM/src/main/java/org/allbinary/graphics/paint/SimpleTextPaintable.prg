// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS SimpleTextPaintable INHERIT Paintable
   VAR f_displayInfoSingleton
   VAR f_updateMyFontProcessor
   VAR f_myFontProcessor
   VAR f_text
   VAR f_basicColor
   VAR f_topScoresWidth INIT 0
   VAR f_fontHeight INIT 0
   VAR f_anchor INIT 0
   METHOD initFields_SimpleTextPaintable()
   METHOD jifaces()
   METHOD jinit_SimpleTextPaintable_2(l_text, l_basicColor)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_1(l_graphics)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD setText_1(l_text)
   METHOD getText_0()
ENDCLASS

CREATE CLASS SimpleTextPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleTextPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleTextPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleTextPaintable_jstatics
   RETURN Self

METHOD initFields_SimpleTextPaintable() CLASS SimpleTextPaintable
   SimpleTextPaintable_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
    ::f_updateMyFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_myFontProcessor := Self:f_updateMyFontProcessor
    ::f_topScoresWidth := 0
    ::f_fontHeight := 0
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

METHOD jifaces() CLASS SimpleTextPaintable
   RETURN " UpdateMyFontInterface " + ::Paintable:jifaces()

    
METHOD jinit_SimpleTextPaintable_2(l_text, l_basicColor) CLASS SimpleTextPaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_SimpleTextPaintable()
        Self:f_text := l_text
        Self:f_basicColor := l_basicColor
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS SimpleTextPaintable
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_topScoresWidth := (hb_bitShift( l_font:stringWidth_1( Self:f_text ), - hb_bitAnd( 1, 31 ) ))
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS SimpleTextPaintable
   LOCAL l_width
        Self:f_myFontProcessor:process_1( l_graphics )
        l_width := Self:f_displayInfoSingleton:getLast_0()[ Self:f_displayInfoSingleton:f_WIDTH + 1 ]
        l_graphics:setColor_1( ::getBasicColorP_0():intValue_0() )
        l_graphics:drawString_4( Self:f_text, JR_I32( (hb_bitShift( l_width, - hb_bitAnd( 1, 31 ) )) - Self:f_topScoresWidth ), Self:f_fontHeight, Self:f_anchor )
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS SimpleTextPaintable
        Self:f_basicColor := l_basicColor
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS SimpleTextPaintable
        RETURN Self:f_basicColor

    
METHOD setText_1(l_text) CLASS SimpleTextPaintable
        Self:f_text := l_text
        Self:f_myFontProcessor := Self:f_updateMyFontProcessor
    RETURN NIL

    
METHOD getText_0() CLASS SimpleTextPaintable
        RETURN Self:f_text



