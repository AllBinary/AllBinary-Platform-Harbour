// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order
#include "hbclass.ch"

CREATE CLASS OrderStoreAdminUser INHERIT User
   METHOD initFields_OrderStoreAdminUser()
   METHOD jinit_OrderStoreAdminUser_0()
   METHOD jinit_OrderStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS OrderStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_OrderStoreAdminUser() CLASS OrderStoreAdminUser
   OrderStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_OrderStoreAdminUser_0() CLASS OrderStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_OrderStoreAdminUser()
   RETURN Self

    
METHOD jinit_OrderStoreAdminUser_1(l_userHashMap) CLASS OrderStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_OrderStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS OrderStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS OrderStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



