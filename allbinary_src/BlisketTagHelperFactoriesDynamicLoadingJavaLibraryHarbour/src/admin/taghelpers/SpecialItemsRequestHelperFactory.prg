// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS SpecialItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_SpecialItemsRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpecialItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS SpecialItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.SpecialItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"SpecialItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialItemsRequestHelperFactory
   SpecialItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SpecialItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS SpecialItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialItemsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS SpecialItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( SpecialItemsRequestHelperFactory_jcls():f_FACTORYNAME, SpecialItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



