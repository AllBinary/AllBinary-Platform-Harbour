// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsHelperFactory INHERIT JObject
   METHOD initFields_StoreFrontsHelperFactory()
   METHOD jifaces()
   METHOD jinit_StoreFrontsHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontsHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.StoreFrontsHelper"
   VAR f_FACTORYNAME INIT e"StoreFrontsHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsHelperFactory_jstatics
   RETURN Self

METHOD initFields_StoreFrontsHelperFactory() CLASS StoreFrontsHelperFactory
   StoreFrontsHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontsHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreFrontsHelperFactory_0() CLASS StoreFrontsHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontsHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontsHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StoreFrontsHelperFactory_jcls():f_FACTORYNAME, StoreFrontsHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



