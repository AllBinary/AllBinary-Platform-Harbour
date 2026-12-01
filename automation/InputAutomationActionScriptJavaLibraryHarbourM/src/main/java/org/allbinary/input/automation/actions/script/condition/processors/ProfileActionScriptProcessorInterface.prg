// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptProcessorInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProfileActionScriptProcess_566c37e218 METHOD jm1()
ENDCLASS

CREATE CLASS ProfileActionScriptProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptProcessorInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptProcessorInterface
   RETURN " CustomTreeNodeInterface DomNodeInterface MutableTreeNode ProfileActionScriptItemInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ProfileActionScriptProcessorInterface
   RETURN Self



