// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.ship
#include "hbclass.ch"

CREATE CLASS ShipOrderStoreAdminUser INHERIT User
   METHOD initFields_ShipOrderStoreAdminUser()
   METHOD jinit_ShipOrderStoreAdminUser_0()
   METHOD jinit_ShipOrderStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS ShipOrderStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShipOrderStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShipOrderStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShipOrderStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_ShipOrderStoreAdminUser() CLASS ShipOrderStoreAdminUser
   ShipOrderStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_ShipOrderStoreAdminUser_0() CLASS ShipOrderStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_ShipOrderStoreAdminUser()
   RETURN Self

    
METHOD jinit_ShipOrderStoreAdminUser_1(l_userHashMap) CLASS ShipOrderStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_ShipOrderStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS ShipOrderStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS ShipOrderStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



