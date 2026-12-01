// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationWorkerInterface INHERIT JObject
   MESSAGE jinit_InputAutomationWorkerInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS InputAutomationWorkerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationWorkerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationWorkerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationWorkerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationWorkerInterface
   RETURN Self



