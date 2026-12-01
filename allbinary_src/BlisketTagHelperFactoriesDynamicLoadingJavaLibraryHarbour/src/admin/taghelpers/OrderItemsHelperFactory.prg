// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderItemsHelperFactory INHERIT JObject
   METHOD initFields_OrderItemsHelperFactory()
   METHOD jifaces()
   METHOD jinit_OrderItemsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.OrderItemsHelper"
   VAR f_FACTORYNAME INIT e"OrderItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsHelperFactory_jstatics
   RETURN Self

METHOD initFields_OrderItemsHelperFactory() CLASS OrderItemsHelperFactory
   OrderItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_OrderItemsHelperFactory_0() CLASS OrderItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( OrderItemsHelperFactory_jcls():f_FACTORYNAME, OrderItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



