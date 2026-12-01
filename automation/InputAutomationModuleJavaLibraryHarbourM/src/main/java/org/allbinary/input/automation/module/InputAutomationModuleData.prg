// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleData INHERIT JObject
   METHOD initFields_InputAutomationModuleData()
   METHOD jinit_InputAutomationModuleData_0()
ENDCLASS

CREATE CLASS InputAutomationModuleData_jstatics
   VAR f_NAME INIT e"INPUT_AUTOMATION_MODULE"
   VAR f_MODULE_NAME_END INIT e" Module"
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleData_jstatics
   RETURN Self

METHOD initFields_InputAutomationModuleData() CLASS InputAutomationModuleData
   InputAutomationModuleData_jcls()
   RETURN Self

    
METHOD jinit_InputAutomationModuleData_0() CLASS InputAutomationModuleData
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModuleData()
   RETURN Self



