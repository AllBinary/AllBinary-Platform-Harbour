// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS DbInitInfo INHERIT DbConnectionInfo
   METHOD initFields_DbInitInfo()
   METHOD jinit_DbInitInfo_2(l_initFileName, l_read)
   METHOD getUrl_0()
   METHOD write_0()
   METHOD load_0()
   METHOD setHasRead_1(l_value)
ENDCLASS

CREATE CLASS DbInitInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DbInitInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DbInitInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DbInitInfo_jstatics
   RETURN Self

METHOD initFields_DbInitInfo() CLASS DbInitInfo
   DbInitInfo_jcls()
   RETURN Self

    
METHOD jinit_DbInitInfo_2(l_initFileName, l_read) CLASS DbInitInfo
        ::DbConnectionInfo:jinit_DbConnectionInfo_0(  )
        ::initFields_DbInitInfo()
   RETURN Self

    
METHOD getUrl_0() CLASS DbInitInfo
   LOCAL l_url
        l_url := ::DbConnectionInfo:getUrl_0()
        PreLogUtil_jcls():put_3( ( e"Url: " + l_url ), Self, e"getUrl" )
        RETURN l_url

    
METHOD write_0() CLASS DbInitInfo
    RETURN NIL

    
METHOD load_0() CLASS DbInitInfo
    RETURN NIL

    
METHOD setHasRead_1(l_value) CLASS DbInitInfo
    RETURN NIL



