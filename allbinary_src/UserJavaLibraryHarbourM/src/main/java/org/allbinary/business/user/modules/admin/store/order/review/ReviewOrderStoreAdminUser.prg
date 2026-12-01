// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.review
#include "hbclass.ch"

CREATE CLASS ReviewOrderStoreAdminUser INHERIT User
   METHOD initFields_ReviewOrderStoreAdminUser()
   METHOD jinit_ReviewOrderStoreAdminUser_0()
   METHOD jinit_ReviewOrderStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS ReviewOrderStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReviewOrderStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReviewOrderStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReviewOrderStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_ReviewOrderStoreAdminUser() CLASS ReviewOrderStoreAdminUser
   ReviewOrderStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_ReviewOrderStoreAdminUser_0() CLASS ReviewOrderStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_ReviewOrderStoreAdminUser()
   RETURN Self

    
METHOD jinit_ReviewOrderStoreAdminUser_1(l_userHashMap) CLASS ReviewOrderStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_ReviewOrderStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS ReviewOrderStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS ReviewOrderStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



