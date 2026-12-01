// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingAddressHelperFactory INHERIT JObject
   MESSAGE initFields_ShippingAddressHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ShippingAddressHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ShippingAddressHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.ShippingAddressHelper"
   VAR f_FACTORYNAME INIT e"ShippingAddressHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ShippingAddressHelperFactory
   ShippingAddressHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ShippingAddressHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS ShippingAddressHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingAddressHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ShippingAddressHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( ShippingAddressHelperFactory_jcls():f_FACTORYNAME, ShippingAddressHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



