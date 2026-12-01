// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.view.editor
#include "hbclass.ch"

CREATE CLASS ViewEditorWebStoreAdminUser INHERIT User
   MESSAGE initFields_ViewEditorWebStoreAdminUser METHOD jm1()
   METHOD jinit_ViewEditorWebStoreAdminUser_0()
   METHOD jinit_ViewEditorWebStoreAdminUser_1(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS ViewEditorWebStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewEditorWebStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewEditorWebStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewEditorWebStoreAdminUser_jstatics
   RETURN Self

METHOD jm1() CLASS ViewEditorWebStoreAdminUser
   ViewEditorWebStoreAdminUser_jcls()
   RETURN Self

    
METHOD jinit_ViewEditorWebStoreAdminUser_0() CLASS ViewEditorWebStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_ViewEditorWebStoreAdminUser()
   RETURN Self

    
METHOD jinit_ViewEditorWebStoreAdminUser_1(l_userHashMap) CLASS ViewEditorWebStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_ViewEditorWebStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS ViewEditorWebStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS ViewEditorWebStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



