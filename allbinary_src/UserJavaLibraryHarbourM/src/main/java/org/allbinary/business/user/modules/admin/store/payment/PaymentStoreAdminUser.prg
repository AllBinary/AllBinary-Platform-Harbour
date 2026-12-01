// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.payment
#include "hbclass.ch"

CREATE CLASS PaymentStoreAdminUser INHERIT User
   METHOD initFields_PaymentStoreAdminUser()
   METHOD jinit_PaymentStoreAdminUser_0()
   METHOD jinit_PaymentStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS PaymentStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_PaymentStoreAdminUser() CLASS PaymentStoreAdminUser
   PaymentStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_PaymentStoreAdminUser_0() CLASS PaymentStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_PaymentStoreAdminUser()
   RETURN Self

    
METHOD jinit_PaymentStoreAdminUser_1(l_userHashMap) CLASS PaymentStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_PaymentStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS PaymentStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS PaymentStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



