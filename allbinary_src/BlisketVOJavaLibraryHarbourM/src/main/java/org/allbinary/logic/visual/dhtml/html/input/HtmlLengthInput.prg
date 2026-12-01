// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlLengthInput INHERIT HtmlValueInput
   VAR f_MAXLENGTH
   VAR f_SIZE_4
   VAR f_length
   VAR f_size_0
   METHOD initFields_HtmlLengthInput()
   METHOD jinit_HtmlLengthInput_5(l_before, l_type, l_name, l_value, l_after)
   METHOD setMaxLength_1(l_length)
   METHOD setSize_1(l_size)
ENDCLASS

CREATE CLASS HtmlLengthInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlLengthInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlLengthInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlLengthInput_jstatics
   RETURN Self

METHOD initFields_HtmlLengthInput() CLASS HtmlLengthInput
   HtmlLengthInput_jcls()
    ::f_MAXLENGTH := e"MAXLENGTH"
    ::f_SIZE_4 := e"SIZE"
   RETURN Self

    
METHOD jinit_HtmlLengthInput_5(l_before, l_type, l_name, l_value, l_after) CLASS HtmlLengthInput
        ::HtmlValueInput:jinit_HtmlValueInput_5( l_before, l_type, l_name, l_value, l_after )
        ::initFields_HtmlLengthInput()
   RETURN Self

    
METHOD setMaxLength_1(l_length) CLASS HtmlLengthInput
        Len( Self ) := String_jcls():newString_1( l_length:toString_0() )
        ::addAttribute_2( Self:f_MAXLENGTH, Len( Self ) )
    RETURN NIL

    
METHOD setSize_1(l_size) CLASS HtmlLengthInput
        Self:f_size_0 := String_jcls():newString_1( l_size:toString_0() )
        ::addAttribute_2( Self:f_MAXLENGTH, Self:f_size_0 )
    RETURN NIL



