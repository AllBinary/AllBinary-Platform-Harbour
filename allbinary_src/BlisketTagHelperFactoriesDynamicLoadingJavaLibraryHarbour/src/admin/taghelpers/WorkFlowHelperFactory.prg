// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowHelperFactory INHERIT JObject
   METHOD initFields_WorkFlowHelperFactory()
   METHOD jifaces()
   METHOD jinit_WorkFlowHelperFactory_0()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS WorkFlowHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.WorkFlowHelper"
   VAR f_FACTORYNAME INIT e"WorkFlowHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowHelperFactory_jstatics
   RETURN Self

METHOD initFields_WorkFlowHelperFactory() CLASS WorkFlowHelperFactory
   WorkFlowHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WorkFlowHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_WorkFlowHelperFactory_0() CLASS WorkFlowHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WorkFlowHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS WorkFlowHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( WorkFlowHelperFactory_jcls():f_FACTORYNAME, WorkFlowHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



