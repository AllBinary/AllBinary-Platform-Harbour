// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.html.select
#include "hbclass.ch"

CREATE CLASS HtmlSelect INHERIT HtmlTag
   VAR f_END
   VAR f_STARTSELECT
   VAR f_ENDSELECT
   VAR f_SIZE_4
   VAR f_NAME_4
   VAR f_STARTOPTION
   VAR f_SELETED
   VAR f_ENDOPTION
   VAR f_before
   VAR f_name_0
   VAR f_after
   VAR f_size_0
   VAR f_selected
   VAR f_options
   VAR f_multiple
   VAR f_isMultipleSelect INIT .F.
   METHOD initFields_HtmlSelect()
   METHOD jinit_HtmlSelect_4(l_before, l_size, l_name, l_after)
   METHOD addOption_1(l_key)
   METHOD addOptions_1(l_fileName)
   METHOD setSelected_1(l_selected)
   METHOD isMultiple_0()
   METHOD setMultiple_1(l_value)
   METHOD getOptions_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS HtmlSelect_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HtmlSelect_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HtmlSelect_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HtmlSelect_jstatics
   RETURN Self

METHOD initFields_HtmlSelect() CLASS HtmlSelect
   HtmlSelect_jcls()
    ::f_END := e">"
    ::f_STARTSELECT := e"<SELECT "
    ::f_ENDSELECT := e"</SELECT>"
    ::f_SIZE_4 := e"SIZE=\""
    ::f_NAME_4 := e"NAME=\""
    ::f_STARTOPTION := e"<OPTION"
    ::f_SELETED := e"SELECTED"
    ::f_ENDOPTION := e"</OPTION>"
    ::f_multiple := e"multiple"
    ::f_isMultipleSelect := .F.
   RETURN Self

    
METHOD jinit_HtmlSelect_4(l_before, l_size, l_name, l_after) CLASS HtmlSelect
   ::HtmlTag:jinit_HtmlTag_0()
   ::initFields_HtmlSelect()
        Self:f_before := l_before
        Self:f_size_0 := l_size
        Self:f_name_0 := l_name
        Self:f_after := l_after
        Self:f_options := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD addOption_1(l_key) CLASS HtmlSelect
        Self:f_options:add_1( l_key )
    RETURN NIL

    
METHOD addOptions_1(l_fileName) CLASS HtmlSelect
   LOCAL l_lineReader, l_option, jvcN69735, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_lineReader := LineReader():jinit_LineReader_1( l_fileName )
            DO WHILE l_lineReader:hasNext_0()
                l_option := l_lineReader:next_0()
                ::addOption_1( l_option )
            ENDDO
        RECOVER USING jvcN69735
            IF ValType( jvcN69735 ) != "C"
                jvcN69735 := JR_Caught( jvcN69735 )
                IF JR_InstanceOf( jvcN69735, "Exception" )
                l_e := jvcN69735
            ::addOption_1( e"Error" )
                ELSE
                    Break( jvcN69735 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD setSelected_1(l_selected) CLASS HtmlSelect
        Self:f_selected := l_selected
    RETURN NIL

    
METHOD isMultiple_0() CLASS HtmlSelect
        RETURN Self:f_isMultipleSelect

    
METHOD setMultiple_1(l_value) CLASS HtmlSelect
        Self:f_isMultipleSelect := l_value
    RETURN NIL

    
METHOD getOptions_0() CLASS HtmlSelect
   LOCAL l_stringUtil, l_result, l_optionsArray, l_optionsSize, l_i, jvforN70360, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_optionsArray := Self:f_options:toArray_0()
        l_optionsSize := Len( l_optionsArray )
        l_i := 0
        jvforN70360 := .T.
        DO WHILE IIF( jvforN70360, ( jvforN70360 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_optionsSize ) )
            l_value := l_optionsArray[ l_i + 1 ]
            IF ( ( l_value != NIL ) .AND. ( l_value:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) )
                l_result := ( JR_Str( l_result ) + Self:f_STARTOPTION )
                l_result := ( JR_Str( l_result ) + Self:f_END )
                l_result := ( JR_Str( l_result ) + l_value )
                l_result := ( JR_Str( l_result ) + Self:f_ENDOPTION )
            ENDIF
        ENDDO
        RETURN l_result

    
METHOD toString_0() CLASS HtmlSelect
   LOCAL l_stringUtil, l_result, l_attributeKeys, l_attributeSize, l_i, jvforN71122, l_key, l_value
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_result := l_stringUtil:f_EMPTY_STRING
        l_attributeKeys := Self:f_otherAttributes:keySet_0():toArray_0()
        l_attributeSize := Len( l_attributeKeys )
        l_result := Self:f_before
        l_result := ( JR_Str( l_result ) + Self:f_STARTSELECT )
        l_result := ( JR_Str( l_result ) + Self:f_NAME_4 )
        l_result := ( JR_Str( l_result ) + Self:f_name_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_result := ( JR_Str( l_result ) + Self:f_SIZE_4 )
        l_result := ( JR_Str( l_result ) + Self:f_size_0 )
        l_result := ( JR_Str( l_result ) + e"\" " )
        l_i := 0
        jvforN71122 := .T.
        DO WHILE IIF( jvforN71122, ( jvforN71122 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_attributeSize ) )
            l_key := l_attributeKeys[ l_i + 1 ]
            l_value := ::f_otherAttributes:get_1( l_key )
            IF ( ( l_value != NIL ) .AND. ( l_value:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) )
                l_result := ( JR_Str( l_result ) + l_key )
                l_result := ( JR_Str( l_result ) + e"=\"" )
                l_result := ( JR_Str( l_result ) + l_value )
                l_result := ( JR_Str( l_result ) + e"\" " )
            ENDIF
        ENDDO
        IF ::isMultiple_0()
            l_result := ( JR_Str( l_result ) + ( ( e" " + Self:f_multiple ) + e" " ) )
        ENDIF
        l_result := ( JR_Str( l_result ) + Self:f_END )
        l_result := ( JR_Str( l_result ) + JR_Str( ::getOptions_0() ) )
        l_result := ( JR_Str( l_result ) + Self:f_ENDSELECT )
        l_result := ( JR_Str( l_result ) + Self:f_after )
        RETURN l_result



