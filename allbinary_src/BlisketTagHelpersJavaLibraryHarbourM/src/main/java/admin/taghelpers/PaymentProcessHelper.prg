// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentProcessHelper INHERIT TagHelper
   VAR f_paymentProcessorComponent
   METHOD initFields_PaymentProcessHelper()
   METHOD jinit_PaymentProcessHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD process_0()
ENDCLASS

CREATE CLASS PaymentProcessHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessHelper_jstatics
   RETURN Self

METHOD initFields_PaymentProcessHelper() CLASS PaymentProcessHelper
   PaymentProcessHelper_jcls()
   RETURN Self

    
METHOD jinit_PaymentProcessHelper_2(l_propertiesHashMap, l_pageContext) CLASS PaymentProcessHelper
   LOCAL l_transformInfoInterface
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_PaymentProcessHelper()
        l_transformInfoInterface := TransformInfoHttpFactory_jcls():getInstance_2( l_propertiesHashMap, l_pageContext )
        Self:f_paymentProcessorComponent := PaymentProcessorComponent():jinit_PaymentProcessorComponent_1( l_transformInfoInterface )
   RETURN Self

    
METHOD process_0() CLASS PaymentProcessHelper
        RETURN Self:f_paymentProcessorComponent:view_0()



