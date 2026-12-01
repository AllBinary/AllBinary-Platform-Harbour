// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS AddValidationView INHERIT ShippingAddressView
   METHOD initFields_AddValidationView()
   METHOD jifaces()
   METHOD jinit_AddValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AddValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AddValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AddValidationView_jstatics
   RETURN Self

METHOD initFields_AddValidationView() CLASS AddValidationView
   AddValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS AddValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_AddValidationView_1(l_transformInfoInterface) CLASS AddValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_AddValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS AddValidationView
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( ::getRequest_0() )
        IF ( JR_Eq( Self:f_streetAddress:isValid_0(), .F. ) )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_0() CLASS AddValidationView
        RETURN Self:f_streetAddress:validationInfo_0()

    
METHOD toValidationInfoDoc_0() CLASS AddValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AddValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



