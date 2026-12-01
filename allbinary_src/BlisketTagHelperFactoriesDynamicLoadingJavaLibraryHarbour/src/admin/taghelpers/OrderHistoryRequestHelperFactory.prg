// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHistoryRequestHelperFactory INHERIT JObject
   MESSAGE initFields_OrderHistoryRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_OrderHistoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHistoryRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.OrderHistoryRequestHelper"
   VAR f_FACTORYNAME INIT e"OrderHistoryRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OrderHistoryRequestHelperFactory
   OrderHistoryRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderHistoryRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS OrderHistoryRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHistoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHistoryRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( OrderHistoryRequestHelperFactory_jcls():f_FACTORYNAME, OrderHistoryRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



