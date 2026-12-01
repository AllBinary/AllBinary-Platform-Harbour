// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config
#include "hbclass.ch"

CREATE CLASS LogConfigData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   VAR f_FILE
   METHOD initFields_LogConfigData()
   METHOD jinit_LogConfigData_0()
ENDCLASS

CREATE CLASS LogConfigData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigData_jstatics
    ::f_instance := LogConfigData():jinit_LogConfigData_0()
   RETURN Self

METHOD initFields_LogConfigData() CLASS LogConfigData
   LogConfigData_jcls()
    ::f_NAME := e"LOG_CONFIG_NAME"
    ::f_DESCRIPTION := e"LOG_CONFIG_DESCRIPTION"
    ::f_FILE := e"LOG_CONFIG_FILE"
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigData_jstatics
        RETURN LogConfigData_jcls():f_instance

    
METHOD jinit_LogConfigData_0() CLASS LogConfigData
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigData()
   RETURN Self



