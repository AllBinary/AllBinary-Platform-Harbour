// Generated Code Do Not Modify
// package org.allbinary.business.time.created
#include "hbclass.ch"

CREATE CLASS TimeCreated INHERIT JTime
   METHOD initFields_TimeCreated()
   METHOD jinit_TimeCreated_1_String(l_time)
   METHOD jinit_TimeCreated_1_long(l_time)
   METHOD jinit_TimeCreated_1(a1)
ENDCLASS

CREATE CLASS TimeCreated_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeCreated_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeCreated_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeCreated_jstatics
   RETURN Self

METHOD initFields_TimeCreated() CLASS TimeCreated
   TimeCreated_jcls()
   RETURN Self

    
METHOD jinit_TimeCreated_1_String(l_time) CLASS TimeCreated
        ::JTime:jinit_JTime_1( Long_jcls():parseLong_1( l_time ) )
        ::initFields_TimeCreated()
   RETURN Self

    
METHOD jinit_TimeCreated_1_long(l_time) CLASS TimeCreated
        ::JTime:jinit_JTime_1( l_time )
        ::initFields_TimeCreated()
   RETURN Self


METHOD jinit_TimeCreated_1(a1) CLASS TimeCreated
    IF JR_IsInt(a1)
        RETURN ::jinit_TimeCreated_1_long(a1)
    ENDIF
    IF JR_IsStr(a1)
        RETURN ::jinit_TimeCreated_1_String(a1)
    ENDIF
    RETURN ::jinit_TimeCreated_1_long(a1)


