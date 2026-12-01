// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.wizard
#include "hbclass.ch"

CREATE CLASS WizardWebStoreAdminUser INHERIT User
   METHOD initFields_WizardWebStoreAdminUser()
   METHOD jinit_WizardWebStoreAdminUser_0()
   METHOD jinit_WizardWebStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS WizardWebStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WizardWebStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WizardWebStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WizardWebStoreAdminUser_jstatics
   RETURN Self

METHOD initFields_WizardWebStoreAdminUser() CLASS WizardWebStoreAdminUser
   WizardWebStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_WizardWebStoreAdminUser_0() CLASS WizardWebStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_WizardWebStoreAdminUser()
   RETURN Self

    
METHOD jinit_WizardWebStoreAdminUser_1(l_userHashMap) CLASS WizardWebStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_WizardWebStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS WizardWebStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS WizardWebStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



