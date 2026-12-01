// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.adjust
#include "hbclass.ch"

CREATE CLASS AdjustOrderStoreAdminUser INHERIT User
   METHOD initFields_AdjustOrderStoreAdminUser()
   METHOD jinit_AdjustOrderStoreAdminUser_0()
   METHOD jinit_AdjustOrderStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS AdjustOrderStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustOrderStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustOrderStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustOrderStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_AdjustOrderStoreAdminUser() CLASS AdjustOrderStoreAdminUser
   AdjustOrderStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_AdjustOrderStoreAdminUser_0() CLASS AdjustOrderStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_AdjustOrderStoreAdminUser()
   RETURN Self

    
METHOD jinit_AdjustOrderStoreAdminUser_1(l_userHashMap) CLASS AdjustOrderStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_AdjustOrderStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS AdjustOrderStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS AdjustOrderStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



