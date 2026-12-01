// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS UserDbInitInfo INHERIT DbInitInfo
   METHOD initFields_UserDbInitInfo()
   METHOD jinit_UserDbInitInfo_0()
   METHOD jinit_UserDbInitInfo_1(l_read)
ENDCLASS

CREATE CLASS UserDbInitInfo_jstatics
   VAR f_INITFILE INIT e"userdbinitdata.dat"
   METHOD jclinit()
ENDCLASS

FUNCTION UserDbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserDbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserDbInitInfo_jstatics
   RETURN Self

METHOD initFields_UserDbInitInfo() CLASS UserDbInitInfo
   UserDbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_UserDbInitInfo_0() CLASS UserDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( UserDbInitInfo_jcls():f_INITFILE, .T. )
        ::initFields_UserDbInitInfo()
   RETURN Self

    
METHOD jinit_UserDbInitInfo_1(l_read) CLASS UserDbInitInfo
        ::DbInitInfo:jinit_DbInitInfo_2( UserDbInitInfo_jcls():f_INITFILE, l_read )
        ::initFields_UserDbInitInfo()
   RETURN Self



