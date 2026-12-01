// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS TaxValidationView INHERIT ShippingAddressView
   METHOD initFields_TaxValidationView()
   METHOD jifaces()
   METHOD jinit_TaxValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS TaxValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TaxValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TaxValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TaxValidationView_jstatics
   RETURN Self

METHOD initFields_TaxValidationView() CLASS TaxValidationView
   TaxValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS TaxValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_TaxValidationView_1(l_transformInfoInterface) CLASS TaxValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_TaxValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS TaxValidationView
   LOCAL l_billingAddressesEntity, l_streetAddressList, l_size, l_index, jvforN72584, l_aStreetAddress
        l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
        l_streetAddressList := l_billingAddressesEntity:get_0()
        IF ( l_streetAddressList == NIL )
            RETURN .F.
        ENDIF
        l_size := l_streetAddressList:size_0()
        l_index := 0
        jvforN72584 := .T.
        DO WHILE IIF( jvforN72584, ( jvforN72584 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_aStreetAddress := l_streetAddressList:get_1( l_index )
            IF ( l_aStreetAddress:getName_0():compareTo_1( ShippingAddressData_jcls():f_TAX ) == 0 )
                Self:f_streetAddress := l_aStreetAddress
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD validationInfo_0() CLASS TaxValidationView
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD toValidationInfoDoc_0() CLASS TaxValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS TaxValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS TaxValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



