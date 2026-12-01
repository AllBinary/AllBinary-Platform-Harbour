// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS EditValidationView INHERIT ShippingAddressView
   VAR f_value
   METHOD initFields_EditValidationView()
   METHOD jifaces()
   METHOD jinit_EditValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationView_jstatics
   RETURN Self

METHOD initFields_EditValidationView() CLASS EditValidationView
   EditValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS EditValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_EditValidationView_1(l_transformInfoInterface) CLASS EditValidationView
   LOCAL l_httpTransformInfoInterface
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_EditValidationView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_value := l_httpTransformInfoInterface:getPageContext_0():getRequest_0():getParameter_1( StreetAddressData_jcls():f_ID )
   RETURN Self

    
METHOD isValid_0() CLASS EditValidationView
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

    
METHOD validationInfo_0() CLASS EditValidationView
        RETURN Self:f_streetAddress:validationInfo_0()

    
METHOD toValidationInfoDoc_0() CLASS EditValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



