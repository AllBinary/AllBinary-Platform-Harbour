// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryHelperFactory INHERIT JObject
   METHOD initFields_OrderHistoryHelperFactory()
   METHOD jifaces()
   METHOD jinit_OrderHistoryHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHistoryHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.OrderHistoryHelper"
   VAR f_FACTORYNAME INIT e"OrderHistoryHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryHelperFactory_jstatics
   RETURN Self

METHOD initFields_OrderHistoryHelperFactory() CLASS OrderHistoryHelperFactory
   OrderHistoryHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderHistoryHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_OrderHistoryHelperFactory_0() CLASS OrderHistoryHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHistoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHistoryHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( OrderHistoryHelperFactory_jcls():f_FACTORYNAME, OrderHistoryHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



