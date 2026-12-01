// Generated Code Do Not Modify
// package workflows.template.data
#include "hbclass.ch"

CREATE CLASS BasicStoreWorkFlow INHERIT BasicWorkFlow
   METHOD initFields_BasicStoreWorkFlow()
   METHOD jifaces()
   METHOD jinit_BasicStoreWorkFlow_2(l_propertiesHashMap, l_pageContext)
   METHOD getStoreName_0()
ENDCLASS

CREATE CLASS BasicStoreWorkFlow_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicStoreWorkFlow_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicStoreWorkFlow_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicStoreWorkFlow_jstatics
   RETURN Self

METHOD initFields_BasicStoreWorkFlow() CLASS BasicStoreWorkFlow
   BasicStoreWorkFlow_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicStoreWorkFlow
   RETURN " StoreWorkFlowInterface " + ::BasicWorkFlow:jifaces()

    
METHOD jinit_BasicStoreWorkFlow_2(l_propertiesHashMap, l_pageContext) CLASS BasicStoreWorkFlow
        ::BasicWorkFlow:jinit_BasicWorkFlow_2( l_propertiesHashMap, l_pageContext )
        ::initFields_BasicStoreWorkFlow()
   RETURN Self

    
METHOD getStoreName_0() CLASS BasicStoreWorkFlow
        RETURN ::getPropertiesHashMap_0():get_1( StoreFrontData_jcls():getInstance_0():f_NAME )



