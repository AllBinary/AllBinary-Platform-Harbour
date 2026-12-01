// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS MouseActionScriptInputData INHERIT JObject
   MESSAGE initFields_MouseActionScriptInputData METHOD jm1()
   METHOD jinit_MouseActionScriptInputData_0()
ENDCLASS

CREATE CLASS MouseActionScriptInputData_jstatics
   VAR f_NAME INIT e"MOUSE_ACTION_INPUT_NAME"
   VAR f_BUTTONS INIT e"MOUSE_ACTION_INPUT_BUTTONS"
   VAR f_MOVE INIT e"MOUSE_ACTION_INPUT_MOVE"
   VAR f_MOVE_X INIT e"MOUSE_ACTION_INPUT_MOVE_X"
   VAR f_MOVE_Y INIT e"MOUSE_ACTION_INPUT_MOVE_Y"
   METHOD jclinit()
ENDCLASS

FUNCTION MouseActionScriptInputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MouseActionScriptInputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MouseActionScriptInputData_jstatics
   RETURN Self

METHOD jm1() CLASS MouseActionScriptInputData
   MouseActionScriptInputData_jcls()
   RETURN Self

    
METHOD jinit_MouseActionScriptInputData_0() CLASS MouseActionScriptInputData
   ::JObject:jinit_JObject_0()
   ::initFields_MouseActionScriptInputData()
   RETURN Self



