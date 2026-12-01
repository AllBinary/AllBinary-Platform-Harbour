// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS TagHelperFactory INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_TagHelperFactory()
   METHOD jifaces()
   METHOD jinit_TagHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TagHelperFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TagHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TagHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TagHelperFactory_jstatics
   RETURN Self

METHOD initFields_TagHelperFactory() CLASS TagHelperFactory
   TagHelperFactory_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TagHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

METHOD jinit_TagHelperFactory_0() CLASS TagHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TagHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TagHelperFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



