// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontHelperFactory INHERIT JObject
   METHOD initFields_StoreFrontHelperFactory()
   METHOD jifaces()
   METHOD jinit_StoreFrontHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.StoreFrontHelper"
   VAR f_FACTORYNAME INIT e"StoreFrontHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontHelperFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontHelperFactory() CLASS StoreFrontHelperFactory
   StoreFrontHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreFrontHelperFactory_0() CLASS StoreFrontHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StoreFrontHelperFactory_jcls():f_FACTORYNAME, StoreFrontHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



