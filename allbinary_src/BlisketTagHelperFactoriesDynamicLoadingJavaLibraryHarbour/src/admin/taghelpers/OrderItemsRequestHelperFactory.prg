// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_OrderItemsRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_OrderItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.OrderItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"OrderItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OrderItemsRequestHelperFactory
   OrderItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS OrderItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( OrderItemsRequestHelperFactory_jcls():f_FACTORYNAME, OrderItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



