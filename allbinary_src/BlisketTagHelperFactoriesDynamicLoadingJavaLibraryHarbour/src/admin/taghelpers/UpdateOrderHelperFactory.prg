// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS UpdateOrderHelperFactory INHERIT JObject
   METHOD initFields_UpdateOrderHelperFactory()
   METHOD jifaces()
   METHOD jinit_UpdateOrderHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS UpdateOrderHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.UpdateOrderHelper"
   VAR f_FACTORYNAME INIT e"UpdateOrderHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateOrderHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateOrderHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateOrderHelperFactory_jstatics
   RETURN Self

METHOD initFields_UpdateOrderHelperFactory() CLASS UpdateOrderHelperFactory
   UpdateOrderHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS UpdateOrderHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_UpdateOrderHelperFactory_0() CLASS UpdateOrderHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UpdateOrderHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS UpdateOrderHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( UpdateOrderHelperFactory_jcls():f_FACTORYNAME, UpdateOrderHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



