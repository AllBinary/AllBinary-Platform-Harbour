// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptOutputNode INHERIT JObject
   MESSAGE initFields_BasicProfileActionScr_eb2170c810 METHOD jm1()
   MESSAGE jinit_BasicProfileActionScriptOutputNode_1 METHOD jm2(l_node)
   MESSAGE jinit_BasicProfileActionScriptOutputNode_0 METHOD jm3()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasicProfileActionScriptOutputNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptOutputNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptOutputNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptOutputNode_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptOutputNode
   BasicProfileActionScriptOutputNode_jcls()
   RETURN Self

    
METHOD jm2(l_node) CLASS BasicProfileActionScriptOutputNode
   LOCAL l_actionNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScr_eb2170c810()
        l_actionNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionScriptOutputData_jcls():f_NAME, l_node:getChildNodes_0() )
   RETURN Self

    
METHOD jm3() CLASS BasicProfileActionScriptOutputNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScr_eb2170c810()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptOutputNode
   LOCAL l_node
        l_node := l_document:createElement_1( GenericProfileActionScriptOutputData_jcls():f_NAME )
        RETURN l_node



