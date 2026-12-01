// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS ShippingHelperFactory INHERIT JObject
   METHOD initFields_ShippingHelperFactory()
   METHOD jifaces()
   METHOD jinit_ShippingHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS ShippingHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.ShippingHelper"
   VAR f_FACTORYNAME INIT e"ShippingHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingHelperFactory_jstatics
   RETURN Self

METHOD initFields_ShippingHelperFactory() CLASS ShippingHelperFactory
   ShippingHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ShippingHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_ShippingHelperFactory_0() CLASS ShippingHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ShippingHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS ShippingHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( ShippingHelperFactory_jcls():f_FACTORYNAME, ShippingHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



