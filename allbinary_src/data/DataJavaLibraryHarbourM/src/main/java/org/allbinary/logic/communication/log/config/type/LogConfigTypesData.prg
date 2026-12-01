// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log.config.type
#include "hbclass.ch"

CREATE CLASS LogConfigTypesData INHERIT JObject
   VAR f_NAME
   VAR f_DESCRIPTION
   METHOD initFields_LogConfigTypesData()
   METHOD jinit_LogConfigTypesData_0()
ENDCLASS

CREATE CLASS LogConfigTypesData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LogConfigTypesData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogConfigTypesData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogConfigTypesData_jstatics
    ::f_instance := LogConfigTypesData():jinit_LogConfigTypesData_0()
   RETURN Self

METHOD initFields_LogConfigTypesData() CLASS LogConfigTypesData
   LogConfigTypesData_jcls()
    ::f_NAME := e"LOG_CONFIG_TYPES_NAME"
    ::f_DESCRIPTION := e"LOG_CONFIG_TYPES_DESCRIPTION"
   RETURN Self

METHOD jinit_LogConfigTypesData_0() CLASS LogConfigTypesData
   ::JObject:jinit_JObject_0()
   ::initFields_LogConfigTypesData()
   RETURN Self

    
METHOD getInstance_0() CLASS LogConfigTypesData_jstatics
        RETURN LogConfigTypesData_jcls():f_instance



