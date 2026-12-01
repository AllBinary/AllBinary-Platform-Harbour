// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_BasicGroupItemsReques_756cc8a2cb METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicGroupItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicGroupItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasicGroupItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"BasicGroupItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGroupItemsRequestHelperFactory
   BasicGroupItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicGroupItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS BasicGroupItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGroupItemsReques_756cc8a2cb()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicGroupItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasicGroupItemsRequestHelperFactory_jcls():f_FACTORYNAME, BasicGroupItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



