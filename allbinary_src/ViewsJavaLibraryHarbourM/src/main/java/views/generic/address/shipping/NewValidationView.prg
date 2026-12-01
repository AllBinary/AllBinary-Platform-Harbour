// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS NewValidationView INHERIT ShippingAddressView
   METHOD initFields_NewValidationView()
   METHOD jifaces()
   METHOD jinit_NewValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewValidationView_jstatics
   RETURN Self

METHOD initFields_NewValidationView() CLASS NewValidationView
   NewValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS NewValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_NewValidationView_1(l_transformInfoInterface) CLASS NewValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_NewValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS NewValidationView
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_0()
        RETURN .T.

    
METHOD validationInfo_0() CLASS NewValidationView
        RETURN e"Please contact the administrator."

    
METHOD toValidationInfoDoc_0() CLASS NewValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS NewValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



