// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.name
#include "hbclass.ch"

CREATE CLASS HtmlNameMathData INHERIT JObject
   VAR f_EQUALS
   VAR f_PLUS
   VAR f_MINUS
   VAR f_DIVIDE
   VAR f_MULTIPLY
   METHOD initFields_HtmlNameMathData()
   METHOD jinit_HtmlNameMathData_0()
ENDCLASS

CREATE CLASS HtmlNameMathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HtmlNameMathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlNameMathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlNameMathData_jstatics
    ::f_instance := HtmlNameMathData():jinit_HtmlNameMathData_0()
   RETURN Self

METHOD initFields_HtmlNameMathData() CLASS HtmlNameMathData
   HtmlNameMathData_jcls()
    ::f_EQUALS := e"_EQUALS_"
    ::f_PLUS := e"_PLUS_"
    ::f_MINUS := e"_MINUS_"
    ::f_DIVIDE := e"_DIVIDE_"
    ::f_MULTIPLY := e"_MULTIPLY_"
   RETURN Self

    
METHOD getInstance_0() CLASS HtmlNameMathData_jstatics
        RETURN HtmlNameMathData_jcls():f_instance

    
METHOD jinit_HtmlNameMathData_0() CLASS HtmlNameMathData
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlNameMathData()
   RETURN Self



