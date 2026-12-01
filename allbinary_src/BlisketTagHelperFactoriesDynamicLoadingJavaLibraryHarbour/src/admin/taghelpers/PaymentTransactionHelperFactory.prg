// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentTransactionHelperFactory INHERIT JObject
   MESSAGE initFields_PaymentTransactionHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PaymentTransactionHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentTransactionHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PaymentTransactionHelper"
   VAR f_FACTORYNAME INIT e"PaymentTransactionFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionHelperFactory
   PaymentTransactionHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentTransactionHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PaymentTransactionHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentTransactionHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PaymentTransactionHelperFactory_jcls():f_FACTORYNAME, PaymentTransactionHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



