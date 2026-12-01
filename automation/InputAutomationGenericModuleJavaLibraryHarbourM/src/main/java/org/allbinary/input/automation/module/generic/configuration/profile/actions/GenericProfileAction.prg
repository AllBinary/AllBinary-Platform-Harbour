// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileAction INHERIT JObject
   VAR f_logUtil
   VAR f_name
   VAR f_genericProfileActionScript
   VAR f_genericProfileActionJPanel
   METHOD initFields_GenericProfileAction()
   METHOD jifaces()
   METHOD jinit_GenericProfileAction_2(l_genericProfileActionJPanel, l_node)
   METHOD jinit_GenericProfileAction_1(l_name)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD getGenericProfileActionScript_0()
   METHOD setGenericProfileActionScript_1(l_genericProfileActionScript)
ENDCLASS

CREATE CLASS GenericProfileAction_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileAction_jstatics
   RETURN Self

METHOD initFields_GenericProfileAction() CLASS GenericProfileAction
   GenericProfileAction_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS GenericProfileAction
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_GenericProfileAction_2(l_genericProfileActionJPanel, l_node) CLASS GenericProfileAction
   LOCAL l_actionNameNode
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileAction()
        l_actionNameNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionData_jcls():f_NAME, l_node:getChildNodes_0() )
        IF ( l_actionNameNode != NIL )
            Self:f_name := DomNodeHelper_jcls():getTextNodeValue_1( l_actionNameNode )
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Profile Action Name Node Null" ) ) )
        ENDIF
        ::setGenericProfileActionScript_1( GenericProfileActionScript():jinit_GenericProfileActionScript_2( Self:f_genericProfileActionJPanel, l_node ) )
   RETURN Self

    
METHOD jinit_GenericProfileAction_1(l_name) CLASS GenericProfileAction
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileAction()
        Self:f_name := l_name
        ::setGenericProfileActionScript_1( GenericProfileActionScript():jinit_GenericProfileActionScript_1( Self:f_genericProfileActionJPanel ) )
   RETURN Self

    
METHOD getName_0() CLASS GenericProfileAction
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS GenericProfileAction
        Self:f_name := l_name
    RETURN NIL

    
METHOD toHashMap_0() CLASS GenericProfileAction
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( GenericProfileActionData_jcls():f_NAME, Self:f_name )
        Self:f_logUtil:putF_3( ( e"HashMap: " + l_hashMap:toString_0() ), Self, e"toHashMap()" )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS GenericProfileAction
   LOCAL l_node
        l_node := ModDomHelper_jcls():createNodeWithValueNodes_3( l_document, GenericProfileActionData_jcls():f_NAME, ::toHashMap_0() )
        l_node:appendChild_1( ::getGenericProfileActionScript_0():toXmlNode_1( l_document ) )
        RETURN l_node

    
METHOD getGenericProfileActionScript_0() CLASS GenericProfileAction
        RETURN Self:f_genericProfileActionScript

    
METHOD setGenericProfileActionScript_1(l_genericProfileActionScript) CLASS GenericProfileAction
        Self:f_genericProfileActionScript := l_genericProfileActionScript
    RETURN NIL



