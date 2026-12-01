// Generated Code Do Not Modify
// package org.allbinary.graphics.draw
#include "hbclass.ch"

CREATE CLASS KeyValueDrawCharArray INHERIT JObject
   VAR f_myFontProcessor
   VAR f_LABEL
   VAR f_labelX INIT 0
   VAR f_valueX INIT 0
   VAR f_value
   VAR f_len INIT 0
   METHOD initFields_KeyValueDrawCharArray()
   METHOD jifaces()
   METHOD jinit_KeyValueDrawCharArray_2(l_label, l_x)
   METHOD updateMeasurement_1(l_graphics)
   METHOD paint_2(l_graphics, l_y)
   METHOD update_2(l_value, l_len)
ENDCLASS

CREATE CLASS KeyValueDrawCharArray_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyValueDrawCharArray_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyValueDrawCharArray_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyValueDrawCharArray_jstatics
   RETURN Self

METHOD initFields_KeyValueDrawCharArray() CLASS KeyValueDrawCharArray
   KeyValueDrawCharArray_jcls()
    ::f_myFontProcessor := UpdateMyFontProcessor():jinit_UpdateMyFontProcessor_1( Self )
    ::f_value := CharArrayFactory_jcls():getInstance_0():getZeroCharArray_0()
   RETURN Self

METHOD jifaces() CLASS KeyValueDrawCharArray
   RETURN " UpdateMyFontInterface " + ::JObject:jifaces()

    
METHOD jinit_KeyValueDrawCharArray_2(l_label, l_x) CLASS KeyValueDrawCharArray
   ::JObject:jinit_JObject_0()
   ::initFields_KeyValueDrawCharArray()
        Self:f_LABEL := l_label
        Self:f_labelX := l_x
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS KeyValueDrawCharArray
   LOCAL l_labelWidth
        l_labelWidth := JR_I32( l_graphics:getFont_0():stringWidth_1( Self:f_LABEL ) - Self:f_LABEL:length_0() )
        Self:f_valueX := JR_I32( l_labelWidth + Self:f_labelX )
        Self:f_myFontProcessor := MyFontProcessor_jcls():getInstance_0()
    RETURN NIL

    
METHOD paint_2(l_graphics, l_y) CLASS KeyValueDrawCharArray
        Self:f_myFontProcessor:process_1( l_graphics )
        l_graphics:drawString_4( Self:f_LABEL, Self:f_labelX, l_y, 0 )
        l_graphics:drawChars_6( Self:f_value, 0, Self:f_len, Self:f_valueX, l_y, 0 )
    RETURN NIL

    
METHOD update_2(l_value, l_len) CLASS KeyValueDrawCharArray
        Self:f_value := l_value
        Self:f_len := l_len
    RETURN NIL



