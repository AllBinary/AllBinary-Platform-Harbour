// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoDomNode INHERIT JObject
   VAR f_logUtil
   VAR f_transformInfoInterface
   VAR f_mappedName
   METHOD initFields_TransformInfoDomNode()
   METHOD jinit_TransformInfoDomNode_1_Node(l_node)
   MESSAGE jinit_TransformInfoDomNode_1_Tra_a857fa54b8 METHOD jm1(l_transformInfoInterface)
   MESSAGE jinit_TransformInfoDomNode_2_Tra_0b71ea7dd9 METHOD jm2(l_transformInfoInterface, l_mappedName)
   METHOD jinit_TransformInfoDomNode_2_String_String(l_name, l_mappedName)
   METHOD getTransformInfoInterface_0()
   METHOD getMappedName_0()
   METHOD getReplaceKey_0()
   METHOD jinit_TransformInfoDomNode_1(a1)
   METHOD jinit_TransformInfoDomNode_2(a1, a2)
ENDCLASS

CREATE CLASS TransformInfoDomNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoDomNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoDomNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoDomNode_jstatics
   RETURN Self

METHOD initFields_TransformInfoDomNode() CLASS TransformInfoDomNode
   TransformInfoDomNode_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoDomNode_1_Node(l_node) CLASS TransformInfoDomNode
   LOCAL l_transformInfoData, l_attributes, l_attrNode, l_name, l_nodeList, l_stringBuffer, l_objectFileNameNode, l_objectFileName, l_objectConfigFileNameNode, l_objectConfigFileName, l_templateFileNameNode, l_templateFileName, l_dataFileNameNode, l_dataFileName, l_templateAttrNode
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoDomNode()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Constructing TransformInfo From TransformInfoDomNode: " + JR_Str( l_node:getNodeName_0() ) ), Self, e"TransformInfoDomNode(Node node)" )
        ENDIF
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_attributes := l_node:getAttributes_0()
        l_attrNode := l_attributes:getNamedItem_1( l_transformInfoData:f_NAME )
        l_name := l_attrNode:getValue_0()
        l_nodeList := l_node:getChildNodes_0()
        IF ( l_nodeList:getLength_0() > 1 )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Constructing Complete TransformInfo Node For: " )
                l_stringBuffer:append_1( l_name )
                l_stringBuffer:append_1( e" with " )
                l_stringBuffer:appendint_1( JR_D2I( l_nodeList:getLength_0() ) )
                l_stringBuffer:append_1( e" children" )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"TransformInfoObjectConfigComponent(Node node)" )
            ENDIF
            l_objectFileNameNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_OBJECTFILENAME, l_nodeList )
            l_objectFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_objectFileNameNode )
            l_objectConfigFileNameNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_OBJECTCONFIGFILENAME, l_nodeList )
            l_objectConfigFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_objectConfigFileNameNode )
            l_templateFileNameNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_TEMPLATEFILENAME, l_nodeList )
            l_templateFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_templateFileNameNode )
            l_dataFileNameNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_DATAFILENAME, l_nodeList )
            l_dataFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_dataFileNameNode )
            Self:f_transformInfoInterface := TransformInfo():jinit_TransformInfo_5( l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName )
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Constructing Partial TransformInfo Node For: " )
                l_stringBuffer:append_1( l_name )
                l_stringBuffer:append_1( e" with " )
                l_stringBuffer:appendint_1( JR_D2I( l_nodeList:getLength_0() ) )
                l_stringBuffer:append_1( e" children" )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"TransformInfoObjectConfigComponent(Node node)" )
            ENDIF
            Self:f_transformInfoInterface := TransformInfo():jinit_TransformInfo_1( l_name )
        ENDIF
        l_templateAttrNode := l_attributes:getNamedItem_1( l_transformInfoData:f_MAPPED )
        IF ( l_templateAttrNode != NIL )
            Self:f_mappedName := l_templateAttrNode:getValue_0()
        ELSE
            Self:f_mappedName := ::getTransformInfoInterface_0():getName_0()
        ENDIF
   RETURN Self

    
METHOD jm1(l_transformInfoInterface) CLASS TransformInfoDomNode
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoDomNode()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_mappedName := l_transformInfoInterface:getName_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface, l_mappedName) CLASS TransformInfoDomNode
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoDomNode()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_mappedName := l_mappedName
   RETURN Self

    
METHOD jinit_TransformInfoDomNode_2_String_String(l_name, l_mappedName) CLASS TransformInfoDomNode
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoDomNode()
        Self:f_transformInfoInterface := TransformInfo():jinit_TransformInfo_1( l_name )
        Self:f_mappedName := l_mappedName
   RETURN Self

    
METHOD getTransformInfoInterface_0() CLASS TransformInfoDomNode
        RETURN Self:f_transformInfoInterface

    
METHOD getMappedName_0() CLASS TransformInfoDomNode
        RETURN Self:f_mappedName

    
METHOD getReplaceKey_0() CLASS TransformInfoDomNode
   LOCAL l_stringBuffer, l_key
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"<transform:component name=\"" )
        l_stringBuffer:append_1( e"body" )
        l_stringBuffer:append_1( e"\"/>" )
        l_key := l_stringBuffer:toString_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Component Key: " + l_key ), Self, e"getReplaceKey()" )
        ENDIF
        RETURN l_key


METHOD jinit_TransformInfoDomNode_1(a1) CLASS TransformInfoDomNode
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_TransformInfoDomNode_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface")
        RETURN ::jinit_TransformInfoDomNode_1_Tra_a857fa54b8(a1)
    ENDIF
    RETURN ::jinit_TransformInfoDomNode_1_Node(a1)

METHOD jinit_TransformInfoDomNode_2(a1, a2) CLASS TransformInfoDomNode
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::jinit_TransformInfoDomNode_2_String_String(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsStr(a2)
        RETURN ::jinit_TransformInfoDomNode_2_Tra_0b71ea7dd9(a1, a2)
    ENDIF
    RETURN ::jinit_TransformInfoDomNode_2_String_String(a1, a2)


