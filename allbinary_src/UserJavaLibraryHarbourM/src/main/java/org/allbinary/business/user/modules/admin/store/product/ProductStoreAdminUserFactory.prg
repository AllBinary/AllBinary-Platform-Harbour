// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.product
#include "hbclass.ch"

CREATE CLASS ProductStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_ProductStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ProductStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS ProductStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProductStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProductStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProductStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ProductStoreAdminUserFactory
   ProductStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ProductStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ProductStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ProductStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ProductStoreAdminUserFactory
        RETURN ProductStoreAdminUser():jinit_ProductStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS ProductStoreAdminUserFactory
        RETURN ProductStoreAdminUser():jinit_ProductStoreAdminUser_1( l_hashMap )



