// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS PaymentTypeUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_PAYMENTGATEWAYFILEPATHSTRING
   VAR f_SHIPPINGMETHODSFILENAME
   VAR f_defaultName
   VAR f_paymentTypeVector
   METHOD initFields_PaymentTypeUtil()
   METHOD jinit_PaymentTypeUtil_0()
   METHOD add_1(l_paymentType)
   METHOD get_1(l_paymentTypeString)
   METHOD initDefault_1(l_storeName)
   METHOD getDefault_1(l_storeName)
   METHOD isContain_1(l_paymentType)
   METHOD difference_1(l_a_PaymentTypeVector)
ENDCLASS

CREATE CLASS PaymentTypeUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PaymentTypeUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTypeUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTypeUtil_jstatics
    ::f_instance := PaymentTypeUtil():jinit_PaymentTypeUtil_0()
   RETURN Self

METHOD initFields_PaymentTypeUtil() CLASS PaymentTypeUtil
   PaymentTypeUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_SHIPPINGMETHODSFILENAME := e"paymentGatewayTypes.xml"
    ::f_defaultName := NIL
    ::f_paymentTypeVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
    
METHOD getInstance_0() CLASS PaymentTypeUtil_jstatics
        RETURN PaymentTypeUtil_jcls():f_instance

    
METHOD jinit_PaymentTypeUtil_0() CLASS PaymentTypeUtil
   LOCAL l_stringBuffer, l_sep
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTypeUtil()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_sep := AbPathData_jcls():getInstance_0():f_SEPARATOR
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"generic" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"user" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"commerce" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"money" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"payment" )
        l_stringBuffer:append_1( l_sep )
        l_stringBuffer:append_1( e"gateway" )
        l_stringBuffer:append_1( l_sep )
        Self:f_PAYMENTGATEWAYFILEPATHSTRING := l_stringBuffer:toString_0()
   RETURN Self

    
METHOD add_1(l_paymentType) CLASS PaymentTypeUtil
        Self:f_paymentTypeVector:add_1( l_paymentType )
    RETURN NIL

    
METHOD get_1(l_paymentTypeString) CLASS PaymentTypeUtil
   LOCAL l_size, l_i, jvforN72954, l_paymentType
        l_size := Self:f_paymentTypeVector:size_0()
        l_i := 0
        jvforN72954 := .T.
        DO WHILE IIF( jvforN72954, ( jvforN72954 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_paymentType := Self:f_paymentTypeVector:get_1( l_i )
            IF ( l_paymentType:getBasicPaymentType_0():getName_0():compareTo_1( l_paymentTypeString ) == 0 )
                RETURN l_paymentType
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unknown PaymentType: " + l_paymentTypeString ) ) ) )

    
METHOD initDefault_1(l_storeName) CLASS PaymentTypeUtil
   LOCAL l_stringBuffer, l_abPath, l_data, l_document, l_nodeList, l_index, jvforN73974, l_node, l_defaultPaymentGatewayNode, l_defaultPaymentGatewayNodeValue
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
            Self:f_logUtil:putF_3( ( e"initDefault Payment: " + Self:f_defaultName ), Self, e"initDefault" )
        ENDIF
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_defaultName )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
            l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
            l_stringBuffer:append_1( l_storeName )
            l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
            l_stringBuffer:append_1( Self:f_PAYMENTGATEWAYFILEPATHSTRING )
            l_abPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), Self:f_SHIPPINGMETHODSFILENAME )
            l_data := CryptFileReader():jinit_CryptFileReader_2( TransformInfoObjectConfigData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, TransformInfoObjectConfigData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION ):get_1( l_abPath )
            l_document := DomDocumentHelper_jcls():create_1( l_data )
            l_nodeList := l_document:getElementsByTagName_1( PaymentGatewaysData_jcls():f_NAME )
            l_index := 0
            jvforN73974 := .T.
            DO WHILE IIF( jvforN73974, ( jvforN73974 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_node := l_nodeList:item_1( l_index )
                l_defaultPaymentGatewayNode := DomSearchHelper_jcls():getNode_2( EntryData_jcls():getInstance_0():f_DEFAULT, l_node:getChildNodes_0() )
                l_defaultPaymentGatewayNodeValue := DomNodeHelper_jcls():getTextNodeValue_1( l_defaultPaymentGatewayNode )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                    Self:f_logUtil:putF_3( ( e"DefaultPaymentGatewayNodeValue: " + l_defaultPaymentGatewayNodeValue ), Self, e"initDefault" )
                ENDIF
                IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_defaultPaymentGatewayNodeValue ) )
                    Self:f_defaultName := l_defaultPaymentGatewayNodeValue
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD getDefault_1(l_storeName) CLASS PaymentTypeUtil
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"getDefault" )
        ENDIF
        ::initDefault_1( l_storeName )
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_defaultName ) )
            RETURN ::get_1( Self:f_defaultName )
        ENDIF
        Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Default: " + Self:f_defaultName ) ) ) )

    
METHOD isContain_1(l_paymentType) CLASS PaymentTypeUtil
        RETURN Self:f_paymentTypeVector:contains_1( l_paymentType )

    
METHOD difference_1(l_a_PaymentTypeVector) CLASS PaymentTypeUtil
   LOCAL l_diff, l_size, l_i, jvforN74995, l_paymentType
        l_diff := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := Self:f_paymentTypeVector:size_0()
        l_i := 0
        jvforN74995 := .T.
        DO WHILE IIF( jvforN74995, ( jvforN74995 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_paymentType := Self:f_paymentTypeVector:get_1( l_i )
            IF ( ! l_a_PaymentTypeVector:contains_1( l_paymentType ) )
                l_diff:add_1( l_paymentType )
            ENDIF
        ENDDO
        RETURN l_diff



