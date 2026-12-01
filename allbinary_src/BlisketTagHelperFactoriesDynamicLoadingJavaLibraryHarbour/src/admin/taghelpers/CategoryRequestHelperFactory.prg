// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS CategoryRequestHelperFactory INHERIT JObject
   MESSAGE initFields_CategoryRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CategoryRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS CategoryRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.CategoryRequestHelper"
   VAR f_FACTORYNAME INIT e"CategoryRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryRequestHelperFactory
   CategoryRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CategoryRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS CategoryRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS CategoryRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( CategoryRequestHelperFactory_jcls():f_FACTORYNAME, CategoryRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



