// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicGroupItemsHelperFactory INHERIT JObject
   MESSAGE initFields_BasicGroupItemsHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicGroupItemsHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicGroupItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasicGroupItemsHelper"
   VAR f_FACTORYNAME INIT e"BasicGroupItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGroupItemsHelperFactory
   BasicGroupItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicGroupItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS BasicGroupItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGroupItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicGroupItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasicGroupItemsHelperFactory_jcls():f_FACTORYNAME, BasicGroupItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



