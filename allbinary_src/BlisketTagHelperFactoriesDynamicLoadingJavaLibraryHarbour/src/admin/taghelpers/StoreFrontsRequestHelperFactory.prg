// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS StoreFrontsRequestHelperFactory INHERIT JObject
   MESSAGE initFields_StoreFrontsRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreFrontsRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreFrontsRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.StoreFrontsRequestHelper"
   VAR f_FACTORYNAME INIT e"StoreFrontsRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontsRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontsRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontsRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StoreFrontsRequestHelperFactory
   StoreFrontsRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreFrontsRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS StoreFrontsRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreFrontsRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS StoreFrontsRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StoreFrontsRequestHelperFactory_jcls():f_FACTORYNAME, StoreFrontsRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



