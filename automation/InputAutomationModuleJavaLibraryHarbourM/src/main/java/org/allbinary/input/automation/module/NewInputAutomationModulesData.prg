// Generated Code Do Not Modify
// package org.allbinary.input.automation.module
#include "hbclass.ch"

CREATE CLASS NewInputAutomationModulesData INHERIT JObject
   MESSAGE initFields_NewInputAutomationModulesData METHOD jm1()
   MESSAGE jinit_NewInputAutomationModulesData_0 METHOD jm2()
ENDCLASS

CREATE CLASS NewInputAutomationModulesData_jstatics
   VAR f_NAME INIT e"NEW_INPUT_AUTOMATION_MODULES"
   METHOD jclinit()
ENDCLASS

FUNCTION NewInputAutomationModulesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewInputAutomationModulesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewInputAutomationModulesData_jstatics
   RETURN Self

METHOD jm1() CLASS NewInputAutomationModulesData
   NewInputAutomationModulesData_jcls()
   RETURN Self

    
METHOD jm2() CLASS NewInputAutomationModulesData
   ::JObject:jinit_JObject_0()
   ::initFields_NewInputAutomationModulesData()
   RETURN Self



