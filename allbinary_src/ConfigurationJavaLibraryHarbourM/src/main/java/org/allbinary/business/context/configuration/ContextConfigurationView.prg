// Generated Code Do Not Modify
// package org.allbinary.business.context.configuration
#include "hbclass.ch"

CREATE CLASS ContextConfigurationView INHERIT JObject
   VAR f_contextConfigurationInterface
   METHOD initFields_ContextConfigurationView()
   METHOD jifaces()
   METHOD jinit_ContextConfigurationView_1_Node(l_node)
   MESSAGE jinit_ContextConfigurationView_1_a9ad2a0dbb METHOD jm1(l_contextConfigurationInterface)
   METHOD getContextConfigurationInterface_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_ContextConfigurationView_1(a1)
ENDCLASS

CREATE CLASS ContextConfigurationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ContextConfigurationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ContextConfigurationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ContextConfigurationView_jstatics
   RETURN Self

METHOD initFields_ContextConfigurationView() CLASS ContextConfigurationView
   ContextConfigurationView_jcls()
   RETURN Self

METHOD jifaces() CLASS ContextConfigurationView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_ContextConfigurationView_1_Node(l_node) CLASS ContextConfigurationView
   LOCAL l_childNodeList, l_emailConfigurationNode, l_emailServerConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationView()
        l_childNodeList := l_node:getChildNodes_0()
        Self:f_contextConfigurationInterface := ContextConfiguration():jinit_ContextConfiguration_0()
        l_emailConfigurationNode := DomSearchHelper_jcls():getNode_2( EmailServerConfigurationData_jcls():f_NAME, l_childNodeList )
        l_emailServerConfigurationView := EmailServerConfigurationView():jinit_EmailServerConfigurationView_1( l_emailConfigurationNode )
        Self:f_contextConfigurationInterface:setEmailServerConfigurationInterface_1( l_emailServerConfigurationView:getEmailConfigurationInterface_0() )
   RETURN Self

    
METHOD jm1(l_contextConfigurationInterface) CLASS ContextConfigurationView
   ::JObject:jinit_JObject_0()
   ::initFields_ContextConfigurationView()
        Self:f_contextConfigurationInterface := l_contextConfigurationInterface
   RETURN Self

    
METHOD getContextConfigurationInterface_0() CLASS ContextConfigurationView
        RETURN Self:f_contextConfigurationInterface

    
METHOD toXmlNode_1(l_document) CLASS ContextConfigurationView
   LOCAL l_node, l_emailServerConfigurationView
        l_node := l_document:createElement_1( ContextConfigurationData_jcls():getInstance_0():f_NAME )
        l_emailServerConfigurationView := EmailServerConfigurationView():jinit_EmailServerConfigurationView_1( ::getContextConfigurationInterface_0():getEmailServerConfigurationInterface_0() )
        l_node:appendChild_1( l_emailServerConfigurationView:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_ContextConfigurationView_1(a1) CLASS ContextConfigurationView
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_ContextConfigurationView_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "ContextConfigurationInterface")
        RETURN ::jinit_ContextConfigurationView_1_a9ad2a0dbb(a1)
    ENDIF
    RETURN ::jinit_ContextConfigurationView_1_Node(a1)


