// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS InputAutomationModulesData INHERIT JObject
   MESSAGE initFields_InputAutomationModulesData METHOD jm1()
   METHOD jinit_InputAutomationModulesData_0()
ENDCLASS

CREATE CLASS InputAutomationModulesData_jstatics
   VAR f_NAME INIT e"INPUT_AUTOMATION_MODULES"
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModulesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModulesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModulesData_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModulesData
   InputAutomationModulesData_jcls()
   RETURN Self

    
METHOD jinit_InputAutomationModulesData_0() CLASS InputAutomationModulesData
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModulesData()
   RETURN Self



