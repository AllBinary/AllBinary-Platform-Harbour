// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHelperFactory INHERIT JObject
   MESSAGE initFields_TransformInfoHelperFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_TransformInfoHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.transform.info.TransformInfoHelper"
   VAR f_FACTORYNAME INIT e"TransformInfoHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoHelperFactory
   TransformInfoHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS TransformInfoHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_TransformInfoHelperFactory_0() CLASS TransformInfoHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS TransformInfoHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( TransformInfoHelperFactory_jcls():f_FACTORYNAME, TransformInfoHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



