// Generated Code Do Not Modify
// package org.allbinary.graphics.draw
#include "hbclass.ch"

CREATE CLASS CanvasDrawLineString INHERIT JObject
   VAR f_drawStringUtil
   VAR f_myFontProcessor
   VAR f_x INIT 0
   VAR f_y INIT 0
   VAR f_fontHeight INIT 0
   METHOD initFields_CanvasDrawLineString()
   METHOD jifaces()
   METHOD jinit_CanvasDrawLineString_2(l_x, l_y)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_3(l_graphics, l_string, l_line)
ENDCLASS

CREATE CLASS CanvasDrawLineString_jstatics
   VAR f_NULL_CANVAS_DRAW_LINE_STRING
   METHOD jclinit()
ENDCLASS

FUNCTION CanvasDrawLineString_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CanvasDrawLineString_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CanvasDrawLineString_jstatics
    ::f_NULL_CANVAS_DRAW_LINE_STRING := CanvasDrawLineString():jinit_CanvasDrawLineString_2( 0, 0 )
   RETURN Self

METHOD initFields_CanvasDrawLineString() CLASS CanvasDrawLineString
   CanvasDrawLineString_jcls()
    ::f_drawStringUtil := DrawStringUtil_jcls():getInstance_0()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_fontHeight := 0
   RETURN Self

METHOD jifaces() CLASS CanvasDrawLineString
   RETURN " UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_CanvasDrawLineString_2(l_x, l_y) CLASS CanvasDrawLineString
   ::JObject:jinit_JObject_0()
   ::initFields_CanvasDrawLineString()
        Self:f_x := l_x
        Self:f_y := l_y
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS CanvasDrawLineString
   LOCAL l_font
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := l_font:getHeight_0()
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_3(l_graphics, l_string, l_line) CLASS CanvasDrawLineString
        Self:f_myFontProcessor:process_1( l_graphics )
        Self:f_drawStringUtil:drawCenterString_6( l_graphics, l_string, 0, l_string:length_0(), Self:f_x, JR_I32( Self:f_y + (JR_I32( l_line * Self:f_fontHeight )) ) )
    RETURN NIL



