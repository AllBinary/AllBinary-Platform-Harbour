// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.input
#include "hbclass.ch"

CREATE CLASS HtmlInput INHERIT HtmlTag
   VAR f_END
   VAR f_STARTINPUT
   VAR f_ENDINPUT
   VAR f_TYPE_4
   VAR f_NAME_4
   VAR f_before
   VAR f_type_0
   VAR f_name_0
   VAR f_after
   METHOD initFields_HtmlInput()
   METHOD jinit_HtmlInput_4(l_before, l_type, l_name, l_after)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlInput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlInput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlInput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlInput_jstatics
   RETURN Self

METHOD initFields_HtmlInput() CLASS HtmlInput
   HtmlInput_jcls()
    ::f_END := e">"
    ::f_STARTINPUT := e"<INPUT "
    ::f_ENDINPUT := e"</INPUT>"
    ::f_TYPE_4 := e"TYPE=\""
    ::f_NAME_4 := e"NAME=\""
   RETURN Self

    
METHOD jinit_HtmlInput_4(l_before, l_type, l_name, l_after) CLASS HtmlInput
   ::HtmlTag:jinit_HtmlTag_0()
   ::initFields_HtmlInput()
        Self:f_before := l_before
        Self:f_type_0 := l_type
        Self:f_name_0 := l_name
        Self:f_after := l_after
   RETURN Self

    
METHOD toString_0() CLASS HtmlInput
   LOCAL l_stringUtil, l_result, l_attributeKeys, l_attributeSize, l_i, jvforN67183, l_key, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_attributeKeys := Self:f_otherAttributes:keySet_0():toArray_0()
        l_attributeSize := Len( l_attributeKeys )
        l_result := Self:f_before
        l_result := ( JR_Str( l_result ) + Self:f_STARTINPUT )
        l_result := ( JR_Str( l_result ) + Self:f_TYPE_4 )
        l_result := ( JR_Str( l_result ) + Self:f_type_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_result := ( JR_Str( l_result ) + Self:f_NAME_4 )
        l_result := ( JR_Str( l_result ) + Self:f_name_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_i := 0
        jvforN67183 := .T.
        DO WHILE IIF( jvforN67183, ( jvforN67183 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_attributeSize ) )
            l_key := l_attributeKeys[ l_i + 1 ]
            l_value := ::f_otherAttributes:get_1( l_key )
            IF ( ( l_value != NIL ) .AND. ( l_value:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) )
                l_result := ( JR_Str( l_result ) + l_key )
                l_result := ( JR_Str( l_result ) + e"=\"" )
                l_result := ( JR_Str( l_result ) + l_value )
                l_result := ( JR_Str( l_result ) + e"\" " )
            ENDIF
        ENDDO
        l_result := ( JR_Str( l_result ) + Self:f_END )
        l_result := ( JR_Str( l_result ) + Self:f_ENDINPUT )
        l_result := ( JR_Str( l_result ) + Self:f_after )
        RETURN l_result



