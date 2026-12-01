// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScriptConditionData INHERIT JObject
   MESSAGE initFields_GenericProfileActionS_c246add4c1 METHOD jm1()
   MESSAGE jinit_GenericProfileActionScript_77d9e17199 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileActionScriptConditionData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptConditionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptConditionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptConditionData_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptConditionData
   GenericProfileActionScriptConditionData_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileActionScriptConditionData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionS_c246add4c1()
   RETURN Self



