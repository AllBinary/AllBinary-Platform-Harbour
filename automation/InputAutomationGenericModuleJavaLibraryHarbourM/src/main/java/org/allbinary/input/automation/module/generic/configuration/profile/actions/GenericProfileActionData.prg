// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileActionData INHERIT JObject
   METHOD initFields_GenericProfileActionData()
   METHOD jinit_GenericProfileActionData_0()
ENDCLASS

CREATE CLASS GenericProfileActionData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
   VAR f_SCRIPT INIT e"GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionData_jstatics
   RETURN Self

METHOD initFields_GenericProfileActionData() CLASS GenericProfileActionData
   GenericProfileActionData_jcls()
   RETURN Self

    
METHOD jinit_GenericProfileActionData_0() CLASS GenericProfileActionData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionData()
   RETURN Self



