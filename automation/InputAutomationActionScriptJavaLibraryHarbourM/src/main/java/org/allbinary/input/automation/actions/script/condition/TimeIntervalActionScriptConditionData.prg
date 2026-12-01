// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS TimeIntervalActionScriptConditionData INHERIT JObject
   MESSAGE initFields_TimeIntervalActionScr_368fce39a1 METHOD jm1()
   MESSAGE jinit_TimeIntervalActionScriptCo_03f5ca4c39 METHOD jm2()
ENDCLASS

CREATE CLASS TimeIntervalActionScriptConditionData_jstatics
   VAR f_NAME INIT e"TIME_INTERVAL_ACTION_CONDITION_NAME"
   VAR f_TIME INIT e"TIME_INTERVAL_ACTION_CONDITION_TIME"
   METHOD jclinit()
ENDCLASS

FUNCTION TimeIntervalActionScriptConditionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeIntervalActionScriptConditionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeIntervalActionScriptConditionData_jstatics
   RETURN Self

METHOD jm1() CLASS TimeIntervalActionScriptConditionData
   TimeIntervalActionScriptConditionData_jcls()
   RETURN Self

    
METHOD jm2() CLASS TimeIntervalActionScriptConditionData
   ::JObject:jinit_JObject_0()
   ::initFields_TimeIntervalActionScr_368fce39a1()
   RETURN Self



