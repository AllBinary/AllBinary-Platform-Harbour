// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS StoreTagWorkFlowHelperFactory INHERIT JObject
   MESSAGE initFields_StoreTagWorkFlowHelperFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreTagWorkFlowHelperFactory_0 METHOD jm2()
   METHOD getInstance_2(l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreTagWorkFlowHelperFactory_jstatics
   VAR f_CLASSNAME INIT e"taghelpers.StoreTagWorkFlowHelper"
   VAR f_FACTORYNAME INIT e"taghelpers.StoreTagWorkFlowHelperFactory"
   METHOD jclinit()
ENDCLASS

FUNCTION StoreTagWorkFlowHelperFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreTagWorkFlowHelperFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreTagWorkFlowHelperFactory_jstatics
   RETURN Self

METHOD jm1() CLASS StoreTagWorkFlowHelperFactory
   StoreTagWorkFlowHelperFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreTagWorkFlowHelperFactory
   RETURN " TagHelperFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS StoreTagWorkFlowHelperFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreTagWorkFlowHelperFactory()
   RETURN Self

    
METHOD getInstance_2(l_propertiesHashMap, l_pageContext) CLASS StoreTagWorkFlowHelperFactory
        RETURN HelperFactory_jcls():getInstance_4( StoreTagWorkFlowHelperFactory_jcls():f_FACTORYNAME, StoreTagWorkFlowHelperFactory_jcls():f_CLASSNAME, l_propertiesHashMap, l_pageContext )



