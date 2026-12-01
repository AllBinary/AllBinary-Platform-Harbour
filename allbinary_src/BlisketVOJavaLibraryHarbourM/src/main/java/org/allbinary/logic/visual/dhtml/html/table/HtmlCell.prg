// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.table
#include "hbclass.ch"

CREATE CLASS HtmlCell INHERIT HtmlTag
   VAR f_END
   VAR f_START
   VAR f_ENDTAG
   VAR f_HEIGHT_6
   VAR f_WIDTH_5
   VAR f_height_0
   VAR f_width_0
   VAR f_before
   VAR f_body
   VAR f_after
   METHOD initFields_HtmlCell()
   METHOD jinit_HtmlCell_4(l_before, l_width, l_height, l_after)
   METHOD addText_1(l_body)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlCell_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlCell_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlCell_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlCell_jstatics
   RETURN Self

METHOD initFields_HtmlCell() CLASS HtmlCell
   HtmlCell_jcls()
    ::f_END := e">"
    ::f_START := e"<td "
    ::f_ENDTAG := e"</td>"
    ::f_HEIGHT_6 := e"height"
    ::f_WIDTH_5 := e"width"
   RETURN Self

    
METHOD jinit_HtmlCell_4(l_before, l_width, l_height, l_after) CLASS HtmlCell
   ::HtmlTag:jinit_HtmlTag_0()
   ::initFields_HtmlCell()
        Self:f_before := String_jcls():newString_1( l_before )
        Self:f_after := String_jcls():newString_1( l_after )
        Self:f_height_0 := String_jcls():newString_1( l_height )
        Self:f_width_0 := String_jcls():newString_1( l_width )
        ::addAttribute_2( Self:f_HEIGHT_6, Self:f_height_0 )
        ::addAttribute_2( Self:f_WIDTH_5, Self:f_width_0 )
   RETURN Self

    
METHOD addText_1(l_body) CLASS HtmlCell
        Self:f_body := l_body
    RETURN NIL

    
METHOD toString_0() CLASS HtmlCell
   LOCAL l_stringUtil, l_result, l_attributeKeys, l_attributeSize, l_i, jvforN67299, l_key, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_attributeKeys := Self:f_otherAttributes:keySet_0():toArray_0()
        l_attributeSize := Len( l_attributeKeys )
        l_result := Self:f_before
        l_result := ( JR_Str( l_result ) + Self:f_START )
        l_result := ( JR_Str( l_result ) + e" " )
        l_i := 0
        jvforN67299 := .T.
        DO WHILE IIF( jvforN67299, ( jvforN67299 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_attributeSize ) )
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
        l_result := ( JR_Str( l_result ) + Self:f_body )
        l_result := ( JR_Str( l_result ) + Self:f_ENDTAG )
        l_result := ( JR_Str( l_result ) + Self:f_after )
        RETURN l_result



