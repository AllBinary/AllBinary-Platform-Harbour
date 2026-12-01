// Generated Code Do Not Modify
// package views.generic.shipping
#include "hbclass.ch"

CREATE CLASS ValidationView INHERIT ShippingMethodsView
   METHOD initFields_ValidationView()
   METHOD jifaces()
   METHOD jinit_ValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS ValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationView_jstatics
   RETURN Self

METHOD initFields_ValidationView() CLASS ValidationView
   ValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS ValidationView
   RETURN " ValidationComponentInterface " + ::ShippingMethodsView:jifaces()

    
METHOD jinit_ValidationView_1(l_transformInfoInterface) CLASS ValidationView
        ::ShippingMethodsView:jinit_ShippingMethodsView_1( l_transformInfoInterface )
        ::initFields_ValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS ValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS ValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationView
        RETURN MESSAGES_jcls():f_CONTACTADMIN

    
METHOD getTransformInfoInterface_0() CLASS ValidationView
        RETURN ::ShippingMethodsView:getTransformInfoInterface_0()



