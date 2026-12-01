// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StaticPagesRequestHelperFactory INHERIT JObject
   MESSAGE initFields_StaticPagesRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StaticPagesRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StaticPagesRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.StaticPagesRequestHelper"
   VAR f_FACTORYNAME INIT e"StaticPagesRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StaticPagesRequestHelperFactory
   StaticPagesRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StaticPagesRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS StaticPagesRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StaticPagesRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StaticPagesRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StaticPagesRequestHelperFactory_jcls():f_FACTORYNAME, StaticPagesRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



