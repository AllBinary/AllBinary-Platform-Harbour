// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.tax.modules
#include "hbclass.ch"

CREATE CLASS SimpleStateTaxModule INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_streetAddress
   VAR f_storeFrontInterface
   VAR f_ALL
   VAR f_STATETAXPATH
   VAR f_STATETAXFILE
   VAR f_document
   METHOD initFields_SimpleStateTaxModule()
   METHOD jifaces()
   METHOD jinit_SimpleStateTaxModule_0()
   METHOD getTaxRate_2(l_streetAddress, l_storeFrontInterface)
   METHOD isValid_2(l_streetAddress, l_storeFrontInterface)
ENDCLASS

CREATE CLASS SimpleStateTaxModule_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleStateTaxModule_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleStateTaxModule_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleStateTaxModule_jstatics
   RETURN Self

METHOD initFields_SimpleStateTaxModule() CLASS SimpleStateTaxModule
   SimpleStateTaxModule_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_ALL := CommonPhoneStrings_jcls():getInstance_0():f_STAR
    ::f_STATETAXPATH := e"/generic/taxes/"
    ::f_STATETAXFILE := e"stateTaxation.xml"
   RETURN Self

METHOD jifaces() CLASS SimpleStateTaxModule
   RETURN " TaxModuleInterface " + ::JObject:jifaces()

    
METHOD jinit_SimpleStateTaxModule_0() CLASS SimpleStateTaxModule
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleStateTaxModule()
   RETURN Self

    
METHOD getTaxRate_2(l_streetAddress, l_storeFrontInterface) CLASS SimpleStateTaxModule
   LOCAL l_fileAbPath, l_data, l_state, l_country, l_nodeList, l_index, jvforN72913, l_node, l_taxNodeChildren, l_streetAddressNode, l_taxableStreetAddress, l_stringValidationUtil, l_rateNode, l_taxRate, l_taxRateFloat
        Self:f_streetAddress := l_streetAddress
        Self:f_storeFrontInterface := l_storeFrontInterface
        l_fileAbPath := AbPath():jinit_AbPath_2( ( ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ) + Self:f_storeFrontInterface:getName_0() ) + Self:f_STATETAXPATH ), Self:f_STATETAXFILE )
        l_data := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectConfigData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_fileAbPath )
        Self:f_document := DomDocumentHelper_jcls():create_1( l_data )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAX )
            Self:f_logUtil:putF_3( ( e"Tax Doc: " + XmlDocumentHelper_jcls():toString_1( Self:f_document ) ), Self, e"getTaxRate" )
        ENDIF
        l_state := Self:f_streetAddress:getState_0()
        l_country := Self:f_streetAddress:getCountry_0()
        l_state := l_state:toUpperCase_0()
        l_nodeList := Self:f_document:getElementsByTagName_1( TaxData_jcls():f_NAME )
        l_index := 0
        jvforN72913 := .T.
        DO WHILE IIF( jvforN72913, ( jvforN72913 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_node := l_nodeList:item_1( l_index )
            l_taxNodeChildren := l_node:getChildNodes_0()
            l_streetAddressNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_NAME, l_taxNodeChildren )
            l_taxableStreetAddress := StreetAddress():jinit_StreetAddress_1( l_streetAddressNode )
            l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
            IF ( ( ( ! l_stringValidationUtil:isEmpty_1( l_country ) ) .AND. ( ! l_stringValidationUtil:isEmpty_1( l_taxableStreetAddress:getCountry_0() ) ) ) .AND. ( l_country:compareTo_1( l_taxableStreetAddress:getCountry_0() ) == 0 ) )
                IF ( ( ( l_state != NIL ) .AND. ( l_taxableStreetAddress:getState_0() != NIL ) ) .AND. ( l_state:compareTo_1( l_taxableStreetAddress:getState_0() ) == 0 ) )
                    l_rateNode := DomSearchHelper_jcls():getNode_2( TaxData_jcls():f_RATE, l_taxNodeChildren )
                    l_taxRate := DomNodeHelper_jcls():getTextNodeValue_1( l_rateNode )
                    l_taxRateFloat := JR_F32( ( JR_D( JR_F32( l_taxRate ):floatValue_0() ) * 0.01 ) )
                    RETURN l_taxRateFloat
                ENDIF
            ENDIF
        ENDDO
        RETURN JR_F32( 0 )

    
METHOD isValid_2(l_streetAddress, l_storeFrontInterface) CLASS SimpleStateTaxModule
   LOCAL l_fileAbPath, l_data, l_country, l_rootNode, l_nodeList, l_index, jvforN74531, l_node, l_taxNodeChildren, l_streetAddressNode, l_stringBuffer, l_taxableStreetAddress, l_stringValidationUtil, jvrv, jvx := "", l_state, jvcN73821, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_streetAddress := l_streetAddress
            Self:f_storeFrontInterface := l_storeFrontInterface
            l_fileAbPath := AbPath():jinit_AbPath_2( ( ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ) + Self:f_storeFrontInterface:getName_0() ) + Self:f_STATETAXPATH ), Self:f_STATETAXFILE )
            l_data := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectConfigData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_fileAbPath )
            Self:f_document := DomDocumentHelper_jcls():create_1( l_data )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAX )
                Self:f_logUtil:putF_3( ( e"Tax Doc: " + XmlDocumentHelper_jcls():toString_1( Self:f_document ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_country := Self:f_streetAddress:getCountry_0()
            l_rootNode := Self:f_document:getElementsByTagName_1( TransformInfoObjectConfigData_jcls():getInstance_0():f_NAME ):item_1( 0 )
            l_nodeList := Self:f_document:getElementsByTagName_1( TaxData_jcls():f_NAME )
            l_index := 0
            jvforN74531 := .T.
            DO WHILE IIF( jvforN74531, ( jvforN74531 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_node := l_nodeList:item_1( l_index )
                l_taxNodeChildren := l_node:getChildNodes_0()
                l_streetAddressNode := DomSearchHelper_jcls():getNode_2( StreetAddressData_jcls():f_NAME, l_taxNodeChildren )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAX )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"StreetAddress Node: " )
                    l_stringBuffer:append_1( l_streetAddressNode:getNodeName_0() )
                    l_stringBuffer:append_1( e" Value: " )
                    l_stringBuffer:append_1( l_streetAddressNode:getNodeValue_0() )
                    l_stringBuffer:append_1( e" Number Of Children: " )
                    l_stringBuffer:appendint_1( JR_D2I( l_streetAddressNode:getChildNodes_0():getLength_0() ) )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                l_taxableStreetAddress := StreetAddress():jinit_StreetAddress_1( l_streetAddressNode )
                l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
                IF ( ( ( ! l_stringValidationUtil:isEmpty_1( l_country ) ) .AND. ( ! l_stringValidationUtil:isEmpty_1( l_taxableStreetAddress:getCountry_0() ) ) ) .AND. ( l_taxableStreetAddress:getCountry_0():compareTo_1( Self:f_ALL ) == 0 ) )
                    jvrv := .T.
                    jvx := "r"
                    EXIT
                ENDIF
                IF ( ( ( ! l_stringValidationUtil:isEmpty_1( l_country ) ) .AND. ( ! l_stringValidationUtil:isEmpty_1( l_taxableStreetAddress:getCountry_0() ) ) ) .AND. ( l_country:compareTo_1( l_taxableStreetAddress:getCountry_0() ) == 0 ) )
                    l_state := Self:f_streetAddress:getState_0()
                    IF ( l_state != NIL )
                        jvrv := .T.
                        jvx := "r"
                        EXIT
                    ENDIF
                ENDIF
            ENDDO
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            IF jvx == "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73821
            IF ValType( jvcN73821 ) != "C"
                jvcN73821 := JR_Caught( jvcN73821 )
                IF JR_InstanceOf( jvcN73821, "Exception" )
                l_e := jvcN73821
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73821 )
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
    RETURN NIL



