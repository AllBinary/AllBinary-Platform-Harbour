// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.table
#include "hbclass.ch"

CREATE CLASS HtmlRow INHERIT HtmlTag
   VAR f_END
   VAR f_START
   VAR f_ENDTAG
   VAR f_numberOfColumns INIT 0
   VAR f_before
   VAR f_after
   VAR f_htmlCellsVector
   METHOD initFields_HtmlRow()
   METHOD jinit_HtmlRow_2(l_before, l_after)
   METHOD addCell_1(l_htmlCell)
   METHOD getNumberOfColumns_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlRow_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlRow_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlRow_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlRow_jstatics
   RETURN Self

METHOD initFields_HtmlRow() CLASS HtmlRow
   HtmlRow_jcls()
    ::f_END := e">"
    ::f_START := e"<tr "
    ::f_ENDTAG := e"</tr>"
    ::f_numberOfColumns := 0
   RETURN Self

    
METHOD jinit_HtmlRow_2(l_before, l_after) CLASS HtmlRow
   ::HtmlTag:jinit_HtmlTag_0()
   ::initFields_HtmlRow()
        Self:f_before := String_jcls():newString_1( l_before )
        Self:f_after := String_jcls():newString_1( l_after )
        Self:f_htmlCellsVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD addCell_1(l_htmlCell) CLASS HtmlRow
        Self:f_htmlCellsVector:add_1( l_htmlCell )
        Self:f_numberOfColumns++
    RETURN NIL

    
METHOD getNumberOfColumns_0() CLASS HtmlRow
        RETURN Self:f_numberOfColumns

    
METHOD toString_0() CLASS HtmlRow
   LOCAL l_stringUtil, l_result, l_attributeKeys, l_attributeSize, l_cellSize, l_i, jvforN68508, l_key, l_value, jvforN68903
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_attributeKeys := Self:f_otherAttributes:keySet_0():toArray_0()
        l_attributeSize := Len( l_attributeKeys )
        l_cellSize := Self:f_htmlCellsVector:size_0()
        l_result := Self:f_before
        l_result := ( JR_Str( l_result ) + Self:f_START )
        l_result := ( JR_Str( l_result ) + e" " )
        l_i := 0
        jvforN68508 := .T.
        DO WHILE IIF( jvforN68508, ( jvforN68508 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_attributeSize ) )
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
        l_i := 0
        jvforN68903 := .T.
        DO WHILE IIF( jvforN68903, ( jvforN68903 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_cellSize ) )
            l_result := ( JR_Str( l_result ) + Self:f_htmlCellsVector:get_1( l_i ):toString_0() )
            l_result := ( JR_Str( l_result ) + e" " )
        ENDDO
        l_result := ( JR_Str( l_result ) + Self:f_ENDTAG )
        l_result := ( JR_Str( l_result ) + Self:f_after )
        RETURN l_result



