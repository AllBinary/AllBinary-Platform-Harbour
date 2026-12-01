// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.view.editor
#include "hbclass.ch"

CREATE CLASS ViewEditorWebStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_ViewEditorWebStoreAdm_dbaa53a300 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ViewEditorWebStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS ViewEditorWebStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewEditorWebStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewEditorWebStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewEditorWebStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ViewEditorWebStoreAdminUserFactory
   ViewEditorWebStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ViewEditorWebStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ViewEditorWebStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ViewEditorWebStoreAdm_dbaa53a300()
   RETURN Self

    
METHOD getInstance_0() CLASS ViewEditorWebStoreAdminUserFactory
        RETURN ViewEditorWebStoreAdminUser():jinit_ViewEditorWebStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS ViewEditorWebStoreAdminUserFactory
        RETURN ViewEditorWebStoreAdminUser():jinit_ViewEditorWebStoreAdminUser_1( l_hashMap )



