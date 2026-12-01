// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.color
#include "hbclass.ch"

CREATE CLASS ColorsView INHERIT JObject
   VAR f_commonPhoneStrings
   VAR f_HEXRADIX INIT 0
   VAR f_MAX INIT 0
   VAR f_delta INIT 0
   METHOD initFields_ColorsView()
   METHOD jifaces()
   METHOD jinit_ColorsView_0()
   METHOD getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS ColorsView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorsView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorsView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorsView_jstatics
   RETURN Self

METHOD initFields_ColorsView() CLASS ColorsView
   ColorsView_jcls()
    ::f_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
    ::f_HEXRADIX := 16
    ::f_MAX := 255
    ::f_delta := 20
   RETURN Self

METHOD jifaces() CLASS ColorsView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_ColorsView_0() CLASS ColorsView
   ::JObject:jinit_JObject_0()
   ::initFields_ColorsView()
   RETURN Self

    
METHOD getColorNode_4(l_document, l_redIndex, l_greenIndex, l_blueIndex) CLASS ColorsView
   LOCAL l_hexColorStringBuffer, l_colorNode
        l_hexColorStringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( l_redIndex < Self:f_HEXRADIX )
            l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
        ENDIF
        l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_redIndex, ::f_HEXRADIX ) )
        IF ( l_greenIndex < Self:f_HEXRADIX )
            l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
        ENDIF
        l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_greenIndex, ::f_HEXRADIX ) )
        IF ( l_blueIndex < Self:f_HEXRADIX )
            l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
        ENDIF
        l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_blueIndex, ::f_HEXRADIX ) )
        l_colorNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, ColorData_jcls():getInstance_0():f_NAME, l_hexColorStringBuffer:toString_0() )
        RETURN l_colorNode

    
METHOD toXmlNode_1(l_document) CLASS ColorsView
   LOCAL l_node, l_blackNode, l_index, jvforN68329, l_hexColorStringBuffer, l_colorNode, l_whiteNode, l_blueIndex, jvforN69103, l_greenIndex, jvforN69111, l_redIndex, jvforN69119, jvforN69474, jvforN69482, jvforN69490, jvforN69845, jvforN69853, jvforN69861, jvforN70216, jvforN70224, jvforN70232
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, ColorsData_jcls():getInstance_0():f_NAME, e"RGB Colors In Hex" )
        l_blackNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, ColorData_jcls():getInstance_0():f_NAME, e"000000" )
        l_node:appendChild_1( l_blackNode )
        l_index := 0
        jvforN68329 := .T.
        DO WHILE IIF( jvforN68329, ( jvforN68329 := .F., .T. ), ( l_index := JR_I32( l_index + Self:f_delta ), .T. ) ) .AND. ( ( l_index < Self:f_MAX ) )
            l_hexColorStringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( l_index < Self:f_HEXRADIX )
                l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
            ENDIF
            l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_index, ::f_HEXRADIX ) )
            IF ( l_index < Self:f_HEXRADIX )
                l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
            ENDIF
            l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_index, ::f_HEXRADIX ) )
            IF ( l_index < Self:f_HEXRADIX )
                l_hexColorStringBuffer:append_1( Self:f_commonPhoneStrings:f_ZERO )
            ENDIF
            l_hexColorStringBuffer:append_1( Integer_jcls():toString_2( l_index, ::f_HEXRADIX ) )
            l_colorNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, ColorData_jcls():getInstance_0():f_NAME, l_hexColorStringBuffer:toString_0() )
            l_node:appendChild_1( l_colorNode )
        ENDDO
        l_whiteNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, ColorData_jcls():getInstance_0():f_NAME, e"FFFFFF" )
        l_node:appendChild_1( l_whiteNode )
        l_blueIndex := JR_IDiv( Self:f_MAX, 2 )
        jvforN69103 := .T.
        DO WHILE IIF( jvforN69103, ( jvforN69103 := .F., .T. ), ( l_blueIndex := JR_I32( l_blueIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_blueIndex < Self:f_MAX ) )
            l_greenIndex := 0
            jvforN69111 := .T.
            DO WHILE IIF( jvforN69111, ( jvforN69111 := .F., .T. ), ( l_greenIndex := JR_I32( l_greenIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_greenIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                l_redIndex := 0
                jvforN69119 := .T.
                DO WHILE IIF( jvforN69119, ( jvforN69119 := .F., .T. ), ( l_redIndex := JR_I32( l_redIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_redIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                    l_node:appendChild_1( ::getColorNode_4( l_document, l_redIndex, l_greenIndex, l_blueIndex ) )
                ENDDO
            ENDDO
        ENDDO
        l_redIndex := JR_IDiv( Self:f_MAX, 2 )
        jvforN69474 := .T.
        DO WHILE IIF( jvforN69474, ( jvforN69474 := .F., .T. ), ( l_redIndex := JR_I32( l_redIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_redIndex < Self:f_MAX ) )
            l_greenIndex := 0
            jvforN69482 := .T.
            DO WHILE IIF( jvforN69482, ( jvforN69482 := .F., .T. ), ( l_greenIndex := JR_I32( l_greenIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_greenIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                l_blueIndex := 0
                jvforN69490 := .T.
                DO WHILE IIF( jvforN69490, ( jvforN69490 := .F., .T. ), ( l_blueIndex := JR_I32( l_blueIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_blueIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                    l_node:appendChild_1( ::getColorNode_4( l_document, l_redIndex, l_greenIndex, l_blueIndex ) )
                ENDDO
            ENDDO
        ENDDO
        l_greenIndex := JR_IDiv( Self:f_MAX, 2 )
        jvforN69845 := .T.
        DO WHILE IIF( jvforN69845, ( jvforN69845 := .F., .T. ), ( l_greenIndex := JR_I32( l_greenIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_greenIndex < Self:f_MAX ) )
            l_redIndex := 0
            jvforN69853 := .T.
            DO WHILE IIF( jvforN69853, ( jvforN69853 := .F., .T. ), ( l_redIndex := JR_I32( l_redIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_redIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                l_blueIndex := 0
                jvforN69861 := .T.
                DO WHILE IIF( jvforN69861, ( jvforN69861 := .F., .T. ), ( l_blueIndex := JR_I32( l_blueIndex + Self:f_delta ), .T. ) ) .AND. ( ( l_blueIndex < JR_IDiv( Self:f_MAX, 2 ) ) )
                    l_node:appendChild_1( ::getColorNode_4( l_document, l_redIndex, l_greenIndex, l_blueIndex ) )
                ENDDO
            ENDDO
        ENDDO
        l_greenIndex := 0
        jvforN70216 := .T.
        DO WHILE IIF( jvforN70216, ( jvforN70216 := .F., .T. ), ( l_greenIndex := JR_I32( l_greenIndex + JR_I32( 2 * Self:f_delta ) ), .T. ) ) .AND. ( ( l_greenIndex < Self:f_MAX ) )
            l_redIndex := 0
            jvforN70224 := .T.
            DO WHILE IIF( jvforN70224, ( jvforN70224 := .F., .T. ), ( l_redIndex := JR_I32( l_redIndex + JR_I32( 2 * Self:f_delta ) ), .T. ) ) .AND. ( ( l_redIndex < Self:f_MAX ) )
                l_blueIndex := 0
                jvforN70232 := .T.
                DO WHILE IIF( jvforN70232, ( jvforN70232 := .F., .T. ), ( l_blueIndex := JR_I32( l_blueIndex + JR_I32( 2 * Self:f_delta ) ), .T. ) ) .AND. ( ( l_blueIndex < Self:f_MAX ) )
                    l_node:appendChild_1( ::getColorNode_4( l_document, l_redIndex, l_greenIndex, l_blueIndex ) )
                ENDDO
            ENDDO
        ENDDO
        RETURN l_node



