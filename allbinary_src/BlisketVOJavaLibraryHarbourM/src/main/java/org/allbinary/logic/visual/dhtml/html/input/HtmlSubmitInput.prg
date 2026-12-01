// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlSubmitInput INHERIT HtmlValueInput
   METHOD initFields_HtmlSubmitInput()
   METHOD jinit_HtmlSubmitInput_4(l_before, l_name, l_value, l_after)
ENDCLASS

CREATE CLASS HtmlSubmitInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlSubmitInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlSubmitInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlSubmitInput_jstatics
   RETURN Self

METHOD initFields_HtmlSubmitInput() CLASS HtmlSubmitInput
   HtmlSubmitInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlSubmitInput_4(l_before, l_name, l_value, l_after) CLASS HtmlSubmitInput
        ::HtmlValueInput:jinit_HtmlValueInput_5( l_before, HtmlInputData_jcls():getInstance_0():f_SUBMIT, l_name, l_value, l_after )
        ::initFields_HtmlSubmitInput()
   RETURN Self



