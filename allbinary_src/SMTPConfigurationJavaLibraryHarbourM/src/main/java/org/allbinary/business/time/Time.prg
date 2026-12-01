// Generated Code Do Not Modify
// package org.allbinary.business.time
#include "hbclass.ch"

CREATE CLASS JTime INHERIT JObject
   VAR f_timeLong
   METHOD initFields_JTime()
   METHOD jinit_JTime_1_String(l_time)
   METHOD jinit_JTime_1_long(l_time)
   METHOD getLong_0()
   METHOD getlong_0()
   METHOD toString_0()
   METHOD jinit_JTime_1(a1)
ENDCLASS

CREATE CLASS JTime_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JTime_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JTime_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JTime_jstatics
   RETURN Self

METHOD initFields_JTime() CLASS JTime
   JTime_jcls()
   RETURN Self

    
METHOD jinit_JTime_1_String(l_time) CLASS JTime
   ::JObject:jinit_JObject_0()
   ::initFields_JTime()
        Self:f_timeLong := l_time
   RETURN Self

    
METHOD jinit_JTime_1_long(l_time) CLASS JTime
   ::JObject:jinit_JObject_0()
   ::initFields_JTime()
        Self:f_timeLong := l_time
   RETURN Self

    
METHOD getLong_0() CLASS JTime
        RETURN Self:f_timeLong

    
METHOD getlong_0() CLASS JTime
        RETURN Self:f_timeLong:longValue_0()

    
METHOD toString_0() CLASS JTime
        RETURN ::getLong_0():toString_0()


METHOD jinit_JTime_1(a1) CLASS JTime
    IF JR_IsInt(a1)
        RETURN ::jinit_JTime_1_long(a1)
    ENDIF
    IF JR_IsStr(a1)
        RETURN ::jinit_JTime_1_String(a1)
    ENDIF
    RETURN ::jinit_JTime_1_long(a1)


