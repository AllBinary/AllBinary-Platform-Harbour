// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.product
#include "hbclass.ch"

CREATE CLASS ProductStoreAdminUser INHERIT User
   METHOD initFields_ProductStoreAdminUser()
   METHOD jinit_ProductStoreAdminUser_0()
   METHOD jinit_ProductStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS ProductStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProductStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProductStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProductStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_ProductStoreAdminUser() CLASS ProductStoreAdminUser
   ProductStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_ProductStoreAdminUser_0() CLASS ProductStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_ProductStoreAdminUser()
   RETURN Self

    
METHOD jinit_ProductStoreAdminUser_1(l_userHashMap) CLASS ProductStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_ProductStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS ProductStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS ProductStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



