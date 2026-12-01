// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteRequestHelperFactory INHERIT JObject
   METHOD initFields_QuoteRequestHelperFactory()
   METHOD jifaces()
   METHOD jinit_QuoteRequestHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS QuoteRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.QuoteRequestHelper"
   VAR f_FACTORYNAME INIT e"QuodeRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestHelperFactory_jstatics
   RETURN Self

METHOD initFields_QuoteRequestHelperFactory() CLASS QuoteRequestHelperFactory
   QuoteRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS QuoteRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_QuoteRequestHelperFactory_0() CLASS QuoteRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS QuoteRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( QuoteRequestHelperFactory_jcls():f_FACTORYNAME, QuoteRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



