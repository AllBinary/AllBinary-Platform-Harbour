// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS AlwaysActionScriptConditionData INHERIT JObject
   MESSAGE initFields_AlwaysActionScriptConditionData METHOD jm1()
   MESSAGE jinit_AlwaysActionScriptConditionData_0 METHOD jm2()
ENDCLASS

CREATE CLASS AlwaysActionScriptConditionData_jstatics
   VAR f_NAME INIT e"ALWAYS_ACTION_CONDITION_NAME"
   VAR f_IS_ON INIT e"ALWAYS_ACTION_CONDITION_IS_ON"
   METHOD jclinit()
ENDCLASS

FUNCTION AlwaysActionScriptConditionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlwaysActionScriptConditionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlwaysActionScriptConditionData_jstatics
   RETURN Self

METHOD jm1() CLASS AlwaysActionScriptConditionData
   AlwaysActionScriptConditionData_jcls()
   RETURN Self

    
METHOD jm2() CLASS AlwaysActionScriptConditionData
   ::JObject:jinit_JObject_0()
   ::initFields_AlwaysActionScriptConditionData()
   RETURN Self



