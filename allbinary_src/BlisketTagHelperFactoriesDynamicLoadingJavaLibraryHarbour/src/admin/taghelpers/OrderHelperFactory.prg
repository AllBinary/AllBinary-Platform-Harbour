// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHelperFactory INHERIT JObject
   METHOD initFields_OrderHelperFactory()
   METHOD jifaces()
   METHOD jinit_OrderHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS OrderHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.OrderHelper"
   VAR f_FACTORYNAME INIT e"OrderHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHelperFactory_jstatics
   RETURN Self

METHOD initFields_OrderHelperFactory() CLASS OrderHelperFactory
   OrderHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS OrderHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_OrderHelperFactory_0() CLASS OrderHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_OrderHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS OrderHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( OrderHelperFactory_jcls():f_FACTORYNAME, OrderHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



