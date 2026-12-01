// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfig INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_ownerTransformInfoInterface
   VAR f_document
   VAR f_outputTypeName
   METHOD initFields_TransformInfoObjectConfig()
   METHOD jifaces()
   METHOD jinit_TransformInfoObjectConfig_1(l_transformInfoInterface)
   METHOD jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document)
   METHOD jinit_TransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type)
   METHOD createDocument_0()
   METHOD getTransformInfoInterface_0()
   METHOD toXmlDoc_0()
   METHOD setDocument_1(l_document)
   METHOD containsView_1(l_transformInfoInterface)
   METHOD getTemplateAttributes_0()
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getNodeVector_1(l_nodeName)
   METHOD getTransformDomNodes_1(l_nodeName)
   METHOD getTransforms_1(l_nodeName)
   METHOD getTransformsGroup_1(l_group)
   METHOD getTransformDomNodes_0()
   METHOD getTransforms_0()
   METHOD getGroupTransforms_0()
   METHOD getParentTransforms_0()
   METHOD getRootNode_0()
   METHOD setOutputTypeName_1(l_outputTypeName)
   METHOD getOutputTypeName_0()
   METHOD getInputOutputTypeName_0()
   METHOD getInputOutputTypeFile_0()
   METHOD getImportUriPath_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TransformInfoObjectConfig_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfig_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfig_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfig_jstatics
   RETURN Self

METHOD initFields_TransformInfoObjectConfig() CLASS TransformInfoObjectConfig
   TransformInfoObjectConfig_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoObjectConfig
   RETURN " TransformInfoObjectConfigInterface " + ::JObject:jifaces()

    
METHOD jinit_TransformInfoObjectConfig_1(l_transformInfoInterface) CLASS TransformInfoObjectConfig
   LOCAL l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectConfig()
        Self:f_ownerTransformInfoInterface := l_transformInfoInterface
        ::createDocument_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"TransformInfo: " )
            IF ( Self:f_ownerTransformInfoInterface != NIL )
                l_stringBuffer:append_1( Self:f_ownerTransformInfoInterface:getName_0() )
            ELSE
                l_stringBuffer:append_1( e"No Owner!?#@" )
            ENDIF
            l_stringBuffer:append_1( e"\nConstructed with document: " )
            l_stringBuffer:append_1( ::toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"Constructor(TransformInfoInterface)" )
        ENDIF
   RETURN Self

    
METHOD jinit_TransformInfoObjectConfig_2(l_transformInfoInterface, l_document) CLASS TransformInfoObjectConfig
   LOCAL l_node, l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectConfig()
        Self:f_ownerTransformInfoInterface := l_transformInfoInterface
        Self:f_document := l_document
        l_node := DomSearchHelper_jcls():getNodeNoThrow_2( OutputTypeData_jcls():getInstance_0():f_NAME, ::getRootNode_0():getChildNodes_0() )
        IF ( l_node != NIL )
            ::setOutputTypeName_1( DomNodeHelper_jcls():getTextNodeValue_1( l_node ) )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"TransformInfo: " )
            IF ( Self:f_ownerTransformInfoInterface != NIL )
                l_stringBuffer:append_1( Self:f_ownerTransformInfoInterface:getName_0() )
            ELSE
                l_stringBuffer:append_1( e"No Owner!?#@" )
            ENDIF
            l_stringBuffer:append_1( e"\nConstructed with document: " )
            l_stringBuffer:append_1( ::toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"Constructor(TransformInfoInterface, Document)" )
        ENDIF
   RETURN Self

    
METHOD jinit_TransformInfoObjectConfig_3(l_transformInfoInterface, l_name, l_type) CLASS TransformInfoObjectConfig
   LOCAL l_configNameAttr, l_objectConfigNode, l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectConfig()
        Self:f_ownerTransformInfoInterface := l_transformInfoInterface
        ::createDocument_0()
        l_configNameAttr := Self:f_document:createAttribute_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME )
        l_configNameAttr:setValue_1( l_name )
        l_objectConfigNode := Self:f_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )
        l_objectConfigNode:appendChild_1( l_configNameAttr )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"TransformInfo: " )
            IF ( Self:f_ownerTransformInfoInterface != NIL )
                l_stringBuffer:append_1( Self:f_ownerTransformInfoInterface:getName_0() )
            ELSE
                l_stringBuffer:append_1( e"No Owner!?#@" )
            ENDIF
            l_stringBuffer:append_1( e"\nConstructed with document: " )
            l_stringBuffer:append_1( ::toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"Constructor(TransformInfoInterface, name, type)" )
        ENDIF
   RETURN Self

    
METHOD createDocument_0() CLASS TransformInfoObjectConfig
   LOCAL l_objectConfigNode
        Self:f_document := DomDocumentHelper_jcls():create_0()
        l_objectConfigNode := Self:f_document:createElement_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME )
        Self:f_document:appendChild_1( l_objectConfigNode )
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS TransformInfoObjectConfig
        RETURN Self:f_ownerTransformInfoInterface

    
METHOD toXmlDoc_0() CLASS TransformInfoObjectConfig
        RETURN Self:f_document

    
METHOD setDocument_1(l_document) CLASS TransformInfoObjectConfig
        Self:f_document := l_document
    RETURN NIL

    
METHOD containsView_1(l_transformInfoInterface) CLASS TransformInfoObjectConfig
   LOCAL l_objectConfigNode, l_viewNodeList, l_numberOfViews, l_index, jvforN73176, l_viewNode, l_viewAttributes, l_attrNode
        l_objectConfigNode := Self:f_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )
        l_viewNodeList := l_objectConfigNode:getChildNodes_0()
        l_numberOfViews := l_viewNodeList:getLength_0()
        l_index := 0
        jvforN73176 := .T.
        DO WHILE IIF( jvforN73176, ( jvforN73176 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfViews ) )
            l_viewNode := l_viewNodeList:item_1( l_index )
            l_viewAttributes := l_viewNode:getAttributes_0()
            l_attrNode := l_viewAttributes:getNamedItem_1( TransformInfoData_jcls():getInstance_0():f_NAME )
            IF ( l_transformInfoInterface:getName_0():compareTo_1( l_attrNode:getValue_0() ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getTemplateAttributes_0() CLASS TransformInfoObjectConfig
   LOCAL l_componentNode
        l_componentNode := Self:f_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )
        RETURN l_componentNode:getAttributes_0()

    
METHOD getName_0() CLASS TransformInfoObjectConfig
   LOCAL l_attrNode
        l_attrNode := ::getTemplateAttributes_0():getNamedItem_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME )
        RETURN l_attrNode:getValue_0()

    
METHOD setName_1(l_name) CLASS TransformInfoObjectConfig
   LOCAL l_attrNode
        l_attrNode := ::getTemplateAttributes_0():getNamedItem_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME )
        l_attrNode:setValue_1( l_name )
    RETURN NIL

    
METHOD getNodeVector_1(l_nodeName) CLASS TransformInfoObjectConfig
   LOCAL l_componentsNodeList, l_viewNodeVector, l_numberOfViews, l_stringBuffer
        l_componentsNodeList := Self:f_document:getElementsByTagName_1( l_nodeName )
        IF ( ( l_componentsNodeList != NIL ) .AND. ( l_componentsNodeList:getLength_0() > 0 ) )
            l_viewNodeVector := DomSearchHelper_jcls():getAllNodes_2( TransformInfoData_jcls():getInstance_0():f_NAME, l_componentsNodeList:item_1( 0 ):getChildNodes_0() )
            l_numberOfViews := l_viewNodeVector:size_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Number Of " )
                l_stringBuffer:append_1( l_nodeName )
                l_stringBuffer:append_1( e" Nodes: " )
                l_stringBuffer:appendint_1( l_numberOfViews )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getNodeVector(nodename)" )
            ENDIF
            RETURN l_viewNodeVector
        ENDIF
        RETURN BasicArrayListD():jinit_BasicArrayListD_0()

    
METHOD getTransformDomNodes_1(l_nodeName) CLASS TransformInfoObjectConfig
   LOCAL l_viewVector, l_viewNodeVector, l_size, l_index, jvforN74773, l_viewNode
        l_viewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_viewNodeVector := ::getNodeVector_1( l_nodeName )
        l_size := l_viewNodeVector:size_0()
        l_index := 0
        jvforN74773 := .T.
        DO WHILE IIF( jvforN74773, ( jvforN74773 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_viewNode := l_viewNodeVector:get_1( l_index )
            l_viewVector:add_1( TransformInfoDomNode():jinit_TransformInfoDomNode_1( l_viewNode ) )
        ENDDO
        RETURN l_viewVector

    
METHOD getTransforms_1(l_nodeName) CLASS TransformInfoObjectConfig
   LOCAL l_viewVector, l_viewNodeVector, l_size, l_index, jvforN75171, l_viewNode
        l_viewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_viewNodeVector := ::getNodeVector_1( l_nodeName )
        l_size := l_viewNodeVector:size_0()
        l_index := 0
        jvforN75171 := .T.
        DO WHILE IIF( jvforN75171, ( jvforN75171 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_viewNode := l_viewNodeVector:get_1( l_index )
            l_viewVector:add_1( TransformInfoDomNode():jinit_TransformInfoDomNode_1( l_viewNode ):getTransformInfoInterface_0() )
        ENDDO
        RETURN l_viewVector

    
METHOD getTransformsGroup_1(l_group) CLASS TransformInfoObjectConfig
   LOCAL l_viewVector, l_componentsNodeList, l_componentsNode, l_length, l_index, jvforN76025, l_node, l_attributes, l_attrNode, l_value, l_viewNodeVector, l_numberOfViews, l_size, jvforN76663, l_viewNode
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Started: " + l_group ), Self, e"getTransformsGroup()" )
        ENDIF
        l_viewVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_GROUP := TransformInfosData_jcls():getInstance_0():f_GROUP
        l_componentsNodeList := Self:f_document:getElementsByTagName_1( l_GROUP )
        IF ( ( l_componentsNodeList != NIL ) .AND. ( l_componentsNodeList:getLength_0() > 0 ) )
            l_componentsNode := l_componentsNodeList:item_1( 0 )
            l_length := l_componentsNodeList:getLength_0()
            l_index := 0
            jvforN76025 := .T.
            DO WHILE IIF( jvforN76025, ( jvforN76025 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_length ) )
                l_node := l_componentsNodeList:item_1( l_index )
                l_attributes := l_node:getAttributes_0()
                l_attrNode := l_attributes:getNamedItem_1( l_GROUP )
                l_value := l_attrNode:getValue_0()
                IF ( l_value:compareTo_1( l_group ) == 0 )
                    l_componentsNode := l_node
                    EXIT
                ENDIF
            ENDDO
            l_viewNodeVector := DomSearchHelper_jcls():getAllNodes_2( TransformInfoData_jcls():getInstance_0():f_NAME, l_componentsNode:getChildNodes_0() )
            l_numberOfViews := l_viewNodeVector:size_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Number Of Nodes: " + JR_Str( l_numberOfViews ) ), Self, e"getTransformsGroup()" )
            ENDIF
            l_size := l_viewNodeVector:size_0()
            l_index := 0
            jvforN76663 := .T.
            DO WHILE IIF( jvforN76663, ( jvforN76663 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_viewNode := l_viewNodeVector:get_1( l_index )
                l_viewVector:add_1( TransformInfoDomNode():jinit_TransformInfoDomNode_1( l_viewNode ) )
            ENDDO
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                IF ( l_componentsNodeList == NIL )
                    Self:f_logUtil:putF_3( e"Number Of Nodes: NULL", Self, e"getTransformsGroup()" )
                ELSE
                    Self:f_logUtil:putF_3( e"Number Of Nodes: 0", Self, e"getTransformsGroup()" )
                ENDIF
            ENDIF
        ENDIF
        RETURN l_viewVector

    
METHOD getTransformDomNodes_0() CLASS TransformInfoObjectConfig
        RETURN ::getTransformDomNodes_1( TransformInfosData_jcls():getInstance_0():f_GROUP )

    
METHOD getTransforms_0() CLASS TransformInfoObjectConfig
        RETURN ::getTransforms_1( TransformInfosData_jcls():getInstance_0():f_NAME )

    
METHOD getGroupTransforms_0() CLASS TransformInfoObjectConfig
        RETURN ::getTransforms_1( TransformInfosData_jcls():getInstance_0():f_GROUP )

    
METHOD getParentTransforms_0() CLASS TransformInfoObjectConfig
        RETURN ::getTransforms_1( TransformInfoData_jcls():getInstance_0():f_PARENT )

    
METHOD getRootNode_0() CLASS TransformInfoObjectConfig
        RETURN Self:f_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )

    
METHOD setOutputTypeName_1(l_outputTypeName) CLASS TransformInfoObjectConfig
        Self:f_outputTypeName := l_outputTypeName
    RETURN NIL

    
METHOD getOutputTypeName_0() CLASS TransformInfoObjectConfig
        RETURN Self:f_outputTypeName

    
METHOD getInputOutputTypeName_0() CLASS TransformInfoObjectConfig
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNode_2( InputOutputTypeData_jcls():getInstance_0():f_NAME, ::getRootNode_0():getChildNodes_0() )
        RETURN DomNodeHelper_jcls():getTextNodeValue_1( l_node )

    
METHOD getInputOutputTypeFile_0() CLASS TransformInfoObjectConfig
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNode_2( InputOutputTypeData_jcls():getInstance_0():f_FILE, ::getRootNode_0():getChildNodes_0() )
        RETURN DomNodeHelper_jcls():getTextNodeValue_1( l_node )

    
METHOD getImportUriPath_0() CLASS TransformInfoObjectConfig
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNode_2( XslData_jcls():getInstance_0():f_ROOT_IMPORT_URI, ::getRootNode_0():getChildNodes_0() )
        RETURN DomNodeHelper_jcls():getTextNodeValue_1( l_node )

    
METHOD toString_0() CLASS TransformInfoObjectConfig
   LOCAL jvrv, jvx := "", jvcN77975, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_document != NIL )
                jvrv := XmlDocumentHelper_jcls():toString_1( Self:f_document )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN77975
            IF ValType( jvcN77975 ) != "C"
                jvcN77975 := JR_Caught( jvcN77975 )
                IF JR_InstanceOf( jvcN77975, "Exception" )
                l_e := jvcN77975
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:putF_3( e"DOM Document error", Self, Self:f_commonStrings:f_TOSTRING )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN77975 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



