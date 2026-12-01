// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web
#include "hbclass.ch"

CREATE CLASS WebStoreAdminUser INHERIT User
   METHOD initFields_WebStoreAdminUser()
   METHOD jinit_WebStoreAdminUser_0()
   METHOD jinit_WebStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS WebStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WebStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WebStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WebStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_WebStoreAdminUser() CLASS WebStoreAdminUser
   WebStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_WebStoreAdminUser_0() CLASS WebStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_WebStoreAdminUser()
   RETURN Self

    
METHOD jinit_WebStoreAdminUser_1(l_userHashMap) CLASS WebStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_WebStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS WebStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS WebStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



