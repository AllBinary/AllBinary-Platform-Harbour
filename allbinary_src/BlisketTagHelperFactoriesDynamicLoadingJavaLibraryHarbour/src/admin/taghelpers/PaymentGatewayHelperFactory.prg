// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentGatewayHelperFactory INHERIT JObject
   MESSAGE initFields_PaymentGatewayHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_PaymentGatewayHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentGatewayHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PaymentGatewayHelper"
   VAR f_FACTORYNAME INIT e"PaymentGatewayFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentGatewayHelperFactory
   PaymentGatewayHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentGatewayHelperFactory_0() CLASS PaymentGatewayHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentGatewayHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentGatewayHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PaymentGatewayHelperFactory_jcls():f_FACTORYNAME, PaymentGatewayHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



