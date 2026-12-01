// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS BasicTextEmailHelperFactory INHERIT JObject
   MESSAGE initFields_BasicTextEmailHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BasicTextEmailHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS BasicTextEmailHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.BasicTextEmailHelper"
   VAR f_FACTORYNAME INIT e"BasicTextEmailHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextEmailHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextEmailHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextEmailHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicTextEmailHelperFactory
   BasicTextEmailHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicTextEmailHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicTextEmailHelperFactory_0() CLASS BasicTextEmailHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicTextEmailHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS BasicTextEmailHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( BasicTextEmailHelperFactory_jcls():f_FACTORYNAME, BasicTextEmailHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



