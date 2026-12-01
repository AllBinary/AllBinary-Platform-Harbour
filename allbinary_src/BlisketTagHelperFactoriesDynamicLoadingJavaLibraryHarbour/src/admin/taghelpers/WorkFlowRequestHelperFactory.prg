// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS WorkFlowRequestHelperFactory INHERIT JObject
   MESSAGE initFields_WorkFlowRequestHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_WorkFlowRequestHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_hashMap, l_pageContext)
ENDCLASS

CREATE CLASS WorkFlowRequestHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"admin.taghelpers.WorkFlowHelper"
   VAR f_FACTORYNAME INIT e"WorkFlowHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowRequestHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowRequestHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowRequestHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS WorkFlowRequestHelperFactory
   WorkFlowRequestHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS WorkFlowRequestHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS WorkFlowRequestHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WorkFlowRequestHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_hashMap, l_pageContext) CLASS WorkFlowRequestHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( WorkFlowRequestHelperFactory_jcls():f_FACTORYNAME, WorkFlowRequestHelperFactory_jcls():f_CLASSNAME, l_hashMap, l_pageContext )



