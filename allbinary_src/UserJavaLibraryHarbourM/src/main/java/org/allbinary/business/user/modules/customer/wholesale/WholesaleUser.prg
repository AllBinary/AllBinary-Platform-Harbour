// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.customer.wholesale
#include "hbclass.ch"

CREATE CLASS WholesaleUser INHERIT User
   METHOD initFields_WholesaleUser()
   METHOD jinit_WholesaleUser_0()
   METHOD jinit_WholesaleUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS WholesaleUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WholesaleUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WholesaleUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WholesaleUser_jstatics
   RETURN Self

METHOD initFields_WholesaleUser() CLASS WholesaleUser
   WholesaleUser_jcls()
   RETURN Self

    
METHOD jinit_WholesaleUser_0() CLASS WholesaleUser
        ::User:jinit_User_0(  )
        ::initFields_WholesaleUser()
   RETURN Self

    
METHOD jinit_WholesaleUser_1(l_userHashMap) CLASS WholesaleUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_WholesaleUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS WholesaleUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS WholesaleUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



