// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.adjust
#include "hbclass.ch"

CREATE CLASS AdjustOrderStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_AdjustOrderStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AdjustOrderStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS AdjustOrderStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdjustOrderStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdjustOrderStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdjustOrderStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AdjustOrderStoreAdminUserFactory
   AdjustOrderStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS AdjustOrderStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS AdjustOrderStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AdjustOrderStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AdjustOrderStoreAdminUserFactory
        RETURN AdjustOrderStoreAdminUser():jinit_AdjustOrderStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS AdjustOrderStoreAdminUserFactory
        RETURN AdjustOrderStoreAdminUser():jinit_AdjustOrderStoreAdminUser_1( l_hashMap )



