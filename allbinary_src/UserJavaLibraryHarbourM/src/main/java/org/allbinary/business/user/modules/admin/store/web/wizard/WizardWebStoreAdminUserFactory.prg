// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web.wizard
#include "hbclass.ch"

CREATE CLASS WizardWebStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_WizardWebStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_WizardWebStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS WizardWebStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WizardWebStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WizardWebStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WizardWebStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS WizardWebStoreAdminUserFactory
   WizardWebStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WizardWebStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS WizardWebStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WizardWebStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS WizardWebStoreAdminUserFactory
        RETURN WizardWebStoreAdminUser():jinit_WizardWebStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS WizardWebStoreAdminUserFactory
        RETURN WizardWebStoreAdminUser():jinit_WizardWebStoreAdminUser_1( l_hashMap )



