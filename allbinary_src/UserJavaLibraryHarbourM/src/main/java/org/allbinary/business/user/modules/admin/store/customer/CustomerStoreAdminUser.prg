// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.customer
#include "hbclass.ch"

CREATE CLASS CustomerStoreAdminUser INHERIT User
   METHOD initFields_CustomerStoreAdminUser()
   METHOD jinit_CustomerStoreAdminUser_0()
   METHOD jinit_CustomerStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS CustomerStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomerStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomerStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomerStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_CustomerStoreAdminUser() CLASS CustomerStoreAdminUser
   CustomerStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_CustomerStoreAdminUser_0() CLASS CustomerStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_CustomerStoreAdminUser()
   RETURN Self

    
METHOD jinit_CustomerStoreAdminUser_1(l_userHashMap) CLASS CustomerStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_CustomerStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS CustomerStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS CustomerStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



