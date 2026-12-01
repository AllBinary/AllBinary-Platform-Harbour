// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentHelperFactory INHERIT JObject
   METHOD initFields_PaymentHelperFactory()
   METHOD jifaces()
   METHOD jinit_PaymentHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS PaymentHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.PaymentHelper"
   VAR f_FACTORYNAME INIT e"PaymentHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentHelperFactory_jstatics
   RETURN Self

METHOD initFields_PaymentHelperFactory() CLASS PaymentHelperFactory
   PaymentHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS PaymentHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_PaymentHelperFactory_0() CLASS PaymentHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS PaymentHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( PaymentHelperFactory_jcls():f_FACTORYNAME, PaymentHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



