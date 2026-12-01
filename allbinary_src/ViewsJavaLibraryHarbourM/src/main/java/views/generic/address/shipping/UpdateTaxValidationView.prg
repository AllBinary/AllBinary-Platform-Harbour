// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS UpdateTaxValidationView INHERIT ShippingAddressView
   METHOD initFields_UpdateTaxValidationView()
   METHOD jifaces()
   METHOD jinit_UpdateTaxValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateTaxValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateTaxValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateTaxValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateTaxValidationView_jstatics
   RETURN Self

METHOD initFields_UpdateTaxValidationView() CLASS UpdateTaxValidationView
   UpdateTaxValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS UpdateTaxValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_UpdateTaxValidationView_1(l_transformInfoInterface) CLASS UpdateTaxValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_UpdateTaxValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS UpdateTaxValidationView
   LOCAL l_storeFrontInterface, l_billingAddressesEntity, l_streetAddressList, l_count, l_size, l_index, jvforN74079, l_aStreetAddress
        Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( ::getRequest_0() )
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getTransformInfoInterface_0():getStoreName_0() )
        IF ( JR_Eq( TaxFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_storeFrontInterface ):isValid_2( Self:f_streetAddress, l_storeFrontInterface ), .F. ) )
            RETURN .F.
        ENDIF
        l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
        l_streetAddressList := l_billingAddressesEntity:get_0()
        IF ( l_streetAddressList == NIL )
            RETURN .F.
        ENDIF
        l_count := 0
        l_size := l_streetAddressList:size_0()
        l_index := 0
        jvforN74079 := .T.
        DO WHILE IIF( jvforN74079, ( jvforN74079 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_aStreetAddress := l_streetAddressList:get_1( l_index )
            IF ( l_aStreetAddress:getName_0():compareTo_1( ShippingAddressData_jcls():f_TAX ) == 0 )
                l_count++
            ENDIF
        ENDDO
        IF ( l_count != 1 )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_0() CLASS UpdateTaxValidationView
        RETURN e"Unable to update tax location."

    
METHOD toValidationInfoDoc_0() CLASS UpdateTaxValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateTaxValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UpdateTaxValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



