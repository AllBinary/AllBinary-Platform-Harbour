// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS DeleteValidationView INHERIT ShippingAddressView
   VAR f_value
   METHOD initFields_DeleteValidationView()
   METHOD jifaces()
   METHOD jinit_DeleteValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS DeleteValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DeleteValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DeleteValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DeleteValidationView_jstatics
   RETURN Self

METHOD initFields_DeleteValidationView() CLASS DeleteValidationView
   DeleteValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS DeleteValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_DeleteValidationView_1(l_transformInfoInterface) CLASS DeleteValidationView
   LOCAL l_httpTransformInfoInterface
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_DeleteValidationView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_value := l_httpTransformInfoInterface:getPageContext_0():getRequest_0():getParameter_1( StreetAddressData_jcls():f_ID )
   RETURN Self

    
METHOD isValid_0() CLASS DeleteValidationView
   LOCAL l_billingAddressesEntity
        IF ( ::getWeblisketSession_0():getUserName_0() != NIL )
            RETURN .F.
        ENDIF
        l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
        Self:f_streetAddress := l_billingAddressesEntity:get_1( Self:f_value )
        IF ( Self:f_streetAddress == NIL )
            RETURN .F.
        ENDIF
        RETURN Self:f_streetAddress:isValid_0()

    
METHOD validationInfo_0() CLASS DeleteValidationView
        RETURN Self:f_streetAddress:validationInfo_0()

    
METHOD toValidationInfoDoc_0() CLASS DeleteValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS DeleteValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS DeleteValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



