// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS ColorAtActionScriptConditionData INHERIT JObject
   MESSAGE initFields_ColorAtActionScriptConditionData METHOD jm1()
   MESSAGE jinit_ColorAtActionScriptConditionData_0 METHOD jm2()
ENDCLASS

CREATE CLASS ColorAtActionScriptConditionData_jstatics
   VAR f_NAME INIT e"COLOR_AT_ACTION_CONDITION_NAME"
   VAR f_LOCATION_X INIT e"COLOR_AT_ACTION_CONDITION_LOCATION_X"
   VAR f_LOCATION_Y INIT e"COLOR_AT_ACTION_CONDITION_LOCATION_Y"
   VAR f_MIN_RED INIT e"COLOR_AT_ACTION_CONDITION_MIN_RED"
   VAR f_MAX_RED INIT e"COLOR_AT_ACTION_CONDITION_MAX_RED"
   VAR f_MIN_GREEN INIT e"COLOR_AT_ACTION_CONDITION_MIN_GREEN"
   VAR f_MAX_GREEN INIT e"COLOR_AT_ACTION_CONDITION_MAX_GREEN"
   VAR f_MIN_BLUE INIT e"COLOR_AT_ACTION_CONDITION_MIN_BLUE"
   VAR f_MAX_BLUE INIT e"COLOR_AT_ACTION_CONDITION_MAX_BLUE"
   METHOD jclinit()
ENDCLASS

FUNCTION ColorAtActionScriptConditionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorAtActionScriptConditionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorAtActionScriptConditionData_jstatics
   RETURN Self

METHOD jm1() CLASS ColorAtActionScriptConditionData
   ColorAtActionScriptConditionData_jcls()
   RETURN Self

    
METHOD jm2() CLASS ColorAtActionScriptConditionData
   ::JObject:jinit_JObject_0()
   ::initFields_ColorAtActionScriptConditionData()
   RETURN Self



