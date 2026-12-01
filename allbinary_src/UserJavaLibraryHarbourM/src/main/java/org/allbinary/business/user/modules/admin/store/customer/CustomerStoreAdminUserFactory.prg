// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.customer
#include "hbclass.ch"

CREATE CLASS CustomerStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_CustomerStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CustomerStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS CustomerStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomerStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomerStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomerStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CustomerStoreAdminUserFactory
   CustomerStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CustomerStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS CustomerStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomerStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CustomerStoreAdminUserFactory
        RETURN CustomerStoreAdminUser():jinit_CustomerStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS CustomerStoreAdminUserFactory
        RETURN CustomerStoreAdminUser():jinit_CustomerStoreAdminUser_1( l_hashMap )



