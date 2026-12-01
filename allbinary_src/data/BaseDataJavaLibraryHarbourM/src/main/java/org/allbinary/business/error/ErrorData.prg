// Generated Code Do Not Modify
// package org.allbinary.business.error
#include "hbclass.ch"

CREATE CLASS ErrorData INHERIT JObject
   VAR f_NAME
   VAR f_TEXT
   METHOD initFields_ErrorData()
   METHOD jinit_ErrorData_0()
ENDCLASS

CREATE CLASS ErrorData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ErrorData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ErrorData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ErrorData_jstatics
    ::f_instance := ErrorData():jinit_ErrorData_0()
   RETURN Self

METHOD initFields_ErrorData() CLASS ErrorData
   ErrorData_jcls()
    ::f_NAME := e"ERROR_NAME"
    ::f_TEXT := e"ERROR_TEXT"
   RETURN Self

    
METHOD getInstance_0() CLASS ErrorData_jstatics
        RETURN ErrorData_jcls():f_instance

    
METHOD jinit_ErrorData_0() CLASS ErrorData
   ::JObject:jinit_JObject_0()
   ::initFields_ErrorData()
   RETURN Self



