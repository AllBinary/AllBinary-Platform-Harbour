// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CustomItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_CustomItemsRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CustomItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CustomItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.CustomItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"CustomItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CustomItemsRequestHelperFactory
   CustomItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CustomItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS CustomItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CustomItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CustomItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( CustomItemsRequestHelperFactory_jcls():f_FACTORYNAME, CustomItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



