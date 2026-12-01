// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS KeyboardActionScriptInputData INHERIT JObject
   MESSAGE initFields_KeyboardActionScriptInputData METHOD jm1()
   MESSAGE jinit_KeyboardActionScriptInputData_0 METHOD jm2()
ENDCLASS

CREATE CLASS KeyboardActionScriptInputData_jstatics
   VAR f_NAME INIT e"KEY_ACTION_INPUT_NAME"
   VAR f_KEY INIT e"KEY_ACTION_INPUT_KEY"
   VAR f_DELAY_BETWEEN_KEYS INIT e"KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
   VAR f_PRESS INIT e"KEY_ACTION_INPUT_PRESS"
   VAR f_RELEASE INIT e"KEY_ACTION_INPUT_RELEASE"
   METHOD jclinit()
ENDCLASS

FUNCTION KeyboardActionScriptInputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyboardActionScriptInputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyboardActionScriptInputData_jstatics
   RETURN Self

METHOD jm1() CLASS KeyboardActionScriptInputData
   KeyboardActionScriptInputData_jcls()
   RETURN Self

    
METHOD jm2() CLASS KeyboardActionScriptInputData
   ::JObject:jinit_JObject_0()
   ::initFields_KeyboardActionScriptInputData()
   RETURN Self



