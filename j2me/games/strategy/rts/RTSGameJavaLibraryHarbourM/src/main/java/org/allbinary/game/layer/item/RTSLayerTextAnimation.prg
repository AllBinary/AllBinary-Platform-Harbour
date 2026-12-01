// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
#include "hbclass.ch"

CREATE CLASS RTSLayerTextAnimation INHERIT Animation
   VAR f_image
   VAR f_text
   VAR f_myFontProcessor
   VAR f_fontHeight INIT 0
   METHOD initFields_RTSLayerTextAnimation()
   METHOD jifaces()
   METHOD jinit_RTSLayerTextAnimation_2(l_text, l_image)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS RTSLayerTextAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerTextAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerTextAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerTextAnimation_jstatics
   RETURN Self

METHOD initFields_RTSLayerTextAnimation() CLASS RTSLayerTextAnimation
   RTSLayerTextAnimation_jcls()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS RTSLayerTextAnimation
   RETURN " UpdateMyFontInterface " + ::Animation:jifaces()

    
METHOD jinit_RTSLayerTextAnimation_2(l_text, l_image) CLASS RTSLayerTextAnimation
   ::Animation:jinit_Animation_0()
   ::initFields_RTSLayerTextAnimation()
        Self:f_text := l_text
        Self:f_image := l_image
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS RTSLayerTextAnimation
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS RTSLayerTextAnimation
   LOCAL l_adjustedCostY
        Self:f_myFontProcessor:process_1( l_graphics )
        ::Animation:paintXY_3( l_graphics, l_x, l_y )
        l_adjustedCostY := JR_I32( Self:f_image:getHeight_0() - Self:f_fontHeight )
        l_graphics:drawString_4( Self:f_text, l_x, JR_I32( l_y + l_adjustedCostY ), 0 )
    RETURN NIL



