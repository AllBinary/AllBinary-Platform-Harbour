// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS UpdateValidationView INHERIT ShippingAddressView
   METHOD initFields_UpdateValidationView()
   METHOD jifaces()
   METHOD jinit_UpdateValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateValidationView_jstatics
   RETURN Self

METHOD initFields_UpdateValidationView() CLASS UpdateValidationView
   UpdateValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS UpdateValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_UpdateValidationView_1(l_transformInfoInterface) CLASS UpdateValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_UpdateValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS UpdateValidationView
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( ::getRequest_0() )
        IF ( JR_Eq( Self:f_streetAddress:isValid_0(), .F. ) )
            RETURN .F.
        ENDIF
        RETURN Self:f_streetAddress:isValid_0()

    
METHOD validationInfo_0() CLASS UpdateValidationView
        RETURN Self:f_streetAddress:validationInfo_0()

    
METHOD toValidationInfoDoc_0() CLASS UpdateValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UpdateValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



