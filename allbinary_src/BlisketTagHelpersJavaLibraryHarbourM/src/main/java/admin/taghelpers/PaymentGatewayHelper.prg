// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentGatewayHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_httpServletRequest
   VAR f_portion
   METHOD initFields_PaymentGatewayHelper()
   METHOD jinit_PaymentGatewayHelper_2(l_hashMap, l_pageContext)
   METHOD insert_0()
   METHOD update_0()
   METHOD delete_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS PaymentGatewayHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayHelper_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayHelper() CLASS PaymentGatewayHelper
   PaymentGatewayHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentGatewayHelper_2(l_hashMap, l_pageContext) CLASS PaymentGatewayHelper
   LOCAL jvcN71305, l_e
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_PaymentGatewayHelper()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
            Self:f_httpServletRequest := l_pageContext:getRequest_0()
            Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
        RECOVER USING jvcN71305
            IF ValType( jvcN71305 ) != "C"
                jvcN71305 := JR_Caught( jvcN71305 )
                IF JR_InstanceOf( jvcN71305, "Exception" )
                l_e := jvcN71305
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PAYMENTERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71305 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self

    
METHOD insert_0() CLASS PaymentGatewayHelper
   LOCAL l_paymentGatewayInterface, l_success, jvrv, jvx := "", jvcN71709, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory():jinit_PaymentGatewayInterfaceFactory_0():getInstance_1( Self:f_httpServletRequest )
            l_paymentGatewayInterface:setStoreName_1( Self:f_weblisketSession:getStoreName_0() )
            PaymentGatewayEntityFactory_jcls():getInstance_0():add_1( l_paymentGatewayInterface )
            l_success := e"Successfully Added New Payment Gateway"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := ( l_success + e"<br/>" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71709
            IF ValType( jvcN71709 ) != "C"
                jvcN71709 := JR_Caught( jvcN71709 )
                IF JR_InstanceOf( jvcN71709, "Exception" )
                l_e := jvcN71709
            l_error := e"Failed to add"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"add()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br>" )
                ELSE
                    Break( jvcN71709 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS PaymentGatewayHelper
   LOCAL l_paymentGatewayInterface, l_stringBuffer, l_success, jvrv, jvx := "", jvcN72284, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory():jinit_PaymentGatewayInterfaceFactory_0():getInstance_1( Self:f_httpServletRequest )
            l_paymentGatewayInterface:setStoreName_1( Self:f_weblisketSession:getStoreName_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Gateway Name: " )
                l_stringBuffer:append_1( l_paymentGatewayInterface:getName_0() )
                l_stringBuffer:append_1( e" HashMap=" )
                l_stringBuffer:append_1( l_paymentGatewayInterface:toHashMap_1( .T. ):toString_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"update()" )
            ENDIF
            PaymentGatewayEntityFactory_jcls():getInstance_0():update_1( l_paymentGatewayInterface )
            l_success := e"Successfully Updated Payment Gateway information"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := ( l_success + e"<br/>" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72284
            IF ValType( jvcN72284 ) != "C"
                jvcN72284 := JR_Caught( jvcN72284 )
                IF JR_InstanceOf( jvcN72284, "Exception" )
                l_e := jvcN72284
            l_error := e"Failed to update payment gateway information"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br/>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br/>" )
                ELSE
                    Break( jvcN72284 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS PaymentGatewayHelper
   LOCAL l_paymentGatewayInterface, l_storeName, l_gatewayName, l_stringBuffer, l_success, jvrv, jvx := "", jvcN73156, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayInterface := PaymentGatewayInterfaceFactory():jinit_PaymentGatewayInterfaceFactory_0():getInstance_1( Self:f_httpServletRequest )
            l_paymentGatewayInterface:setStoreName_1( Self:f_weblisketSession:getStoreName_0() )
            l_storeName := l_paymentGatewayInterface:getStoreName_0()
            l_gatewayName := l_paymentGatewayInterface:getName_0()
            PaymentGatewayEntityFactory_jcls():getInstance_0():remove_2( l_storeName, BasicPaymentTypeUtil_jcls():getInstance_0():get_1( l_gatewayName ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Successfully Removed payment gateway where store name=" )
            l_stringBuffer:append_1( l_storeName )
            l_stringBuffer:append_1( e" and gateway name=" )
            l_stringBuffer:append_1( l_gatewayName )
            l_success := l_stringBuffer:toString_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := ( l_success + e"<br/>" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73156
            IF ValType( jvcN73156 ) != "C"
                jvcN73156 := JR_Caught( jvcN73156 )
                IF JR_InstanceOf( jvcN73156, "Exception" )
                l_e := jvcN73156
            l_error := e"Failed to remove payment gateway from table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"remove()", l_e )
            ENDIF
            RETURN ( ( ( ( l_error + e"<br/>" ) + e"Exception: " ) + JR_Str( l_e ) ) + e"<br>" )
                ELSE
                    Break( jvcN73156 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS PaymentGatewayHelper
   LOCAL l_success, jvrv, jvx := "", jvcN74019, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := PaymentGatewayEntityFactory_jcls():getInstance_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74019
            IF ValType( jvcN74019 ) != "C"
                jvcN74019 := JR_Caught( jvcN74019 )
                IF JR_InstanceOf( jvcN74019, "Exception" )
                l_e := jvcN74019
            l_error := e"Failed to drop payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74019 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS PaymentGatewayHelper
   LOCAL l_success, jvrv, jvx := "", jvcN74453, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := PaymentGatewayEntityFactory_jcls():getInstance_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74453
            IF ValType( jvcN74453 ) != "C"
                jvcN74453 := JR_Caught( jvcN74453 )
                IF JR_InstanceOf( jvcN74453, "Exception" )
                l_e := jvcN74453
            l_error := e"Failed to create payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74453 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS PaymentGatewayHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN74857, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( PaymentGatewayEntityFactory_jcls():getInstance_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74857
            IF ValType( jvcN74857 ) != "C"
                jvcN74857 := JR_Caught( jvcN74857 )
                IF JR_InstanceOf( jvcN74857, "Exception" )
                l_e := jvcN74857
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN74857 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS PaymentGatewayHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN75336, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( PaymentGatewayEntityFactory_jcls():getInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75336
            IF ValType( jvcN75336 ) != "C"
                jvcN75336 := JR_Caught( jvcN75336 )
                IF JR_InstanceOf( jvcN75336, "Exception" )
                l_e := jvcN75336
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN75336 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



