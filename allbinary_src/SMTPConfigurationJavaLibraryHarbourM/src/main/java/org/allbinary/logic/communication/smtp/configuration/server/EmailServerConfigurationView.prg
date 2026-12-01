// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.server
#include "hbclass.ch"

CREATE CLASS EmailServerConfigurationView INHERIT JObject
   VAR f_emailServerConfigurationInterface
   MESSAGE initFields_EmailServerConfigurationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_EmailServerConfigurationView_1_Node METHOD jm2(l_node)
   MESSAGE jinit_EmailServerConfigurationVi_5a9858723b METHOD jm3(l_emailServerConfigurationInterface)
   METHOD getEmailConfigurationInterface_0()
   METHOD toXmlNode_1(l_document)
   MESSAGE jinit_EmailServerConfigurationView_1 METHOD jm4(a1)
ENDCLASS

CREATE CLASS EmailServerConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailServerConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailServerConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailServerConfigurationView_jstatics
   RETURN Self

METHOD jm1() CLASS EmailServerConfigurationView
   EmailServerConfigurationView_jcls()
   RETURN Self

METHOD jifaces() CLASS EmailServerConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_node) CLASS EmailServerConfigurationView
   LOCAL l_childNodeList, l_server, l_accountName, l_password
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfigurationView()
        l_childNodeList := l_node:getChildNodes_0()
        l_server := DomNodeHelper_jcls():getTextNodeValue_2( EmailServerConfigurationData_jcls():f_SERVER, l_childNodeList )
        l_accountName := DomNodeHelper_jcls():getTextNodeValue_2( EmailServerConfigurationData_jcls():f_ACCOUNT, l_childNodeList )
        l_password := DomNodeHelper_jcls():getTextNodeValue_2( EmailServerConfigurationData_jcls():f_PASSWORD, l_childNodeList )
        Self:f_emailServerConfigurationInterface := EmailServerConfiguration():jinit_EmailServerConfiguration_3( l_accountName, l_password, l_server )
   RETURN Self

    
METHOD jm3(l_emailServerConfigurationInterface) CLASS EmailServerConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfigurationView()
        Self:f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
   RETURN Self

    
METHOD getEmailConfigurationInterface_0() CLASS EmailServerConfigurationView
        RETURN Self:f_emailServerConfigurationInterface

    
METHOD toXmlNode_1(l_document) CLASS EmailServerConfigurationView
   LOCAL l_emailConfigurationMapping, l_hashMap, l_node
        l_emailConfigurationMapping := EmailServerConfigurationMapping():jinit_EmailServerConfigurationMapping_1( Self:f_emailServerConfigurationInterface )
        l_hashMap := l_emailConfigurationMapping:toHashMap_0()
        l_node := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, EmailServerConfigurationData_jcls():f_NAME, l_hashMap )
        RETURN l_node


METHOD jm4(a1) CLASS EmailServerConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_EmailServerConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "EmailServerConfigurationInterface")
        RETURN ::jinit_EmailServerConfigurationVi_5a9858723b(a1)
    ENDIF
    RETURN ::jinit_EmailServerConfigurationView_1_Node(a1)


