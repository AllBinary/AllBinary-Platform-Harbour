// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin
#include "hbclass.ch"

CREATE CLASS AdminUser INHERIT User
   METHOD initFields_AdminUser()
   METHOD jinit_AdminUser_0()
   METHOD jinit_AdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS AdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminUser_jstatics
   RETURN Self

METHOD initFields_AdminUser() CLASS AdminUser
   AdminUser_jcls()
   RETURN Self

    
METHOD jinit_AdminUser_0() CLASS AdminUser
        ::User:jinit_User_0(  )
        ::initFields_AdminUser()
   RETURN Self

    
METHOD jinit_AdminUser_1(l_userHashMap) CLASS AdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_AdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS AdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS AdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



