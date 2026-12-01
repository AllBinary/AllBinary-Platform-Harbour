// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScriptInputData INHERIT JObject
   MESSAGE initFields_GenericProfileActionS_69d5efddf0 METHOD jm1()
   MESSAGE jinit_GenericProfileActionScriptInputData_0 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileActionScriptInputData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_AC_532d06a33d"
   VAR f_TYPE INIT e"GENERIC_CONFIGURATION_PROFILE_AC_532d09b7ec"
   VAR f_DELAY INIT e"GENERIC_CONFIGURATION_PROFILE_AC_127342a6f1"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptInputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptInputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptInputData_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptInputData
   GenericProfileActionScriptInputData_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileActionScriptInputData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionS_69d5efddf0()
   RETURN Self



