// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptInputNode INHERIT JObject
   MESSAGE initFields_BasicProfileActionScriptInputNode METHOD jm1()
   MESSAGE jinit_BasicProfileActionScriptInputNode_1 METHOD jm2(l_node)
   MESSAGE jinit_BasicProfileActionScriptInputNode_0 METHOD jm3()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasicProfileActionScriptInputNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptInputNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptInputNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptInputNode_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptInputNode
   BasicProfileActionScriptInputNode_jcls()
   RETURN Self

    
METHOD jm2(l_node) CLASS BasicProfileActionScriptInputNode
   LOCAL l_actionNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScriptInputNode()
        l_actionNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionScriptInputData_jcls():f_NAME, l_node:getChildNodes_0() )
   RETURN Self

    
METHOD jm3() CLASS BasicProfileActionScriptInputNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScriptInputNode()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptInputNode
   LOCAL l_node
        l_node := l_document:createElement_1( GenericProfileActionScriptInputData_jcls():f_NAME )
        RETURN l_node



