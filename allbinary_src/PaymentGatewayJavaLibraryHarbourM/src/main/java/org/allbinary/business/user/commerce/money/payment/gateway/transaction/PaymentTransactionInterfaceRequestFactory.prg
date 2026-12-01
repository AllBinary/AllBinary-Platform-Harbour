// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.transaction
#include "hbclass.ch"

CREATE CLASS PaymentTransactionInterfaceRequestFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_PaymentTransactionInt_0532648f6b METHOD jm1()
   MESSAGE jinit_PaymentTransactionInterfac_aa345a6c03 METHOD jm2()
   METHOD getInstance_1(l_transformInfoInterface)
   MESSAGE generateFromTestData_1 METHOD jm3(l_transformInfoInterface)
ENDCLASS

CREATE CLASS PaymentTransactionInterfaceRequestFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION PaymentTransactionInterfaceRequestFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionInterfaceRequestFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionInterfaceRequestFactory_jstatics
    ::f_instance := PaymentTransactionInterfaceRequestFactory():jinit_PaymentTransactionInterfac_aa345a6c03()
   RETURN Self

METHOD jm1() CLASS PaymentTransactionInterfaceRequestFactory
   PaymentTransactionInterfaceRequestFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm1() CLASS PaymentTransactionInterfaceRequestFactory_jstatics
        RETURN PaymentTransactionInterfaceRequestFactory_jcls():f_instance

    
METHOD jm2() CLASS PaymentTransactionInterfaceRequestFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PaymentTransactionInt_0532648f6b()
   RETURN Self

    
METHOD getInstance_1(l_transformInfoInterface) CLASS PaymentTransactionInterfaceRequestFactory
   LOCAL l_httpTransformInfoInterface, l_pageContext, l_httpServletRequest, l_command, jvrv, jvx := "", l_propertiesHashMap, l_weblisketSession, l_storeFrontInterface, l_order, l_orderId, l_orderHistoryEntityInterface, l_orderReview, l_orderPaymentInfo, l_paymentTransactionInterface, jvcN75995, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_pageContext := l_httpTransformInfoInterface:getPageContext_0()
            l_httpServletRequest := l_pageContext:getRequest_0()
            l_command := l_httpServletRequest:getParameter_1( GLOBALS2_jcls():f_ADMINCOMMAND )
            IF ( ( l_command != NIL ) .AND. ( l_command:compareTo_1( GLOBALS2_jcls():f_AUTHORIZEFORMEVALBODYONERROR ) == 0 ) )
                jvrv := ::generateFromTestData_1( l_transformInfoInterface )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_propertiesHashMap := l_httpTransformInfoInterface:getPropertiesHashMap_0()
                l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_propertiesHashMap, l_pageContext )
                l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_weblisketSession:getStoreName_0() )
                l_order := l_weblisketSession:getOrder_0()
                l_orderId := l_order:getId_0()
                l_orderHistoryEntityInterface := OrderHistoryEntityFactory_jcls():getInstance_0()
                l_orderReview := l_orderHistoryEntityInterface:getOrder_1( l_orderId )
                l_orderPaymentInfo := l_orderReview:getPaymentInfo_0()
                l_orderPaymentInfo:setTransactionType_1( TransactionTypeFactory_jcls():getInstance_0():f_SALE:toString_0() )
                l_orderPaymentInfo:setTenderType_1( TenderTypeFactory_jcls():getInstance_0():f_CREDITCARD:toString_0() )
                l_orderReview:setPaymentInfo_1( l_orderPaymentInfo )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENT )
                    Self:f_logUtil:putF_3( l_orderReview:getId_0(), Self, e"getPaymentTransactionInterface()" )
                ENDIF
                l_paymentTransactionInterface := PaymentTransactionInterfaceFactory_jcls():getInstance_0():getInstance_1( l_orderReview )
                jvrv := l_paymentTransactionInterface
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN75995
            IF ValType( jvcN75995 ) != "C"
                jvcN75995 := JR_Caught( jvcN75995 )
                IF JR_InstanceOf( jvcN75995, "Exception" )
                l_e := jvcN75995
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"getPaymentTransactionInterface()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75995 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jm3(l_transformInfoInterface) CLASS PaymentTransactionInterfaceRequestFactory
   LOCAL l_httpTransformInfoInterface, l_propertiesHashMap, l_pageContext, l_weblisketSession, l_storeFrontInterface, l_httpServletRequest, l_gatewayName, l_transactionType, l_tenderType, l_payment, l_orderReview, l_orderId, l_account, l_expirationDate, l_checkNumber, l_driversLicense, l_magneticInkCheckReader, l_aba, l_accountType, l_name, l_street, l_city, l_state, l_zip, l_streetAddress, l_email, l_amount, l_paymentTransactionInterface, jvrv, jvx := "", jvcN77272, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_propertiesHashMap := l_httpTransformInfoInterface:getPropertiesHashMap_0()
            l_pageContext := l_httpTransformInfoInterface:getPageContext_0()
            l_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_propertiesHashMap, l_pageContext )
            l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_weblisketSession:getStoreName_0() )
            l_httpServletRequest := l_pageContext:getRequest_0()
            l_gatewayName := l_weblisketSession:getPaymentMethod_0()
            IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_gatewayName )
                l_gatewayName := l_httpServletRequest:getParameter_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
            ENDIF
            l_transactionType := l_httpServletRequest:getParameter_1( PaymentData_jcls():f_TRANSACTIONTYPE )
            l_tenderType := l_httpServletRequest:getParameter_1( PaymentData_jcls():f_TENDERTYPE )
            l_payment := JPayment():jinit_JPayment_0()
            l_payment:setTransactionType_1( l_transactionType )
            l_payment:setTenderType_1( l_tenderType )
            l_orderReview := OrderHistory():jinit_OrderHistory_1( Basket():jinit_Basket_0() )
            l_orderReview:setStoreName_1( l_storeFrontInterface:getName_0() )
            l_orderReview:setPaymentMethod_1( l_gatewayName )
            l_orderReview:setUserName_1( e"testing" )
            l_orderId := l_httpServletRequest:getParameter_1( e"orderNumber" )
            IF ( ( l_orderId == NIL ) .OR. ( l_orderId:compareTo_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) == 0 ) )
                l_orderId := OrderIdGenerator():jinit_OrderIdGenerator_0():getNext_0()
                l_orderReview:setId_1( l_orderId )
                l_account := l_httpServletRequest:getParameter_1( e"account" )
                l_expirationDate := l_httpServletRequest:getParameter_1( e"expirationDate" )
                l_checkNumber := l_httpServletRequest:getParameter_1( e"checkNumber" )
                l_driversLicense := l_httpServletRequest:getParameter_1( e"driversLicense" )
                l_magneticInkCheckReader := l_httpServletRequest:getParameter_1( e"magneticInkCheckReader" )
                l_aba := l_httpServletRequest:getParameter_1( e"aba" )
                l_accountType := l_httpServletRequest:getParameter_1( e"accountType" )
                l_name := l_httpServletRequest:getParameter_1( e"name" )
                l_payment:setName_1( l_name )
                l_payment:setNumber_1( l_account )
                l_payment:setExpiration_1( l_expirationDate )
                l_payment:setCheckNumber_1( l_checkNumber )
                l_payment:setDriversLicense_1( l_driversLicense )
                l_payment:setMagneticInkCheckReader_1( l_magneticInkCheckReader )
                l_payment:setAba_1( l_aba )
                l_payment:setAccountType_1( l_accountType )
                l_street := l_httpServletRequest:getParameter_1( e"street" )
                l_city := l_httpServletRequest:getParameter_1( e"city" )
                l_state := l_httpServletRequest:getParameter_1( e"state" )
                l_zip := l_httpServletRequest:getParameter_1( e"zip" )
                l_streetAddress := StreetAddress():jinit_StreetAddress_0()
                l_streetAddress:setName_1( l_name )
                l_streetAddress:setStreet_1( l_street )
                l_streetAddress:setCity_1( l_city )
                l_streetAddress:setState_1( l_state )
                l_streetAddress:setCode_1( l_zip )
                l_email := l_httpServletRequest:getParameter_1( e"email" )
                l_amount := l_httpServletRequest:getParameter_1( e"amount" )
                l_orderReview:setTotal_1( Money():jinit_Money_1( l_amount ) )
                l_orderReview:setBillingAddress_1( l_streetAddress )
            ELSE
                l_orderReview:setId_1( l_orderId )
            ENDIF
            l_orderReview:setPaymentInfo_1( l_payment )
            l_paymentTransactionInterface := PaymentTransactionInterfaceFactory_jcls():getInstance_0():getInstance_1( l_orderReview )
            jvrv := l_paymentTransactionInterface
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77272
            IF ValType( jvcN77272 ) != "C"
                jvcN77272 := JR_Caught( jvcN77272 )
                IF JR_InstanceOf( jvcN77272, "Exception" )
                l_e := jvcN77272
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"generatePaymentTransactionInterfaceFromTestData()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN77272 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



