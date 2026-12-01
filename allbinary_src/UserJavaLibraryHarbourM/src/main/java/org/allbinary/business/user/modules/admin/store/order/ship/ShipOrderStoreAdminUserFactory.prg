// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.ship
#include "hbclass.ch"

CREATE CLASS ShipOrderStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_ShipOrderStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ShipOrderStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS ShipOrderStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShipOrderStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShipOrderStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShipOrderStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ShipOrderStoreAdminUserFactory
   ShipOrderStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ShipOrderStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ShipOrderStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShipOrderStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ShipOrderStoreAdminUserFactory
        RETURN ShipOrderStoreAdminUser():jinit_ShipOrderStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS ShipOrderStoreAdminUserFactory
        RETURN ShipOrderStoreAdminUser():jinit_ShipOrderStoreAdminUser_1( l_hashMap )



