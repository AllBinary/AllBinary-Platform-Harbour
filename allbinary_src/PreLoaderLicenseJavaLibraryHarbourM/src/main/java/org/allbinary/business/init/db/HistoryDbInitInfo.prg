// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS HistoryDbInitInfo INHERIT DbInitInfo
   METHOD initFields_HistoryDbInitInfo()
   METHOD jinit_HistoryDbInitInfo_0()
   METHOD jinit_HistoryDbInitInfo_1(l_read)
ENDCLASS

CREATE CLASS HistoryDbInitInfo_jstatics
   VAR f_INITFILE INIT e"historydbinitdata.dat"
   METHOD jclinit()
ENDCLASS

FUNCTION HistoryDbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HistoryDbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HistoryDbInitInfo_jstatics
   RETURN Self

METHOD initFields_HistoryDbInitInfo() CLASS HistoryDbInitInfo
   HistoryDbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_HistoryDbInitInfo_0() CLASS HistoryDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( HistoryDbInitInfo_jcls():f_INITFILE, .T. )
        ::initFields_HistoryDbInitInfo()
   RETURN Self

    
METHOD jinit_HistoryDbInitInfo_1(l_read) CLASS HistoryDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( HistoryDbInitInfo_jcls():f_INITFILE, l_read )
        ::initFields_HistoryDbInitInfo()
   RETURN Self



