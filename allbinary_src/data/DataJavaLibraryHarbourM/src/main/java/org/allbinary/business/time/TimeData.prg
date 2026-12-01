// Generated Code Do Not Modify
// package org.allbinary.business.time
#include "hbclass.ch"

CREATE CLASS TimeData INHERIT JObject
   VAR f_NAME
   VAR f_START
   VAR f_END
   METHOD initFields_TimeData()
   METHOD jinit_TimeData_0()
ENDCLASS

CREATE CLASS TimeData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TimeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeData_jstatics
    ::f_instance := TimeData():jinit_TimeData_0()
   RETURN Self

METHOD initFields_TimeData() CLASS TimeData
   TimeData_jcls()
    ::f_NAME := e"TIME_NAME"
    ::f_START := e"TIME_START"
    ::f_END := e"TIME_END"
   RETURN Self

    
METHOD getInstance_0() CLASS TimeData_jstatics
        RETURN TimeData_jcls():f_instance

    
METHOD jinit_TimeData_0() CLASS TimeData
   ::JObject:jinit_JObject_0()
   ::initFields_TimeData()
   RETURN Self



