// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.workflow.editor
#include "hbclass.ch"

CREATE CLASS WorkflowEditorWebStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_WorkflowEditorWebStor_34dbb4361a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_WorkflowEditorWebStoreAdmi_7eb3589d04 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS WorkflowEditorWebStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkflowEditorWebStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkflowEditorWebStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkflowEditorWebStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS WorkflowEditorWebStoreAdminUserFactory
   WorkflowEditorWebStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WorkflowEditorWebStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS WorkflowEditorWebStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WorkflowEditorWebStor_34dbb4361a()
   RETURN Self

    
METHOD getInstance_0() CLASS WorkflowEditorWebStoreAdminUserFactory
        RETURN WorkflowEditorWebStoreAdminUser():jinit_WorkflowEditorWebStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS WorkflowEditorWebStoreAdminUserFactory
        RETURN WorkflowEditorWebStoreAdminUser():jinit_WorkflowEditorWebStoreAdminUser_1( l_hashMap )



