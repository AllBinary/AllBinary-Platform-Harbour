// Generated Code Do Not Modify
// package views.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS AddTaxValidationView INHERIT ShippingAddressView
   VAR f_logUtil
   METHOD initFields_AddTaxValidationView()
   METHOD jifaces()
   METHOD jinit_AddTaxValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS AddTaxValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AddTaxValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AddTaxValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AddTaxValidationView_jstatics
   RETURN Self

METHOD initFields_AddTaxValidationView() CLASS AddTaxValidationView
   AddTaxValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AddTaxValidationView
   RETURN " ValidationComponentInterface " + ::ShippingAddressView:jifaces()

    
METHOD jinit_AddTaxValidationView_1(l_transformInfoInterface) CLASS AddTaxValidationView
        ::ShippingAddressView:jinit_ShippingAddressView_1( l_transformInfoInterface )
        ::initFields_AddTaxValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS AddTaxValidationView
   LOCAL l_storeFrontInterface, l_taxInterface, jvrv, jvx := "", l_billingAddressesEntity, l_streetAddressList, l_size, l_index, jvforN75686, l_aStreetAddress, jvcN75156, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_streetAddress := StreetAddress():jinit_StreetAddress_1( ::getRequest_0() )
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getTransformInfoInterface_0():getStoreName_0() )
            l_taxInterface := TaxFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_storeFrontInterface )
            IF ( l_taxInterface == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( JR_Eq( l_taxInterface:isValid_2( Self:f_streetAddress, l_storeFrontInterface ), .F. ) )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
            l_streetAddressList := l_billingAddressesEntity:get_0()
            IF ( l_streetAddressList == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_size := l_streetAddressList:size_0()
            l_index := 0
            jvforN75686 := .T.
            DO WHILE IIF( jvforN75686, ( jvforN75686 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_aStreetAddress := l_streetAddressList:get_1( l_index )
                IF ( l_aStreetAddress:getName_0():compareTo_1( ShippingAddressData_jcls():f_TAX ) == 0 )
                    jvrv := .F.
                    jvx := "r"
                    EXIT
                ENDIF
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75156
            IF ValType( jvcN75156 ) != "C"
                jvcN75156 := JR_Caught( jvcN75156 )
                IF JR_InstanceOf( jvcN75156, "Exception" )
                l_e := jvcN75156
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75156 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS AddTaxValidationView
   LOCAL l_stringBuffer, l_storeFrontInterface, l_taxInterface, l_billingAddressesEntity, l_streetAddressList, l_size, l_index, jvforN76644, l_aStreetAddress, jvrv, jvx := "", jvcN76147, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( ::getTransformInfoInterface_0():getStoreName_0() )
            l_taxInterface := TaxFactory_jcls():getInstance_0():getInstance_2( Self:f_abeClientInformation, l_storeFrontInterface )
            IF ( l_taxInterface == NIL )
                l_stringBuffer:append_1( e"Unable to Load Tax Component<br/>" )
            ELSE
                IF ( JR_Eq( l_taxInterface:isValid_2( Self:f_streetAddress, l_storeFrontInterface ), .F. ) )
                    l_stringBuffer:append_1( e"Unable to validate address with Tax Component<br/>" )
                ENDIF
            ENDIF
            l_billingAddressesEntity := ShippingAddressesEntity():jinit_ShippingAddressesEntity_1( ::getWeblisketSession_0():getUserName_0() )
            l_streetAddressList := l_billingAddressesEntity:get_0()
            l_size := l_streetAddressList:size_0()
            l_index := 0
            jvforN76644 := .T.
            DO WHILE IIF( jvforN76644, ( jvforN76644 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_aStreetAddress := l_streetAddressList:get_1( l_index )
                IF ( l_aStreetAddress:getName_0():compareTo_1( ShippingAddressData_jcls():f_TAX ) == 0 )
                    l_stringBuffer:append_1( e"Not a valid tax location<br/>" )
                ENDIF
            ENDDO
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76147
            IF ValType( jvcN76147 ) != "C"
                jvcN76147 := JR_Caught( jvcN76147 )
                IF JR_InstanceOf( jvcN76147, "Exception" )
                l_e := jvcN76147
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to create validateInfo", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Creating ValidationInfo"
                ELSE
                    Break( jvcN76147 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS AddTaxValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS AddTaxValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS AddTaxValidationView
        RETURN ::ShippingAddressView:getTransformInfoInterface_0()



