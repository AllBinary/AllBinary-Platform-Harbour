// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlPasswordInput INHERIT HtmlLengthInput
   METHOD initFields_HtmlPasswordInput()
   METHOD jinit_HtmlPasswordInput_4(l_before, l_name, l_value, l_after)
ENDCLASS

CREATE CLASS HtmlPasswordInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlPasswordInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlPasswordInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlPasswordInput_jstatics
   RETURN Self

METHOD initFields_HtmlPasswordInput() CLASS HtmlPasswordInput
   HtmlPasswordInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlPasswordInput_4(l_before, l_name, l_value, l_after) CLASS HtmlPasswordInput
        ::HtmlLengthInput:jinit_HtmlLengthInput_5( l_before, HtmlInputData_jcls():getInstance_0():f_PASSWORD, l_name, l_value, l_after )
        ::initFields_HtmlPasswordInput()
        ::setSize_1( 32 )
        ::setMaxLength_1( 128 )
   RETURN Self



