// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css
#include "hbclass.ch"

CREATE CLASS CssElementView INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_TITLE_5
   VAR f_DESCRIPTION_11
   VAR f_value
   VAR f_title_0
   VAR f_description_0
   VAR f_cssElementVector
   VAR f_cssPropertyVector
   METHOD initFields_CssElementView()
   METHOD jifaces()
   METHOD jinit_CssElementView_0()
   METHOD jinit_CssElementView_1(l_node)
   METHOD getValue_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS CssElementView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CssElementView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssElementView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssElementView_jstatics
   RETURN Self

METHOD initFields_CssElementView() CLASS CssElementView
   CssElementView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_TITLE_5 := e"title"
    ::f_DESCRIPTION_11 := e"description"
   RETURN Self

METHOD jifaces() CLASS CssElementView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CssElementView_0() CLASS CssElementView
   LOCAL l_stringUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CssElementView()
        Self:f_cssPropertyVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        Self:f_title_0 := l_stringUtil:f_EMPTY_STRING
        Self:f_description_0 := l_stringUtil:f_EMPTY_STRING
        Self:f_value := l_stringUtil:f_EMPTY_STRING
   RETURN Self

    
METHOD jinit_CssElementView_1(l_node) CLASS CssElementView
   LOCAL l_valueNode, l_titleValueNode, l_stringUtil, l_descriptionValueNode, l_cssElementStyleNodeVector, l_nodeList, jvcN71080, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_CssElementView()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_valueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_node:getChildNodes_0() )
            Self:f_value := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
            l_titleValueNode := DomSearchHelper_jcls():getNodeNoThrow_2( Self:f_TITLE_5, l_node:getChildNodes_0() )
            IF ( l_titleValueNode != NIL )
                Self:f_title_0 := DomNodeHelper_jcls():getTextNodeValue_1( l_titleValueNode )
            ELSE
                l_stringUtil := StringUtil_jcls():getInstance_0()
                Self:f_title_0 := l_stringUtil:f_EMPTY_STRING
            ENDIF
            l_descriptionValueNode := DomSearchHelper_jcls():getNodeNoThrow_2( Self:f_DESCRIPTION_11, l_node:getChildNodes_0() )
            IF ( l_descriptionValueNode != NIL )
                Self:f_description_0 := DomNodeHelper_jcls():getTextNodeValue_1( l_descriptionValueNode )
            ELSE
                Self:f_description_0 := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Value: " ):append_1( Self:f_value ):append_1( e"\nTitle: " ):append_1( Self:f_title_0 ):append_1( e"\nDescription: " ):append_1( Self:f_description_0 ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ENDIF
            l_cssElementStyleNodeVector := DomSearchHelper_jcls():getAllNodes_2( CssElementData_jcls():getInstance_0():f_NAME, l_node:getChildNodes_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Child Css Elements: " + JR_Str( l_cssElementStyleNodeVector:size_0() ) ), Self, e"CssElementView()" )
            ENDIF
            Self:f_cssElementVector := CssElementsValidationFactory_jcls():getInstance_1( l_cssElementStyleNodeVector )
            l_nodeList := l_node:getChildNodes_0()
            Self:f_cssPropertyVector := CssPropertiesValidationFactory_jcls():getInstance_1( l_nodeList )
        RECOVER USING jvcN71080
            IF ValType( jvcN71080 ) != "C"
                jvcN71080 := JR_Caught( jvcN71080 )
                IF JR_InstanceOf( jvcN71080, "Exception" )
                l_e := jvcN71080
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( e"Value: " ):append_1( Self:f_value ):append_1( e"\nTitle: " ):append_1( Self:f_title_0 ):append_1( e"\nDescription: " ):append_1( Self:f_description_0 ):toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"CssElementView" ) ) )
                ELSE
                    Break( jvcN71080 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD getValue_0() CLASS CssElementView
        RETURN Self:f_value

    
METHOD toHashMap_0() CLASS CssElementView
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( DomData_jcls():f_VALUE, Self:f_value )
        l_hashMap:put_2( Self:f_TITLE_5, Self:f_title_0 )
        l_hashMap:put_2( Self:f_DESCRIPTION_11, Self:f_description_0 )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS CssElementView
   LOCAL l_hashMap, l_node, l_size, l_index, jvforN73204, l_cssPropertyDomNodeInterface, l_size2, jvforN73446, l_cssElementDomNodeInterface
        l_hashMap := ::toHashMap_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"CssView HashMap: " + l_hashMap:toString_0() ), Self, e"toXmlNode" )
        ENDIF
        l_node := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, CssElementData_jcls():getInstance_0():f_NAME, l_hashMap )
        l_size := Self:f_cssPropertyVector:size_0()
        l_index := 0
        jvforN73204 := .T.
        DO WHILE IIF( jvforN73204, ( jvforN73204 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_cssPropertyDomNodeInterface := Self:f_cssPropertyVector:get_1( l_index )
            l_node:appendChild_1( l_cssPropertyDomNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        l_size2 := Self:f_cssElementVector:size_0()
        l_index := 0
        jvforN73446 := .T.
        DO WHILE IIF( jvforN73446, ( jvforN73446 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_cssElementDomNodeInterface := Self:f_cssElementVector:get_1( l_index )
            l_node:appendChild_1( l_cssElementDomNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node



