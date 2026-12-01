// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlValueInput INHERIT HtmlInput
   VAR f_value_0
   VAR f_VALUE_5
   METHOD initFields_HtmlValueInput()
   METHOD jinit_HtmlValueInput_5(l_before, l_type, l_name, l_value, l_after)
ENDCLASS

CREATE CLASS HtmlValueInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlValueInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlValueInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlValueInput_jstatics
   RETURN Self

METHOD initFields_HtmlValueInput() CLASS HtmlValueInput
   HtmlValueInput_jcls()
    ::f_VALUE_5 := e"VALUE"
   RETURN Self

    
METHOD jinit_HtmlValueInput_5(l_before, l_type, l_name, l_value, l_after) CLASS HtmlValueInput
   LOCAL l_stringUtil
        ::HtmlInput:jinit_HtmlInput_4( l_before, l_type, l_name, l_after )
        ::initFields_HtmlValueInput()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_value_0 := l_stringUtil:f_EMPTY_STRING
        ::addAttribute_2( Self:f_VALUE_5, l_value )
   RETURN Self



