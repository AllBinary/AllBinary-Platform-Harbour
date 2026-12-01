// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoRequestHelperFactory INHERIT JObject
   MESSAGE initFields_TransformInfoRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.transform.info.TransformInfoRequestHelper"
   VAR f_FACTORYNAME INIT e"TransformInfoRequestHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoRequestHelperFactory
   TransformInfoRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS TransformInfoRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TransformInfoRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( TransformInfoRequestHelperFactory_jcls():f_FACTORYNAME, TransformInfoRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



