// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_BasicOptionItemsReque_ac0a332e3b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicOptionItemsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicOptionItemsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasicOptionItemsRequestHelper"
   VAR f_FACTORYNAME INIT e"BasicOptionItemsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsRequestHelperFactory
   BasicOptionItemsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicOptionItemsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS BasicOptionItemsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicOptionItemsReque_ac0a332e3b()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicOptionItemsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasicOptionItemsRequestHelperFactory_jcls():f_FACTORYNAME, BasicOptionItemsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



