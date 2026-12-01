// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS InitHelperFactory INHERIT JObject
   METHOD initFields_InitHelperFactory()
   METHOD jifaces()
   METHOD jinit_InitHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS InitHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.InitHelper"
   VAR f_FACTORYNAME INIT e"InitHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION InitHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitHelperFactory_jstatics
   RETURN Self

METHOD initFields_InitHelperFactory() CLASS InitHelperFactory
   InitHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS InitHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_InitHelperFactory_0() CLASS InitHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InitHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS InitHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( InitHelperFactory_jcls():f_FACTORYNAME, InitHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



