// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlRadioInput INHERIT HtmlValueInput
   VAR f_CHECKED
   METHOD initFields_HtmlRadioInput()
   METHOD jinit_HtmlRadioInput_4(l_before, l_name, l_value, l_after)
   METHOD setSelected_0()
ENDCLASS

CREATE CLASS HtmlRadioInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlRadioInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlRadioInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlRadioInput_jstatics
   RETURN Self

METHOD initFields_HtmlRadioInput() CLASS HtmlRadioInput
   HtmlRadioInput_jcls()
    ::f_CHECKED := e"checked"
   RETURN Self

    
METHOD jinit_HtmlRadioInput_4(l_before, l_name, l_value, l_after) CLASS HtmlRadioInput
        ::HtmlValueInput:jinit_HtmlValueInput_5( l_before, HtmlInputData_jcls():getInstance_0():f_RADIO, l_name, l_value, l_after )
        ::initFields_HtmlRadioInput()
   RETURN Self

    
METHOD setSelected_0() CLASS HtmlRadioInput
        ::HtmlValueInput:addAttribute_2( Self:f_CHECKED, BooleanFactory_jcls():getInstance_0():f_TRUE_STRING )
    RETURN NIL



