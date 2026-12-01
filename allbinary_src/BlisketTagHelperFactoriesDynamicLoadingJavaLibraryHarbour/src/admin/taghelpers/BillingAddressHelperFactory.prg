// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BillingAddressHelperFactory INHERIT JObject
   MESSAGE initFields_BillingAddressHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BillingAddressHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BillingAddressHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BillingAddressHelper"
   VAR f_FACTORYNAME INIT e"BillingAddressHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BillingAddressHelperFactory
   BillingAddressHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BillingAddressHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_BillingAddressHelperFactory_0() CLASS BillingAddressHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BillingAddressHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BillingAddressHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BillingAddressHelperFactory_jcls():f_FACTORYNAME, BillingAddressHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



