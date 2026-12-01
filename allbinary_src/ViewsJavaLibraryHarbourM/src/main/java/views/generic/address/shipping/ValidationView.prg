// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS ValidationView INHERIT ShippingAddressesView
   METHOD initFields_ValidationView()
   METHOD jifaces()
   METHOD jinit_ValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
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
   RETURN " ValidationComponentInterface " + ::ShippingAddressesView:jifaces()

    
METHOD jinit_ValidationView_1(l_transformInfoInterface) CLASS ValidationView
        ::ShippingAddressesView:jinit_ShippingAddressesView_1( l_transformInfoInterface )
        ::initFields_ValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS ValidationView
   LOCAL l_billingAddressesEntity, l_size, l_index, jvforN72278, l_streetAddress
        l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
        Self:f_streetAddressList := l_billingAddressesEntity:get_0()
        IF ( Self:f_streetAddressList == NIL )
            RETURN .F.
        ENDIF
        l_size := Self:f_streetAddressList:size_0()
        l_index := 0
        jvforN72278 := .T.
        DO WHILE IIF( jvforN72278, ( jvforN72278 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_streetAddress := ::f_streetAddressList:get_1( l_index )
            IF ( JR_Eq( l_streetAddress:isValid_0(), .F. ) )
                ::f_streetAddressList:remove_1( l_streetAddress )
            ENDIF
        ENDDO
        IF ( Self:f_streetAddressList:size_0() < 1 )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD validationInfo_0() CLASS ValidationView
        RETURN e"No Shipping Addresses to display.<br />"

    
METHOD toValidationInfoDoc_0() CLASS ValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS ValidationView
        RETURN ::ShippingAddressesView:getTransformInfoInterface_0()



