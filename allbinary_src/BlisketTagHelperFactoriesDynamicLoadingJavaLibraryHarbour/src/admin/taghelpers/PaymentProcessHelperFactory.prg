// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentProcessHelperFactory INHERIT JObject
   MESSAGE initFields_PaymentProcessHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_PaymentProcessHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentProcessHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PaymentProcessHelper"
   VAR f_FACTORYNAME INIT e"PaymentProcessFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentProcessHelperFactory
   PaymentProcessHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentProcessHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentProcessHelperFactory_0() CLASS PaymentProcessHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentProcessHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentProcessHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PaymentProcessHelperFactory_jcls():f_FACTORYNAME, PaymentProcessHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



