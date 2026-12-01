// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS OrderHelper INHERIT TagHelper
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_propertiesHashMap
   VAR f_pageContext
   VAR f_request
   METHOD initFields_OrderHelper()
   METHOD jinit_OrderHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD setPaymentGateway_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS OrderHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHelper_jstatics
   RETURN Self

METHOD initFields_OrderHelper() CLASS OrderHelper
   OrderHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHelper_2(l_propertiesHashMap, l_pageContext) CLASS OrderHelper
   LOCAL l_storeName
   ::TagHelper:jinit_TagHelper_0()
   ::initFields_OrderHelper()
        Self:f_propertiesHashMap := l_propertiesHashMap
        Self:f_pageContext := l_pageContext
        Self:f_request := l_pageContext:getRequest_0()
        l_storeName := l_propertiesHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_storeName ) )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ENDIF
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( Self:f_propertiesHashMap, Self:f_pageContext )
   RETURN Self

    
METHOD setPaymentGateway_0() CLASS OrderHelper
   LOCAL l_paymentGatewayBoolean, l_orderInterface, l_requestPaymentGateway, l_paymentGatewayEntityInterface, l_paymentTypeVector, l_paymentType, l_paymentGatewayInterface, l_paymentGateway, l_stringBuffer, jvrv, jvx := "", jvcN75914, l_e, jvcN77128, l_ex
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayBoolean := .F.
            l_orderInterface := Self:f_weblisketSession:getOrder_0()
            l_requestPaymentGateway := Self:f_request:getParameter_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
            IF ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_requestPaymentGateway ) )
                Self:f_weblisketSession:setPaymentMethod_1( l_requestPaymentGateway )
                l_orderInterface:setPaymentMethod_1( l_requestPaymentGateway )
                l_paymentGatewayBoolean := .T.
            ENDIF
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory_jcls():getInstance_0()
            l_paymentTypeVector := l_paymentGatewayEntityInterface:findPaymentTypeVectorByStore_1( Self:f_weblisketSession:getStoreName_0() )
            IF ( l_paymentTypeVector:size_0() == 1 )
                l_paymentType := l_paymentTypeVector:get_1( 0 )
                l_paymentGatewayInterface := l_paymentGatewayEntityInterface:getPaymentGatewayInterface_2( Self:f_weblisketSession:getStoreName_0(), l_paymentType )
                l_paymentGateway := l_paymentGatewayInterface:getName_0()
                Self:f_weblisketSession:setPaymentMethod_1( l_paymentGateway )
                l_orderInterface:setPaymentMethod_1( l_paymentGateway )
                l_paymentGatewayBoolean := .T.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Successfully set PaymentGateway Order: " )
                l_stringBuffer:append_1( l_orderInterface:getId_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_orderInterface:getPaymentMethod_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"setPaymentGateway()" )
            ENDIF
            jvrv := l_paymentGatewayBoolean
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75914
            IF ValType( jvcN75914 ) != "C"
                jvcN75914 := JR_Caught( jvcN75914 )
                IF JR_InstanceOf( jvcN75914, "Exception" )
                l_e := jvcN75914
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Failed to set PaymentGateway for Order: " )
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_orderInterface := Self:f_weblisketSession:getOrder_0()
                    IF ( l_orderInterface != NIL )
                        l_stringBuffer:append_1( l_orderInterface:getId_0() )
                        l_stringBuffer:append_1( e" to: " )
                        l_stringBuffer:append_1( l_orderInterface:getPaymentMethod_0() )
                    ENDIF
                RECOVER USING jvcN77128
                    IF ValType( jvcN77128 ) != "C"
                        jvcN77128 := JR_Caught( jvcN77128 )
                        IF JR_InstanceOf( jvcN77128, "Exception" )
                        l_ex := jvcN77128
                    l_stringBuffer:append_1( e" Exception Getting" )
                        ELSE
                            Break( jvcN77128 )
                        ENDIF
                    ENDIF
                END SEQUENCE
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, e"setPaymentGateway()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN75914 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD process_0() CLASS OrderHelper
   LOCAL l_order, l_result, jvrv, jvx := "", jvcN77508, l_e, l_stringBuffer, jvcN77910, l_ex, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_order := Self:f_weblisketSession:getOrder_0()
            l_order:setStoreName_1( Self:f_storeFrontInterface:getName_0() )
            l_result := OrderProcessorUtil_jcls():getInstance_0():process_2( Self:f_weblisketSession:getUserName_0(), l_order )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( ( e"Successfully Processed Order: " + l_result ), Self, e"processOrder()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77508
            IF ValType( jvcN77508 ) != "C"
                jvcN77508 := JR_Caught( jvcN77508 )
                IF JR_InstanceOf( jvcN77508, "Exception" )
                l_e := jvcN77508
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Failed to Process Order: " )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_stringBuffer:append_1( Self:f_weblisketSession:getOrder_0():getId_0() )
            RECOVER USING jvcN77910
                IF ValType( jvcN77910 ) != "C"
                    jvcN77910 := JR_Caught( jvcN77910 )
                    IF JR_InstanceOf( jvcN77910, "Exception" )
                    l_ex := jvcN77910
                l_stringBuffer:append_1( e" Exception Getting Id" )
                    ELSE
                        Break( jvcN77910 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_error := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN77508 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



