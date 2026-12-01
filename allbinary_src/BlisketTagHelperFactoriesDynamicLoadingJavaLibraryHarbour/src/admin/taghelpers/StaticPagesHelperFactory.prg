// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StaticPagesHelperFactory INHERIT JObject
   METHOD initFields_StaticPagesHelperFactory()
   METHOD jifaces()
   METHOD jinit_StaticPagesHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StaticPagesHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.StaticPagesHelper"
   VAR f_FACTORYNAME INIT e"StaticPagesHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StaticPagesHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StaticPagesHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StaticPagesHelperFactory_jstatics
   RETURN Self

METHOD initFields_StaticPagesHelperFactory() CLASS StaticPagesHelperFactory
   StaticPagesHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StaticPagesHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_StaticPagesHelperFactory_0() CLASS StaticPagesHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StaticPagesHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StaticPagesHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StaticPagesHelperFactory_jcls():f_FACTORYNAME, StaticPagesHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



