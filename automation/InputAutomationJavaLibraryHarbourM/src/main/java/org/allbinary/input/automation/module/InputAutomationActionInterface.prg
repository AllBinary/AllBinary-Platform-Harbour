// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationActionInterface INHERIT JObject
   MESSAGE jinit_InputAutomationActionInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS InputAutomationActionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationActionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationActionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationActionInterface_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationActionInterface
   RETURN Self



