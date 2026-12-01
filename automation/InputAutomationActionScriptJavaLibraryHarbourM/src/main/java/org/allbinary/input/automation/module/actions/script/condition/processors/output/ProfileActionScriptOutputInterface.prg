// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ProfileActionScriptOutputInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ProfileActionScriptOutputInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS ProfileActionScriptOutputInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProfileActionScriptOutputInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProfileActionScriptOutputInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProfileActionScriptOutputInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ProfileActionScriptOutputInterface
   RETURN " ProfileActionScriptProcessorInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ProfileActionScriptOutputInterface
   RETURN Self



