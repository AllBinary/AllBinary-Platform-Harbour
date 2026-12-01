// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasketHelperFactory INHERIT JObject
   METHOD initFields_BasketHelperFactory()
   METHOD jifaces()
   METHOD jinit_BasketHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasketHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasketHelper"
   VAR f_FACTORYNAME INIT e"BasketHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasketHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasketHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasketHelperFactory_jstatics
   RETURN Self

METHOD initFields_BasketHelperFactory() CLASS BasketHelperFactory
   BasketHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasketHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_BasketHelperFactory_0() CLASS BasketHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasketHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasketHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasketHelperFactory_jcls():f_FACTORYNAME, BasketHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



