// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptProcessorNode INHERIT JObject
   MESSAGE initFields_BasicProfileActionScr_a904984d27 METHOD jm1()
   MESSAGE jinit_BasicProfileActionScriptPr_ac605d9640 METHOD jm2(l_node)
   MESSAGE jinit_BasicProfileActionScriptPr_ac605d963f METHOD jm3()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasicProfileActionScriptProcessorNode_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptProcessorNode_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptProcessorNode_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptProcessorNode_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptProcessorNode
   BasicProfileActionScriptProcessorNode_jcls()
   RETURN Self

    
METHOD jm2(l_node) CLASS BasicProfileActionScriptProcessorNode
   LOCAL l_actionNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScr_a904984d27()
        l_actionNode := DomSearchHelper_jcls():getNode_2( GenericProfileActionScriptProcessorData_jcls():f_NAME, l_node:getChildNodes_0() )
   RETURN Self

    
METHOD jm3() CLASS BasicProfileActionScriptProcessorNode
   ::JObject:jinit_JObject_0()
   ::initFields_BasicProfileActionScr_a904984d27()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptProcessorNode
   LOCAL l_node
        l_node := l_document:createElement_1( GenericProfileActionScriptProcessorData_jcls():f_NAME )
        RETURN l_node



