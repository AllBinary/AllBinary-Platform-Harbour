// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.table
#include "hbclass.ch"

CREATE CLASS HtmlTable INHERIT HtmlTag
   VAR f_END
   VAR f_START
   VAR f_ENDTAG
   VAR f_CLASS
   VAR f_DIRECTION
   VAR f_ID
   VAR f_LANG
   VAR f_UNITS
   VAR f_BORDER_6
   VAR f_CELLPADDING_11
   VAR f_CELLSPACING_11
   VAR f_COLS
   VAR f_FLOAT
   VAR f_FRAME
   VAR f_RULES
   VAR f_STYLE_5
   VAR f_BORDERCOLLAPSE
   VAR f_numberOfColumns INIT 0
   VAR f_before
   VAR f_border_0
   VAR f_cellpadding_0
   VAR f_cellspacing_0
   VAR f_style_0
   VAR f_name
   VAR f_after
   VAR f_htmlRowsVector
   METHOD initFields_HtmlTable()
   METHOD jinit_HtmlTable_4(l_before, l_cellpadding, l_cellspacing, l_after)
   METHOD addRow_1(l_htmlRow)
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlTable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlTable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlTable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlTable_jstatics
   RETURN Self

METHOD initFields_HtmlTable() CLASS HtmlTable
   HtmlTable_jcls()
    ::f_END := e">"
    ::f_START := e"<table "
    ::f_ENDTAG := e"</table>"
    ::f_CLASS := e"class"
    ::f_DIRECTION := e"dir"
    ::f_ID := e"id"
    ::f_LANG := e"lang"
    ::f_UNITS := e"units"
    ::f_BORDER_6 := e"border"
    ::f_CELLPADDING_11 := e"cellpadding"
    ::f_CELLSPACING_11 := e"cellspacing"
    ::f_COLS := e"cols"
    ::f_FLOAT := e"float"
    ::f_FRAME := e"frame"
    ::f_RULES := e"rules"
    ::f_STYLE_5 := e"style"
    ::f_BORDERCOLLAPSE := e"border-collapse: collapse"
    ::f_numberOfColumns := 0
   RETURN Self

    
METHOD jinit_HtmlTable_4(l_before, l_cellpadding, l_cellspacing, l_after) CLASS HtmlTable
   ::HtmlTag:jinit_HtmlTag_0()
   ::initFields_HtmlTable()
        Self:f_before := l_before
        Self:f_cellpadding_0 := l_cellpadding
        Self:f_cellspacing_0 := l_cellspacing
        Self:f_after := l_after
        Self:f_htmlRowsVector := BasicArrayListD():jinit_BasicArrayListD_0()
        ::addAttribute_2( Self:f_BORDER_6, CommonPhoneStrings_jcls():getInstance_0():f_ZERO )
        ::addAttribute_2( Self:f_CELLPADDING_11, Self:f_cellpadding_0 )
        ::addAttribute_2( Self:f_CELLSPACING_11, Self:f_cellspacing_0 )
        ::addAttribute_2( Self:f_STYLE_5, Self:f_BORDERCOLLAPSE )
   RETURN Self

    
METHOD addRow_1(l_htmlRow) CLASS HtmlTable
        IF ( Self:f_numberOfColumns < l_htmlRow:getNumberOfColumns_0() )
            Self:f_numberOfColumns := l_htmlRow:getNumberOfColumns_0()
        ENDIF
        Self:f_htmlRowsVector:add_1( l_htmlRow )
    RETURN NIL

    
METHOD toString_0() CLASS HtmlTable
   LOCAL l_stringUtil, l_result, l_attributeKeys, l_i, jvforN69557, l_key, l_value, l_size, jvforN70009
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_attributeKeys := Self:f_otherAttributes:keySet_0():toArray_0()
        l_result := Self:f_before
        l_result := ( JR_Str( l_result ) + Self:f_START )
        l_result := ( JR_Str( l_result ) + e" " )
        l_i := 0
        jvforN69557 := .T.
        DO WHILE IIF( jvforN69557, ( jvforN69557 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < Len( l_attributeKeys ) ) )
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
        l_size := Self:f_htmlRowsVector:size_0()
        l_i := 0
        jvforN70009 := .T.
        DO WHILE IIF( jvforN70009, ( jvforN70009 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_result := ( JR_Str( l_result ) + Self:f_htmlRowsVector:get_1( l_i ):toString_0() )
            l_result := ( JR_Str( l_result ) + e" " )
        ENDDO
        l_result := ( JR_Str( l_result ) + Self:f_ENDTAG )
        l_result := ( JR_Str( l_result ) + Self:f_after )
        RETURN l_result



