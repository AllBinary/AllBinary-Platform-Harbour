// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html
#include "hbclass.ch"

CREATE CLASS HtmlForm INHERIT JObject
   VAR f_FORMBEGIN
   VAR f_END
   VAR f_FORMEND
   VAR f_ACTION_6
   VAR f_GET
   VAR f_POST
   VAR f_METHODS
   VAR f_METHOD_6
   VAR f_method_0
   VAR f_action_0
   VAR f_inputs
   METHOD initFields_HtmlForm()
   METHOD jinit_HtmlForm_1(l_action)
   METHOD setPost_0()
   METHOD setGet_0()
   METHOD addInput_1(l_htmlInput)
   METHOD addTable_1(l_htmlTable)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlForm_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlForm_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlForm_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlForm_jstatics
   RETURN Self

METHOD initFields_HtmlForm() CLASS HtmlForm
   HtmlForm_jcls()
    ::f_FORMBEGIN := e"<form "
    ::f_END := e">"
    ::f_FORMEND := e"</form>"
    ::f_ACTION_6 := e"ACTION=\""
    ::f_GET := e"GET\""
    ::f_POST := e"POST\""
    ::f_METHODS := { Self:f_GET, Self:f_POST }
    ::f_METHOD_6 := e"METHOD=\""
   RETURN Self

    
METHOD jinit_HtmlForm_1(l_action) CLASS HtmlForm
   ::JObject:jinit_JObject_0()
   ::initFields_HtmlForm()
        Self:f_action_0 := l_action
        Self:f_inputs := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD setPost_0() CLASS HtmlForm
        Self:f_method_0 := Self:f_POST
    RETURN NIL

    
METHOD setGet_0() CLASS HtmlForm
        Self:f_method_0 := Self:f_GET
    RETURN NIL

    
METHOD addInput_1(l_htmlInput) CLASS HtmlForm
        Self:f_inputs:add_1( l_htmlInput )
    RETURN NIL

    
METHOD addTable_1(l_htmlTable) CLASS HtmlForm
        Self:f_inputs:add_1( l_htmlTable )
    RETURN NIL

    
METHOD toString_0() CLASS HtmlForm
   LOCAL l_stringUtil, l_result, l_inputArray, l_inputSize, l_i, jvforN69043
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_inputArray := Self:f_inputs:toArray_0()
        l_inputSize := Len( l_inputArray )
        l_result := Self:f_FORMBEGIN
        l_result := ( JR_Str( l_result ) + Self:f_METHOD_6 )
        l_result := ( JR_Str( l_result ) + Self:f_method_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_result := ( JR_Str( l_result ) + Self:f_ACTION_6 )
        l_result := ( JR_Str( l_result ) + Self:f_action_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_result := ( JR_Str( l_result ) + Self:f_END )
        l_i := 0
        jvforN69043 := .T.
        DO WHILE IIF( jvforN69043, ( jvforN69043 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_inputSize ) )
            l_result := ( JR_Str( l_result ) + l_inputArray[ l_i + 1 ]:toString_0() )
            l_result := ( JR_Str( l_result ) + e" " )
        ENDDO
        l_result := ( JR_Str( l_result ) + Self:f_FORMEND )
        RETURN l_result



