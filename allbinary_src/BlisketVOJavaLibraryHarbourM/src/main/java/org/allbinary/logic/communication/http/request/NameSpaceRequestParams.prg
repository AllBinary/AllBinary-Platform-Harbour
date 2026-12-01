// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS NameSpaceRequestParams INHERIT RequestParams
   VAR f_logUtil
   METHOD initFields_NameSpaceRequestParams()
   METHOD jinit_NameSpaceRequestParams_0()
   MESSAGE jinit_NameSpaceRequestParams_1_H_3dc5fe881b METHOD jm1(l_httpServletRequest)
   MESSAGE jinit_NameSpaceRequestParams_1_PageContext METHOD jm2(l_pageContext)
   METHOD createPackageNode_3(l_document, l_packageName, l_packagePropertiesHashMap)
   METHOD createPackageMultiNode_4(l_document, l_nameSpaceRequestParam, l_packageName, l_packagePropertiesHashMap)
   METHOD getRootNode_3(l_rootElementPackage, l_packagePropertiesHashMap, l_document)
   METHOD addNewProperties_3(l_document, l_node, l_nextPackagePropertiesHashMap)
   METHOD isElementValueTextNodeEqual_2(l_nextPackagePropertiesHashMap, l_node)
   METHOD isElementValueTextNodeUnique_2(l_nextPackagePropertiesHashMap, l_elementNodeVector)
   METHOD addChildren_3(l_document, l_rootNode, l_nameSpaceRequestParam)
   METHOD addNameSpace_3(l_key, l_value, l_document)
   METHOD toHashMap_0()
   METHOD jinit_NameSpaceRequestParams_1(a1)
ENDCLASS

CREATE CLASS NameSpaceRequestParams_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NameSpaceRequestParams_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NameSpaceRequestParams_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NameSpaceRequestParams_jstatics
   RETURN Self

METHOD initFields_NameSpaceRequestParams() CLASS NameSpaceRequestParams
   NameSpaceRequestParams_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_NameSpaceRequestParams_0() CLASS NameSpaceRequestParams
        ::RequestParams:jinit_RequestParams_0(  )
        ::initFields_NameSpaceRequestParams()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( e"Constructing empty", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD jm1(l_httpServletRequest) CLASS NameSpaceRequestParams
        ::RequestParams:jinit_RequestParams_1( l_httpServletRequest )
        ::initFields_NameSpaceRequestParams()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( e"Constructing from HttpServletRequest", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD jm2(l_pageContext) CLASS NameSpaceRequestParams
        ::RequestParams:jinit_RequestParams_1( l_pageContext )
        ::initFields_NameSpaceRequestParams()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( e"Constructing from PageContext", Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD createPackageNode_3(l_document, l_packageName, l_packagePropertiesHashMap) CLASS NameSpaceRequestParams
   LOCAL l_node, l_propertyKeySet, l_propertyKeySetArray, l_size, l_index, jvforN71683, l_propertyName, l_propertyValue, l_propertyNode
        l_node := l_document:createElement_1( l_packageName )
        l_propertyKeySet := l_packagePropertiesHashMap:keySet_0()
        l_propertyKeySetArray := l_propertyKeySet:toArray_0()
        l_size := Len( l_propertyKeySetArray )
        l_index := 0
        jvforN71683 := .T.
        DO WHILE IIF( jvforN71683, ( jvforN71683 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_propertyName := l_propertyKeySetArray[ l_index + 1 ]
            l_propertyValue := l_packagePropertiesHashMap:get_1( l_propertyName )
            l_propertyNode := ModDomHelper_jcls():createTextNode_3( l_document, l_propertyName, l_propertyValue )
            l_node:appendChild_1( l_propertyNode )
        ENDDO
        RETURN l_node

    
METHOD createPackageMultiNode_4(l_document, l_nameSpaceRequestParam, l_packageName, l_packagePropertiesHashMap) CLASS NameSpaceRequestParams
   LOCAL l_beginIndex, l_indexValue, l_multiElementPackage, l_selectedValue, l_propertyValue, l_nextNode, l_indexNode
        l_beginIndex := l_packageName:indexOf_1( JR_CharString( 91 ) )
        l_indexValue := l_packageName:substring_2( JR_I32( l_beginIndex + 1 ), JR_I32( l_packageName:length_0() - 1 ) )
        l_multiElementPackage := l_packageName:substring_2( 0, l_beginIndex )
        l_selectedValue := l_nameSpaceRequestParam:getValue_0()
        l_propertyValue := l_packagePropertiesHashMap:get_1( DomData_jcls():f_VALUE )
        IF ( l_propertyValue:compareTo_1( NameSpaceRequestParamData_jcls():f_VALUE ) != 0 )
            l_selectedValue := l_propertyValue
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( ( ( ( ( e"\nAppending Multinode Element: " + l_multiElementPackage ) + e"[" ) + l_indexValue ) + e"] " ) + l_selectedValue ), Self, e"createPackageMultiNode" )
        ENDIF
        l_nextNode := ModDomHelper_jcls():createNameValueNodes_3( l_document, l_multiElementPackage, l_selectedValue )
        l_indexNode := ModDomHelper_jcls():createTextNode_3( l_document, DomData_jcls():f_INDEX, l_indexValue )
        l_nextNode:appendChild_1( l_indexNode )
        RETURN l_nextNode

    
METHOD getRootNode_3(l_rootElementPackage, l_packagePropertiesHashMap, l_document) CLASS NameSpaceRequestParams
   LOCAL l_rootNode, l_node
        l_rootNode := DomSearchHelper_jcls():getNodeNoThrow_2( l_rootElementPackage, l_document:getChildNodes_0() )
        IF ( l_rootNode == NIL )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( ( ( ( ( e"\nAppending Document Root: " + e"\nElementName: " ) + l_rootElementPackage ) + e"\nProperties: " ) + l_packagePropertiesHashMap:toString_0() ), Self, e"getRootNode" )
            ENDIF
            l_node := ::createPackageNode_3( l_document, l_rootElementPackage, l_packagePropertiesHashMap )
            l_document:appendChild_1( l_node )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( ( e"\nAppended Document Created: " + XmlDocumentHelper_jcls():toString_1( l_document ) ), Self, e"getRootNode" )
            ENDIF
            RETURN l_node
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( e"\nUsing Existing Root Node", Self, e"getRootNode" )
            ENDIF
            RETURN l_rootNode
        ENDIF
    RETURN NIL

    
METHOD addNewProperties_3(l_document, l_node, l_nextPackagePropertiesHashMap) CLASS NameSpaceRequestParams
   LOCAL l_propertyNameSet, l_propertyNameSetArray, l_size, l_index, jvforN74007, l_nextPropertyName, l_propertyValue, l_valueNode, l_existingElementNodeTextNodeValue, l_newPropertyNode
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"\nAdding Any New Properties: " ):append_1( l_nextPackagePropertiesHashMap:toString_0() ):append_1( e"\nto node: " ):append_1( l_node:getNodeName_0() ):toString_0(), Self, e"addNewProperties" )
        ENDIF
        l_propertyNameSet := l_nextPackagePropertiesHashMap:keySet_0()
        l_propertyNameSetArray := l_propertyNameSet:toArray_0()
        l_size := Len( l_propertyNameSetArray )
        l_index := 0
        jvforN74007 := .T.
        DO WHILE IIF( jvforN74007, ( jvforN74007 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextPropertyName := l_propertyNameSetArray[ l_index + 1 ]
            l_propertyValue := StringUtil_jcls():getInstance_0():getNonNull_1( l_nextPackagePropertiesHashMap:get_1( l_nextPropertyName ) )
            l_valueNode := DomSearchHelper_jcls():getNodeNoThrow_2( l_nextPropertyName, l_node:getChildNodes_0() )
            IF ( l_valueNode != NIL )
                l_existingElementNodeTextNodeValue := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( ( ( ( ( ( ( ( e"\nIf property: \"" + l_nextPropertyName ) + e" is the same as:\n" ) + e"Node: " ) + JR_Str( l_node:getNodeName_0() ) ) + e" then: " ) + l_propertyValue ) + e"==" ) + l_existingElementNodeTextNodeValue ), Self, e"addNewProperties" )
                ENDIF
                IF ( l_propertyValue:compareTo_1( l_existingElementNodeTextNodeValue ) != 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                        Self:f_logUtil:putF_3( e"At least one Property from NameSpaceRequest Package was different from Node", Self, e"addNewProperties" )
                    ENDIF
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Property Modifications Should Not Occur" ) ) )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( ( ( e"Adding a new Property: " + l_nextPropertyName ) + e"=" ) + l_propertyValue ), Self, e"addNewProperties" )
                ENDIF
                l_newPropertyNode := ModDomHelper_jcls():createTextNode_3( l_document, l_nextPropertyName, l_propertyValue )
                l_node:appendChild_1( l_newPropertyNode )
            ENDIF
        ENDDO
        RETURN l_node

    
METHOD isElementValueTextNodeEqual_2(l_nextPackagePropertiesHashMap, l_node) CLASS NameSpaceRequestParams
   LOCAL l_propertyValue, l_valueNode, l_existingElementNodeTextNodeValue
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( ( ( e"\nComparing the value property in: " + l_nextPackagePropertiesHashMap:toString_0() ) + e"\nto node child leaves of node: " ) + JR_Str( l_node:getNodeName_0() ) ), Self, e"isElementValueTextNodeEqual" )
        ENDIF
        l_propertyValue := l_nextPackagePropertiesHashMap:get_1( DomData_jcls():f_VALUE )
        l_valueNode := DomSearchHelper_jcls():getNodeNoThrow_2( DomData_jcls():f_VALUE, l_node:getChildNodes_0() )
        IF ( l_valueNode != NIL )
            l_existingElementNodeTextNodeValue := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
            IF ( l_propertyValue:compareTo_1( l_existingElementNodeTextNodeValue ) == 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( e"Value Node is the same", Self, e"isElementValueTextNodeEqual" )
                ENDIF
                RETURN .T.
            ENDIF
        ELSE
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD isElementValueTextNodeUnique_2(l_nextPackagePropertiesHashMap, l_elementNodeVector) CLASS NameSpaceRequestParams
   LOCAL l_size, l_index, jvforN75936, l_existingElementNode
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( ( e"\nComparing Properties of: " + JR_Str( l_elementNodeVector:size_0() ) ) + e" Nodes" ), Self, e"isElementValueTextNodeUnique" )
        ENDIF
        l_size := l_elementNodeVector:size_0()
        l_index := 0
        jvforN75936 := .T.
        DO WHILE IIF( jvforN75936, ( jvforN75936 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_existingElementNode := l_elementNodeVector:get_1( l_index )
            IF ::isElementValueTextNodeEqual_2( l_nextPackagePropertiesHashMap, l_existingElementNode )
                RETURN l_index
            ENDIF
        ENDDO
        RETURN JR_I32( - ( 1 ) )

    
METHOD addChildren_3(l_document, l_rootNode, l_nameSpaceRequestParam) CLASS NameSpaceRequestParams
   LOCAL l_node, l_packageVector, l_size, l_index, jvforN76356, l_nextPackageName, l_nextPackagePropertiesHashMap, l_elementNodeVector, l_isElementValueTextNodeUniqueIndex, l_nextNode, l_nodeNameDuplicateNode
        l_node := l_rootNode
        l_packageVector := l_nameSpaceRequestParam:getPackages_0()
        l_size := l_packageVector:size_0()
        l_index := 1
        jvforN76356 := .T.
        DO WHILE IIF( jvforN76356, ( jvforN76356 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextPackageName := l_packageVector:get_1( l_index )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"\nTrying to Add Child to Node: " ):append_1( l_node:getNodeName_0() ):append_1( e"\nwith new PackageName: " ):append_1( l_nextPackageName ):toString_0(), Self, e"addChildren" )
            ENDIF
            l_nextPackagePropertiesHashMap := l_nameSpaceRequestParam:getPackageProperties_1( l_index )
            l_elementNodeVector := DomSearchHelper_jcls():getAllNodesNoThrow_2( l_nextPackageName, l_node:getChildNodes_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( ( ( e"\nDocument Contains " + JR_Str( l_elementNodeVector:size_0() ) ) + e" Node(s) With Same Name" ), Self, e"addChildren" )
            ENDIF
            l_isElementValueTextNodeUniqueIndex := ::isElementValueTextNodeUnique_2( l_nextPackagePropertiesHashMap, l_elementNodeVector )
            IF ( (( ( l_elementNodeVector:size_0() == 0 ) .OR. ( l_isElementValueTextNodeUniqueIndex == JR_I32( - ( 1 ) ) ) )) .AND. ( ! l_nextPackageName:endsWith_1( CommonSeps_jcls():getInstance_0():f_BRACKET_CLOSE ) ) )
                l_nextNode := ::createPackageNode_3( l_document, l_nextPackageName, l_nextPackagePropertiesHashMap )
                l_node:appendChild_1( l_nextNode )
                l_node := l_nextNode
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( e"\nAppended Package: " + JR_Str( l_node:getNodeName_0() ) ), Self, e"addChildren" )
                    Self:f_logUtil:putF_3( ( e"\nAppended Document Created: " + XmlDocumentHelper_jcls():toString_1( l_document ) ), Self, e"addChildren" )
                ENDIF
            ELSEIF l_nextPackageName:endsWith_1( CommonSeps_jcls():getInstance_0():f_BRACKET_CLOSE )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( e"Package is MultiNode: just append", Self, e"addChildren" )
                ENDIF
                l_nextNode := ::createPackageMultiNode_4( l_document, l_nameSpaceRequestParam, l_nextPackageName, l_nextPackagePropertiesHashMap )
                l_node:appendChild_1( l_nextNode )
                l_node := l_nextNode
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( e"\nAppended Multinode Element: " + XmlDocumentHelper_jcls():toString_1( l_document ) ), Self, e"addChildren" )
                ENDIF
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( e"Value Node already exists: Now compare (properties to leaf nodes)", Self, e"addChildren" )
                ENDIF
                l_nodeNameDuplicateNode := l_elementNodeVector:get_1( l_isElementValueTextNodeUniqueIndex )
                l_node := ::addNewProperties_3( l_document, l_nodeNameDuplicateNode, l_nextPackagePropertiesHashMap )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( e"\nDuplicate Node Found: Moving to next child ^", Self, e"addChildre" )
                ENDIF
            ENDIF
        ENDDO
        RETURN l_document

    
METHOD addNameSpace_3(l_key, l_value, l_document) CLASS NameSpaceRequestParams
   LOCAL l_nameSpaceRequestParam, l_packageVector, l_size, l_index, jvforN78638, l_packageName, l_packagePropertiesHashMap, l_rootNode
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"NameSpace key: " ):append_1( l_key ):append_1( e" Value: " ):append_1( l_value ):toString_0(), Self, e"addNameSpace" )
        ENDIF
        l_nameSpaceRequestParam := NameSpaceRequestParam():jinit_NameSpaceRequestParam_2( l_key, l_value )
        l_packageVector := l_nameSpaceRequestParam:getPackages_0()
        l_size := l_packageVector:size_0()
        l_index := 0
        jvforN78638 := .T.
        DO WHILE IIF( jvforN78638, ( jvforN78638 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_packageName := l_packageVector:get_1( l_index )
            l_packagePropertiesHashMap := l_nameSpaceRequestParam:getPackageProperties_1( l_packageVector:indexOf_1( l_packageName ) )
            l_rootNode := ::getRootNode_3( l_packageName, l_packagePropertiesHashMap, l_document )
            IF ( l_index < JR_I32( l_size - 1 ) )
                RETURN ::addChildren_3( l_document, l_rootNode, l_nameSpaceRequestParam )
            ENDIF
        ENDDO
        RETURN l_document

    
METHOD toHashMap_0() CLASS NameSpaceRequestParams
   LOCAL l_document, l_hashMap, l_keys, l_keyArray, l_keySize, l_i, jvforN79498, l_key, l_anyType, l_className, l_value, l_values
        l_document := DomDocumentHelper_jcls():create_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keys := ::getMap_0():keySet_0()
        l_keyArray := l_keys:toArray_0()
        l_keySize := Len( l_keyArray )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( e"NameSpace Request Size: " + JR_Str( l_keys:size_0() ) ), Self, e"toHashMap" )
        ENDIF
        l_i := 0
        jvforN79498 := .T.
        DO WHILE IIF( jvforN79498, ( jvforN79498 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_keySize ) )
            l_key := l_keyArray[ l_i + 1 ]
            l_anyType := ::getMap_0():get_1( l_key )
            l_className := JR_GetClass( l_anyType ):getName_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( ( e"Request Param Class: " + l_className ), Self, e"toHashMap" )
            ENDIF
            IF JR_InstanceOf( ::getMap_0():get_1( l_key ), "String" )
                l_value := ::getMap_0():get_1( l_key )
                IF ( l_key:indexOf_1( NameSpaceRequestParamData_jcls():f_NAME ) < 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                        Self:f_logUtil:putF_3( ( ( ( e"Not NameSpace key: " + l_key ) + e" Value: " ) + l_value ), Self, e"toHashMap()" )
                    ENDIF
                    l_hashMap:put_2( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_value ) )
                ELSE
                    l_document := ::addNameSpace_3( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_value ), l_document )
                ENDIF
            ELSEIF JR_InstanceOf( ::getMap_0():get_1( l_key ), "Array" )
                l_values := ::getMap_0():get_1( l_key )
                IF ( l_key:indexOf_1( NameSpaceRequestParamData_jcls():f_NAME ) < 0 )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                        Self:f_logUtil:putF_3( ( ( ( e"Not NameSpace key: " + l_key ) + e" Value: " ) + l_values[ 1 ] ), Self, e"toHashMap()" )
                    ENDIF
                    l_hashMap:put_2( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_values[ 1 ] ) )
                ELSE
                    l_document := ::addNameSpace_3( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_values[ 1 ] ), l_document )
                ENDIF
            ENDIF
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            Self:f_logUtil:putF_3( ( ( ( ( ( e"NameSpaceRequestParams: " + ::getMap_0():toString_0() ) + e"\ntoHashMap(): " ) + l_hashMap:toString_0() ) + e"\nDocument Created: " ) + XmlDocumentHelper_jcls():toString_1( l_document ) ), Self, e"toHashMap()" )
        ENDIF
        l_hashMap:put_2( NameSpaceRequestParamData_jcls():f_DOCUMENT, l_document )
        RETURN l_hashMap


METHOD jinit_NameSpaceRequestParams_1(a1) CLASS NameSpaceRequestParams
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_NameSpaceRequestParams_1_H_3dc5fe881b(a1)
    ENDIF
    IF JR_IsA(a1, "PageContext")
        RETURN ::jinit_NameSpaceRequestParams_1_PageContext(a1)
    ENDIF
    RETURN ::jinit_NameSpaceRequestParams_1_H_3dc5fe881b(a1)


