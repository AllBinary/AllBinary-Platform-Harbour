// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CategoryHelperFactory INHERIT JObject
   METHOD initFields_CategoryHelperFactory()
   METHOD jifaces()
   METHOD jinit_CategoryHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CategoryHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.CategoryHelper"
   VAR f_FACTORYNAME INIT e"CategoryHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryHelperFactory_jstatics
   RETURN Self

METHOD initFields_CategoryHelperFactory() CLASS CategoryHelperFactory
   CategoryHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CategoryHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryHelperFactory_0() CLASS CategoryHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CategoryHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( CategoryHelperFactory_jcls():f_FACTORYNAME, CategoryHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



