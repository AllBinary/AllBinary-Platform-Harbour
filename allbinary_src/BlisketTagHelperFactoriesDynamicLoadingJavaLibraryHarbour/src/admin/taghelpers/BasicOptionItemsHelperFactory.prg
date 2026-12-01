// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicOptionItemsHelperFactory INHERIT JObject
   MESSAGE initFields_BasicOptionItemsHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicOptionItemsHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicOptionItemsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasicOptionItemsHelper"
   VAR f_FACTORYNAME INIT e"BasicOptionItemsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicOptionItemsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicOptionItemsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicOptionItemsHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicOptionItemsHelperFactory
   BasicOptionItemsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicOptionItemsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS BasicOptionItemsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicOptionItemsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicOptionItemsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasicOptionItemsHelperFactory_jcls():f_FACTORYNAME, BasicOptionItemsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



