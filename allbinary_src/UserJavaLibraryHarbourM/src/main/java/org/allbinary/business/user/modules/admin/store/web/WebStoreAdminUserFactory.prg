// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.web
#include "hbclass.ch"

CREATE CLASS WebStoreAdminUserFactory INHERIT JObject
   METHOD initFields_WebStoreAdminUserFactory()
   METHOD jifaces()
   METHOD jinit_WebStoreAdminUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS WebStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WebStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WebStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WebStoreAdminUserFactory_jstatics
   RETURN Self

METHOD initFields_WebStoreAdminUserFactory() CLASS WebStoreAdminUserFactory
   WebStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WebStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_WebStoreAdminUserFactory_0() CLASS WebStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WebStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS WebStoreAdminUserFactory
        RETURN WebStoreAdminUser():jinit_WebStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS WebStoreAdminUserFactory
        RETURN WebStoreAdminUser():jinit_WebStoreAdminUser_1( l_hashMap )



