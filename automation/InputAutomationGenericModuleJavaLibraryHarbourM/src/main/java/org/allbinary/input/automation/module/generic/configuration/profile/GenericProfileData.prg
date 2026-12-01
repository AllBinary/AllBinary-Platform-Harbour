// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfileData INHERIT JObject
   METHOD initFields_GenericProfileData()
   METHOD jinit_GenericProfileData_0()
ENDCLASS

CREATE CLASS GenericProfileData_jstatics
   VAR f_NAME INIT e"GENERIC_PROFILE_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileData_jstatics
   RETURN Self

METHOD initFields_GenericProfileData() CLASS GenericProfileData
   GenericProfileData_jcls()
   RETURN Self

    
METHOD jinit_GenericProfileData_0() CLASS GenericProfileData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileData()
   RETURN Self



