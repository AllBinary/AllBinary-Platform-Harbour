// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageActionScriptOutputData INHERIT JObject
   MESSAGE initFields_ImageActionScriptOutputData METHOD jm1()
   METHOD jinit_ImageActionScriptOutputData_0()
ENDCLASS

CREATE CLASS ImageActionScriptOutputData_jstatics
   VAR f_NAME INIT e"IMAGE_ACTION_OUTPUT_NAME"
   VAR f_SAVE INIT e"SAVE_IMAGE_ACTION_OUTPUT_NAME"
   VAR f_DISPLAY INIT e"DISPLAY_IMAGE_ACTION_OUTPUT_NAME"
   VAR f_TYPE INIT e"TYPE_IMAGE_ACTION_OUTPUT_NAME"
   VAR f_TYPES INIT e"TYPES_IMAGE_ACTION_OUTPUT_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION ImageActionScriptOutputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputData_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputData
   ImageActionScriptOutputData_jcls()
   RETURN Self

    
METHOD jinit_ImageActionScriptOutputData_0() CLASS ImageActionScriptOutputData
   ::JObject:jinit_JObject_0()
   ::initFields_ImageActionScriptOutputData()
   RETURN Self



