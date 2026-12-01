// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.admin.store.payment
#include "hbclass.ch"

CREATE CLASS PaymentStoreAdminUserFactory INHERIT JObject
   MESSAGE initFields_PaymentStoreAdminUserFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PaymentStoreAdminUserFactory_0 METHOD jm2()
   METHOD getInstance_0()
   METHOD getInstance_1(l_hashMap)
ENDCLASS

CREATE CLASS PaymentStoreAdminUserFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentStoreAdminUserFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentStoreAdminUserFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentStoreAdminUserFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentStoreAdminUserFactory
   PaymentStoreAdminUserFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentStoreAdminUserFactory
   RETURN " UserFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PaymentStoreAdminUserFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentStoreAdminUserFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS PaymentStoreAdminUserFactory
        RETURN PaymentStoreAdminUser():jinit_PaymentStoreAdminUser_0()

    
METHOD getInstance_1(l_hashMap) CLASS PaymentStoreAdminUserFactory
        RETURN PaymentStoreAdminUser():jinit_PaymentStoreAdminUser_1( l_hashMap )



