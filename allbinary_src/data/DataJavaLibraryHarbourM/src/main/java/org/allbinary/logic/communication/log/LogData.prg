// Generated Code Do Not Modify
// package org.allbinary.logic.communication.log
#include "hbclass.ch"

CREATE CLASS LogData INHERIT JObject
   VAR f_MAX INIT 0
   VAR f_extension
   VAR f_backupFileExt
   VAR f_ALLBINARY
   VAR f_NAME
   VAR f_DESCRIPTION
   METHOD initFields_LogData()
   METHOD jinit_LogData_0()
ENDCLASS

CREATE CLASS LogData_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogData_jstatics
   RETURN Self

METHOD initFields_LogData() CLASS LogData
   LogData_jcls()
    ::f_MAX := 5000000
    ::f_extension := e"log"
    ::f_backupFileExt := ( ( ( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP + e"bak" ) + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + e"txt" )
    ::f_ALLBINARY := e"allbinary"
    ::f_NAME := e"LOG_NAME"
    ::f_DESCRIPTION := e"LOG_DESCRIPTION"
   RETURN Self

METHOD jinit_LogData_0() CLASS LogData
   ::JObject:jinit_JObject_0()
   ::initFields_LogData()
   RETURN Self



