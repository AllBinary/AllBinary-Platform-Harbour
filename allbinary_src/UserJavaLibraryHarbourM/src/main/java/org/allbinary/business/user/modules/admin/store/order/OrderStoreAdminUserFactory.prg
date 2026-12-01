// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order
#include "hbclass.ch"

CREATE CLASS OrderStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_OrderStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_OrderStoreAdminUserFactory_0()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS OrderStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OrderStoreAdminUserFactory
   OrderStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_OrderStoreAdminUserFactory_0() CLASS OrderStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS OrderStoreAdminUserFactory
        RETURN OrderStoreAdminUser():jinit_OrderStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS OrderStoreAdminUserFactory
        RETURN OrderStoreAdminUser():jinit_OrderStoreAdminUser_1( l_hashMap )



