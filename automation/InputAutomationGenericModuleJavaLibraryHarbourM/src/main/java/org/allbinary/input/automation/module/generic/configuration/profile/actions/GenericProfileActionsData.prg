// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include "hbclass.ch"

CREATE CLASS GenericProfileActionsData INHERIT JObject
   METHOD initFields_GenericProfileActionsData()
   METHOD jinit_GenericProfileActionsData_0()
ENDCLASS

CREATE CLASS GenericProfileActionsData_jstatics
   VAR f_NAME INIT e"GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileActionsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileActionsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileActionsData_jstatics
   RETURN Self

METHOD initFields_GenericProfileActionsData() CLASS GenericProfileActionsData
   GenericProfileActionsData_jcls()
   RETURN Self

    
METHOD jinit_GenericProfileActionsData_0() CLASS GenericProfileActionsData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileActionsData()
   RETURN Self



