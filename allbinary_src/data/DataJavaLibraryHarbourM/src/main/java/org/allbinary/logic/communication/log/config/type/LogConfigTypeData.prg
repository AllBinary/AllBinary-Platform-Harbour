// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypeData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   METHOD initFields_LogConfigTypeData()
   METHOD jinit_LogConfigTypeData_0()
ENDCLASS

CREATE CLASS LogConfigTypeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigTypeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypeData_jstatics
    ::f_instance := LogConfigTypeData():jinit_LogConfigTypeData_0()
   RETURN Self

METHOD initFields_LogConfigTypeData() CLASS LogConfigTypeData
   LogConfigTypeData_jcls()
    ::f_NAME := e"LOG_CONFIG_TYPE_NAME"
    ::f_DESCRIPTION := e"LOG_CONFIG_TYPE_DESCRIPTION"
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigTypeData_jstatics
        RETURN LogConfigTypeData_jcls():f_instance

    
METHOD jinit_LogConfigTypeData_0() CLASS LogConfigTypeData
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypeData()
   RETURN Self



