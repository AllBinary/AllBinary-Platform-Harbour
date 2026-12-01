// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ViewHelperFactory INHERIT JObject
   METHOD initFields_ViewHelperFactory()
   METHOD jifaces()
   METHOD jinit_ViewHelperFactory_0()
   METHOD getInstance_2(l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS ViewHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.ViewHelper"
   VAR f_FACTORYNAME INIT e"taghelpers.ViewHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION ViewHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewHelperFactory_jstatics
   RETURN Self

METHOD initFields_ViewHelperFactory() CLASS ViewHelperFactory
   ViewHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS ViewHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_ViewHelperFactory_0() CLASS ViewHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ViewHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_propertiesHashMap, l_pageContext) CLASS ViewHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( ViewHelperFactory_jcls():f_FACTORYNAME, ViewHelperFactory_jcls():f_CLASSNAME, l_propertiesHashMap, l_pageContext )



