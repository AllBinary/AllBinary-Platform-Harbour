// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS LogDbInitInfo INHERIT DbInitInfo
   METHOD initFields_LogDbInitInfo()
   METHOD jinit_LogDbInitInfo_0()
   METHOD jinit_LogDbInitInfo_1(l_read)
ENDCLASS

CREATE CLASS LogDbInitInfo_jstatics
   VAR f_INITFILE INIT e"logdbinitdata.dat"
   METHOD jclinit()
ENDCLASS

FUNCTION LogDbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogDbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogDbInitInfo_jstatics
   RETURN Self

METHOD initFields_LogDbInitInfo() CLASS LogDbInitInfo
   LogDbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_LogDbInitInfo_0() CLASS LogDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( LogDbInitInfo_jcls():f_INITFILE, .T. )
        ::initFields_LogDbInitInfo()
   RETURN Self

    
METHOD jinit_LogDbInitInfo_1(l_read) CLASS LogDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( LogDbInitInfo_jcls():f_INITFILE, l_read )
        ::initFields_LogDbInitInfo()
   RETURN Self



