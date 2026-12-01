// Generated Code Do Not Modify
// package org.allbinary.business.time.modified
#include "hbclass.ch"

CREATE CLASS TimeLastModified INHERIT JTime
   METHOD initFields_TimeLastModified()
   METHOD jinit_TimeLastModified_1_String(l_time)
   METHOD jinit_TimeLastModified_1_long(l_time)
   METHOD jinit_TimeLastModified_1(a1)
ENDCLASS

CREATE CLASS TimeLastModified_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TimeLastModified_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TimeLastModified_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TimeLastModified_jstatics
   RETURN Self

METHOD initFields_TimeLastModified() CLASS TimeLastModified
   TimeLastModified_jcls()
   RETURN Self

    
METHOD jinit_TimeLastModified_1_String(l_time) CLASS TimeLastModified
        ::JTime:jinit_JTime_1( Long_jcls():parseLong_1( l_time ) )
        ::initFields_TimeLastModified()
   RETURN Self

    
METHOD jinit_TimeLastModified_1_long(l_time) CLASS TimeLastModified
        ::JTime:jinit_JTime_1( l_time )
        ::initFields_TimeLastModified()
   RETURN Self


METHOD jinit_TimeLastModified_1(a1) CLASS TimeLastModified
    IF JR_IsInt(a1)
        RETURN ::jinit_TimeLastModified_1_long(a1)
    ENDIF
    IF JR_IsStr(a1)
        RETURN ::jinit_TimeLastModified_1_String(a1)
    ENDIF
    RETURN ::jinit_TimeLastModified_1_long(a1)


