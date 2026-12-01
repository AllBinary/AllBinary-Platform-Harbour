// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasketRequestHelperFactory INHERIT JObject
   MESSAGE initFields_BasketRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BasketRequestHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasketRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasketRequestHelper"
   VAR f_FACTORYNAME INIT e"BasketRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasketRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasketRequestHelperFactory
   BasketRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasketRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_BasketRequestHelperFactory_0() CLASS BasketRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasketRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasketRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasketRequestHelperFactory_jcls():f_FACTORYNAME, BasketRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



