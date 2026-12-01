// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS SelectValidationView INHERIT ShippingAddressView
   METHOD initFields_SelectValidationView()
   METHOD jifaces()
   METHOD jinit_SelectValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS SelectValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectValidationView_jstatics
   RETURN Self

METHOD initFields_SelectValidationView() CLASS SelectValidationView
   SelectValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_SelectValidationView_1(l_transformInfoInterface) CLASS SelectValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_SelectValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS SelectValidationView
        RETURN .T.

    
METHOD validationInfo_0() CLASS SelectValidationView
        RETURN MESSAGES_jcls():f_CONTACTADMIN

    
METHOD toValidationInfoDoc_0() CLASS SelectValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS SelectValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS SelectValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



