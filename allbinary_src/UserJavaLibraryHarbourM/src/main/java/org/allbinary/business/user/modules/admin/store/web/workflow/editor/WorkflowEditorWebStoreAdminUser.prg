// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.workflow.editor
#include "hbclass.ch"

CREATE CLASS WorkflowEditorWebStoreAdminUser INHERIT User
   MESSAGE initFields_WorkflowEditorWebStoreAdminUser METHOD jm1()
   MESSAGE jinit_WorkflowEditorWebStoreAdminUser_0 METHOD jm2()
   MESSAGE jinit_WorkflowEditorWebStoreAdminUser_1 METHOD jm3(l_userHashMap)
   METHOD validateSession_1(l_weblisketSession)
   METHOD updateSession_1(l_weblisketSession)
ENDCLASS

CREATE CLASS WorkflowEditorWebStoreAdminUser_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkflowEditorWebStoreAdminUser_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkflowEditorWebStoreAdminUser_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkflowEditorWebStoreAdminUser_jstatics
   RETURN Self

METHOD jm1() CLASS WorkflowEditorWebStoreAdminUser
   WorkflowEditorWebStoreAdminUser_jcls()
   RETURN Self

    
METHOD jm2() CLASS WorkflowEditorWebStoreAdminUser
        ::User:jinit_User_0(  )
        ::initFields_WorkflowEditorWebStoreAdminUser()
   RETURN Self

    
METHOD jm3(l_userHashMap) CLASS WorkflowEditorWebStoreAdminUser
        ::User:jinit_User_1( l_userHashMap )
        ::initFields_WorkflowEditorWebStoreAdminUser()
   RETURN Self

    
METHOD validateSession_1(l_weblisketSession) CLASS WorkflowEditorWebStoreAdminUser
        ::User:validateSession_1( l_weblisketSession )
        ::updateSession_1( l_weblisketSession )
    RETURN NIL

    
METHOD updateSession_1(l_weblisketSession) CLASS WorkflowEditorWebStoreAdminUser
        l_weblisketSession:setStoreName_1( ::getPermissions_0() )
    RETURN NIL



