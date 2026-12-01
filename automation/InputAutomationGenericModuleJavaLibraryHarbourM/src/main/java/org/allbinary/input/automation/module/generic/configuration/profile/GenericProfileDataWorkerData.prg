// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfileDataWorkerData INHERIT JObject
   MESSAGE initFields_GenericProfileDataWorkerData METHOD jm1()
   MESSAGE jinit_GenericProfileDataWorkerData_0 METHOD jm2()
ENDCLASS

CREATE CLASS GenericProfileDataWorkerData_jstatics
   VAR f_NAME INIT e"GENERIC_PROFILE_DATA_WORKER_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GenericProfileDataWorkerData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileDataWorkerData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileDataWorkerData_jstatics
   RETURN Self

METHOD jm1() CLASS GenericProfileDataWorkerData
   GenericProfileDataWorkerData_jcls()
   RETURN Self

    
METHOD jm2() CLASS GenericProfileDataWorkerData
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileDataWorkerData()
   RETURN Self



