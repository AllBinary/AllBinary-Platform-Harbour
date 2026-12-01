// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteHelperFactory INHERIT JObject
   METHOD initFields_QuoteHelperFactory()
   METHOD jifaces()
   METHOD jinit_QuoteHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS QuoteHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.QuoteHelper"
   VAR f_FACTORYNAME INIT e"QuoteHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteHelperFactory_jstatics
   RETURN Self

METHOD initFields_QuoteHelperFactory() CLASS QuoteHelperFactory
   QuoteHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS QuoteHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_QuoteHelperFactory_0() CLASS QuoteHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_QuoteHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS QuoteHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( QuoteHelperFactory_jcls():f_FACTORYNAME, QuoteHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



