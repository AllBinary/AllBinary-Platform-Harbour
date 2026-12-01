// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.order.review
#include "hbclass.ch"

CREATE CLASS ReviewOrderStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_ReviewOrderStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ReviewOrderStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS ReviewOrderStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ReviewOrderStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ReviewOrderStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ReviewOrderStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ReviewOrderStoreAdminUserFactory
   ReviewOrderStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ReviewOrderStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ReviewOrderStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ReviewOrderStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ReviewOrderStoreAdminUserFactory
        RETURN ReviewOrderStoreAdminUser():jinit_ReviewOrderStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS ReviewOrderStoreAdminUserFactory
        RETURN ReviewOrderStoreAdminUser():jinit_ReviewOrderStoreAdminUser_1( l_hashMap )



