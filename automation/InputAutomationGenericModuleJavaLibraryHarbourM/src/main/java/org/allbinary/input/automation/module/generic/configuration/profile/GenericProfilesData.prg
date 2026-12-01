// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfilesData INHERIT JObject
   METHOD initFields_GenericProfilesData()
   METHOD jinit_GenericProfilesData_0()
ENDCLASS

CREATE CLASS GenericProfilesData_jstatics
   VAR f_NAME INIT e"GENERIC_PROFILES_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfilesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfilesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfilesData_jstatics
   RETURN Self

METHOD initFields_GenericProfilesData() CLASS GenericProfilesData
   GenericProfilesData_jcls()
   RETURN Self

    
METHOD jinit_GenericProfilesData_0() CLASS GenericProfilesData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfilesData()
   RETURN Self



