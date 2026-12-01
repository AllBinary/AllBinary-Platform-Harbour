// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style
#include "hbclass.ch"

CREATE CLASS StylesValidationFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StylesValidationFactory()
   METHOD jinit_StylesValidationFactory_0()
   METHOD getInstance_1(l_document)
ENDCLASS

CREATE CLASS StylesValidationFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

FUNCTION StylesValidationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StylesValidationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StylesValidationFactory_jstatics
    ::f_instance := StylesValidationFactory():jinit_StylesValidationFactory_0()
   RETURN Self

METHOD initFields_StylesValidationFactory() CLASS StylesValidationFactory
   StylesValidationFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StylesValidationFactory_jstatics
        RETURN StylesValidationFactory_jcls():f_instance

    
METHOD jinit_StylesValidationFactory_0() CLASS StylesValidationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StylesValidationFactory()
   RETURN Self

    
METHOD getInstance_1(l_document) CLASS StylesValidationFactory
   LOCAL l_commonStrings, l_nodeList, l_index, jvforN70101, l_stylesNode, l_styleNodeList, l_styleNodesIndex, jvforN70385, l_styleNode, l_cssElementStyleNodeList
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_nodeList := l_document:getElementsByTagName_1( StylesData_jcls():getInstance_0():f_NAME )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Style Present: " + XmlDocumentHelper_jcls():toString_1( l_document ) ), Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Styles Present: " + JR_Str( l_nodeList:getLength_0() ) ), Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        l_index := 0
        jvforN70101 := .T.
        DO WHILE IIF( jvforN70101, ( jvforN70101 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_stylesNode := l_nodeList:item_1( l_index )
            l_styleNodeList := DomSearchHelper_jcls():getAllNodes_2( StyleData_jcls():getInstance_0():f_NAME, l_stylesNode:getChildNodes_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Number Of Style Nodes Present: " + JR_Str( l_styleNodeList:size_0() ) ), Self, l_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_styleNodesIndex := 0
            jvforN70385 := .T.
            DO WHILE IIF( jvforN70385, ( jvforN70385 := .F., .T. ), ( l_styleNodesIndex++, .T. ) ) .AND. ( ( l_styleNodesIndex < l_styleNodeList:size_0() ) )
                l_styleNode := l_styleNodeList:get_1( l_styleNodesIndex )
                l_cssElementStyleNodeList := DomSearchHelper_jcls():getAllNodes_2( CssElementData_jcls():getInstance_0():f_NAME, l_styleNode:getChildNodes_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( ( e"Number Of Element Nodes Present: " + JR_Str( l_cssElementStyleNodeList:size_0() ) ), Self, l_commonStrings:f_GET_INSTANCE )
                ENDIF
                RETURN CssElementsValidationFactory_jcls():getInstance_1( l_cssElementStyleNodeList )
            ENDDO
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( e"No Style Present", Self, l_commonStrings:f_GET_INSTANCE )
        ENDIF
        RETURN BasicArrayListD():jinit_BasicArrayListD_0()

    
METHOD getInstance_1(l_hashMap) CLASS StylesValidationFactory_jstatics
   LOCAL l_stylesDocument
        l_stylesDocument := l_hashMap:get_1( NameSpaceRequestParamData_jcls():f_DOCUMENT )
        RETURN StylesValidationFactory_jcls():getInstance_0():getInstance_1( l_stylesDocument )



