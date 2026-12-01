// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store
#include "hbclass.ch"

CREATE CLASS StoreAdminUserFactory INHERIT JObject
   METHOD initFields_StoreAdminUserFactory()
   METHOD jifaces()
   METHOD jinit_StoreAdminUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS StoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreAdminUserFactory_jstatics
   RETURN Self

METHOD initFields_StoreAdminUserFactory() CLASS StoreAdminUserFactory
   StoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreAdminUserFactory_0() CLASS StoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreAdminUserFactory
        RETURN StoreAdminUser():jinit_StoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS StoreAdminUserFactory
        RETURN StoreAdminUser():jinit_StoreAdminUser_1( l_hashMap )



