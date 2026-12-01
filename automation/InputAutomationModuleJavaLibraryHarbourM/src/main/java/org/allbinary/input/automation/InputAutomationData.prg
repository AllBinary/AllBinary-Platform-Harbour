// Generated Code Do Not Modify
// package org.allbinary.input.automation
#include "hbclass.ch"

CREATE CLASS InputAutomationData INHERIT JObject
   METHOD initFields_InputAutomationData()
   METHOD jinit_InputAutomationData_0()
ENDCLASS

CREATE CLASS InputAutomationData_jstatics
   VAR f_NAME INIT e"INPUT_AUTOMATION"
   VAR f_INSTALLATION INIT e"INPUT_AUTOMATION_INSTALLATION"
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationData_jstatics
   RETURN Self

METHOD initFields_InputAutomationData() CLASS InputAutomationData
   InputAutomationData_jcls()
   RETURN Self

    
METHOD jinit_InputAutomationData_0() CLASS InputAutomationData
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationData()
   RETURN Self



