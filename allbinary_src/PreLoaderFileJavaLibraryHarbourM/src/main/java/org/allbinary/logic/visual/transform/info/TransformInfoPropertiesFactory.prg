// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoPropertiesFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_TransformInfoPropertiesFactory METHOD jm1()
   MESSAGE jinit_TransformInfoPropertiesFactory_0 METHOD jm2()
   METHOD getInstance_1(l_node)
ENDCLASS

CREATE CLASS TransformInfoPropertiesFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformInfoPropertiesFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoPropertiesFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoPropertiesFactory_jstatics
    ::f_instance := TransformInfoPropertiesFactory():jinit_TransformInfoPropertiesFactory_0()
   RETURN Self

METHOD jm1() CLASS TransformInfoPropertiesFactory
   TransformInfoPropertiesFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformInfoPropertiesFactory_jstatics
        RETURN TransformInfoPropertiesFactory_jcls():f_instance

    
METHOD jm2() CLASS TransformInfoPropertiesFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoPropertiesFactory()
   RETURN Self

    
METHOD getInstance_1(l_node) CLASS TransformInfoPropertiesFactory
   LOCAL l_transformInfoChildNodeList, l_transformInfoData, l_attributes, l_attrNode, l_name, l_labelNode, l_label, l_descriptionNode, l_description, l_objectFileNode, l_objectFileName, l_objectConfigFileNode, l_objectConfigFileName, l_templateFileNode, l_templateFileName, l_transformInfoProperties
        l_transformInfoChildNodeList := l_node:getChildNodes_0()
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        l_attributes := l_node:getAttributes_0()
        l_attrNode := l_attributes:getNamedItem_1( l_transformInfoData:f_NAME )
        l_name := l_attrNode:getValue_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( ( CommonLabels_jcls():getInstance_0():f_NEXT + e" View Name: " ) + l_name ), Self, e"toTransformInfoPropertiesHashMap()" )
        ENDIF
        l_labelNode := DomSearchHelper_jcls():getNodeNoThrow_2( l_transformInfoData:f_LABEL, l_transformInfoChildNodeList )
        l_label := DomNodeHelper_jcls():getTextNodesValue_1( l_labelNode )
        IF ( l_label == NIL )
            l_label := l_name
        ENDIF
        l_descriptionNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_DESCRIPTION, l_transformInfoChildNodeList )
        l_description := DomNodeHelper_jcls():getTextNodesValue_1( l_descriptionNode )
        l_objectFileNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_OBJECTFILENAME, l_transformInfoChildNodeList )
        l_objectFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_objectFileNode )
        l_objectConfigFileNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_OBJECTCONFIGFILENAME, l_transformInfoChildNodeList )
        l_objectConfigFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_objectConfigFileNode )
        l_templateFileNode := DomSearchHelper_jcls():getNode_2( l_transformInfoData:f_TEMPLATEFILENAME, l_transformInfoChildNodeList )
        l_templateFileName := DomNodeHelper_jcls():getTextNodeValue_1( l_templateFileNode )
        l_transformInfoProperties := TransformInfoProperties():jinit_TransformInfoProperties_6( l_name, l_label, l_description, l_objectFileName, l_objectConfigFileName, l_templateFileName )
        RETURN l_transformInfoProperties



