// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS StaticPagesDbInitInfo INHERIT DbInitInfo
   METHOD initFields_StaticPagesDbInitInfo()
   METHOD jinit_StaticPagesDbInitInfo_0()
   METHOD jinit_StaticPagesDbInitInfo_1(l_read)
ENDCLASS

CREATE CLASS StaticPagesDbInitInfo_jstatics
   VAR f_INITFILE INIT e"staticpagesbinitdata.dat"
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesDbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesDbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesDbInitInfo_jstatics
   RETURN Self

METHOD initFields_StaticPagesDbInitInfo() CLASS StaticPagesDbInitInfo
   StaticPagesDbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_StaticPagesDbInitInfo_0() CLASS StaticPagesDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( StaticPagesDbInitInfo_jcls():f_INITFILE, .T. )
        ::initFields_StaticPagesDbInitInfo()
   RETURN Self

    
METHOD jinit_StaticPagesDbInitInfo_1(l_read) CLASS StaticPagesDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( StaticPagesDbInitInfo_jcls():f_INITFILE, l_read )
        ::initFields_StaticPagesDbInitInfo()
   RETURN Self



