// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlTextInput INHERIT HtmlLengthInput
   METHOD initFields_HtmlTextInput()
   METHOD jinit_HtmlTextInput_4(l_before, l_name, l_value, l_after)
ENDCLASS

CREATE CLASS HtmlTextInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlTextInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlTextInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlTextInput_jstatics
   RETURN Self

METHOD initFields_HtmlTextInput() CLASS HtmlTextInput
   HtmlTextInput_jcls()
   RETURN Self

    
METHOD jinit_HtmlTextInput_4(l_before, l_name, l_value, l_after) CLASS HtmlTextInput
        ::HtmlLengthInput:jinit_HtmlLengthInput_5( l_before, HtmlInputData_jcls():getInstance_0():f_TEXT, l_name, l_value, l_after )
        ::initFields_HtmlTextInput()
        ::setSize_1( 19 )
        ::setMaxLength_1( 60 )
   RETURN Self



