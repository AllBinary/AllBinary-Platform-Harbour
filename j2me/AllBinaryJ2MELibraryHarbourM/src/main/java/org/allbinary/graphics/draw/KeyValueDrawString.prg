// Generated Code Do Not Modify
// package org.allbinary.graphics.draw
#include "hbclass.ch"

CREATE CLASS KeyValueDrawString INHERIT JObject
   VAR f_myFontProcessor
   VAR f_LABEL
   VAR f_labelX INIT 0
   VAR f_valueX INIT 0
   VAR f_value
   METHOD initFields_KeyValueDrawString()
   METHOD jifaces()
   METHOD jinit_KeyValueDrawString_2(l_label, l_x)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_2(l_graphics, l_y)
   METHOD update_1(l_value)
ENDCLASS

CREATE CLASS KeyValueDrawString_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyValueDrawString_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyValueDrawString_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyValueDrawString_jstatics
   RETURN Self

METHOD initFields_KeyValueDrawString() CLASS KeyValueDrawString
   KeyValueDrawString_jcls()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_value := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

METHOD jifaces() CLASS KeyValueDrawString
   RETURN " UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_KeyValueDrawString_2(l_label, l_x) CLASS KeyValueDrawString
   ::JObject:jinit_JObject_0()
   ::initFields_KeyValueDrawString()
        Self:f_LABEL := l_label
        Self:f_labelX := l_x
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS KeyValueDrawString
   LOCAL l_labelWidth
        l_labelWidth := JR_I32( l_graphics:getFont_0():stringWidth_1( Self:f_LABEL ) - Self:f_LABEL:length_0() )
        Self:f_valueX := JR_I32( l_labelWidth + Self:f_labelX )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_2(l_graphics, l_y) CLASS KeyValueDrawString
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:drawString_4( Self:f_LABEL, Self:f_labelX, l_y, 0 )
        l_graphics:drawString_4( Self:f_value, Self:f_valueX, l_y, 0 )
    RETURN NIL

    
METHOD update_1(l_value) CLASS KeyValueDrawString
        Self:f_value := l_value
    RETURN NIL



