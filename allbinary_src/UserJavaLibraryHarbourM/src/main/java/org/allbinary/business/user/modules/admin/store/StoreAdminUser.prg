// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store
#include "hbclass.ch"

CREATE CLASS StoreAdminUser INHERIT User
   METHOD initFields_StoreAdminUser()
   METHOD jinit_StoreAdminUser_0()
   METHOD jinit_StoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS StoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreAdminUser_jstatics
   RETURN Self

METHOD initFields_StoreAdminUser() CLASS StoreAdminUser
   StoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_StoreAdminUser_0() CLASS StoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_StoreAdminUser()
   RETURN Self

    
METHOD jinit_StoreAdminUser_1(l_userHashMap) CLASS StoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_StoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS StoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS StoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



