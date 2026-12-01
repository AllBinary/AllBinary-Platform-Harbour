// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script.condition.processors
#include "hbclass.ch"

CREATE CLASS GenericProfileActionScriptProcessorData INHERIT JObject
   MESSAGE initFields_GenericProfileActionS_56734920b8 METHOD jm1()
   MESSAGE jinit_GenericProfileActionScript_b34cd99bd0 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileActionScriptProcessorData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_AC_f250447cf5"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionScriptProcessorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionScriptProcessorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionScriptProcessorData_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileActionScriptProcessorData
   GenericProfileActionScriptProcessorData_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileActionScriptProcessorData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionS_56734920b8()
   RETURN Self



