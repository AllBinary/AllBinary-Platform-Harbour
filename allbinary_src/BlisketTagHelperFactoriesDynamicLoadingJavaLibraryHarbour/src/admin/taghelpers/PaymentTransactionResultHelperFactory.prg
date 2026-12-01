// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentTransactionResultHelperFactory INHERIT JObject
   MESSAGE initFields_PaymentTransactionRes_51358c2236 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PaymentTransactionResultHe_0c23b0638e METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentTransactionResultHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PaymentTransactionResultHelper"
   VAR f_FACTORYNAME INIT e"PaymentTransactionResultFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionResultHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionResultHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionResultHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionResultHelperFactory
   PaymentTransactionResultHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentTransactionResultHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS PaymentTransactionResultHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionRes_51358c2236()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentTransactionResultHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PaymentTransactionResultHelperFactory_jcls():f_FACTORYNAME, PaymentTransactionResultHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



