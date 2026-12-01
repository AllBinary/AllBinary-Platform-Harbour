// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config
#include "hbclass.ch"

CREATE CLASS LogConfigsData INHERIT JObject
   VAR f_NAME
   METHOD initFields_LogConfigsData()
   METHOD jinit_LogConfigsData_0()
ENDCLASS

CREATE CLASS LogConfigsData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigsData_jstatics
    ::f_instance := LogConfigsData():jinit_LogConfigsData_0()
   RETURN Self

METHOD initFields_LogConfigsData() CLASS LogConfigsData
   LogConfigsData_jcls()
    ::f_NAME := e"LOG_CONFIGS_NAME"
   RETURN Self

METHOD jinit_LogConfigsData_0() CLASS LogConfigsData
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigsData()
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigsData_jstatics
        RETURN LogConfigsData_jcls():f_instance



