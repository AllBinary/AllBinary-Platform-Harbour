// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScriptOutputData INHERIT JObject
   MESSAGE initFields_GenericProfileActionS_9f4af4e86f METHOD jm1()
   MESSAGE jinit_GenericProfileActionScriptOutputData_0 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileActionScriptOutputData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_AC_100bee216c"
   VAR f_TYPE INIT e"GENERIC_CONFIGURATION_PROFILE_AC_100bf1361b"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptOutputData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptOutputData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptOutputData_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptOutputData
   GenericProfileActionScriptOutputData_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileActionScriptOutputData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionS_9f4af4e86f()
   RETURN Self



