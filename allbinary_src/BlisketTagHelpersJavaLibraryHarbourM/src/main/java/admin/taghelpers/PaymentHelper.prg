// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentHelper INHERIT Table
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_request
   VAR f_value
   VAR f_portion
   METHOD initFields_PaymentHelper()
   METHOD jinit_PaymentHelper_2(l_hashMap, l_pageContext)
   METHOD getFormData_0()
   METHOD insert_0()
   METHOD select_0()
   METHOD delete_0()
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS PaymentHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentHelper_jstatics
   RETURN Self

METHOD initFields_PaymentHelper() CLASS PaymentHelper
   PaymentHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentHelper_2(l_hashMap, l_pageContext) CLASS PaymentHelper
   ::Table:jinit_Table_0()
   ::initFields_PaymentHelper()
        Self:f_request := l_pageContext:getRequest_0()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
        ::getFormData_0()
   RETURN Self

    
METHOD getFormData_0() CLASS PaymentHelper
        Self:f_value := Self:f_request:getParameter_1( e"VALUE" )
    RETURN NIL

    
METHOD insert_0() CLASS PaymentHelper
   LOCAL l_success, l_paymentEntity, l_paymentInterface, jvrv, jvx := "", jvcN89697, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Added Payment"
            l_paymentEntity := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0()
            l_paymentInterface := PaymentFactory_jcls():getInstance_1( Self:f_request )
            l_paymentEntity:add_2( Self:f_weblisketSession:getUserName_0(), l_paymentInterface )
            l_paymentEntity:setDefault_2( Self:f_weblisketSession:getUserName_0(), l_paymentEntity:getLastId_1( Self:f_weblisketSession:getUserName_0() ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"addPayment()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN89697
            IF ValType( jvcN89697 ) != "C"
                jvcN89697 := JR_Caught( jvcN89697 )
                IF JR_InstanceOf( jvcN89697, "Exception" )
                l_e := jvcN89697
            l_error := e"Failed to add Payment"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"addPayment()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN89697 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD select_0() CLASS PaymentHelper
   LOCAL l_success, l_paymentEntity, jvrv, jvx := "", jvcN90334, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Selected Payment"
            l_paymentEntity := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0()
            l_paymentEntity:setDefault_2( Self:f_weblisketSession:getUserName_0(), Self:f_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"selectPayment()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN90334
            IF ValType( jvcN90334 ) != "C"
                jvcN90334 := JR_Caught( jvcN90334 )
                IF JR_InstanceOf( jvcN90334, "Exception" )
                l_e := jvcN90334
            l_error := e"Failed to select Payment"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"selectPayment()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN90334 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS PaymentHelper
   LOCAL l_success, l_paymentEntity, l_paymentInterface, jvrv, jvx := "", jvcN90837, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Successfully Removed Payment"
            l_paymentEntity := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0()
            l_paymentEntity:remove_2( Self:f_weblisketSession:getUserName_0(), Self:f_value )
            l_paymentInterface := l_paymentEntity:getDefault_1( Self:f_weblisketSession:getUserName_0() )
            IF ( l_paymentInterface == NIL )
                l_paymentEntity:setDefault_2( Self:f_weblisketSession:getUserName_0(), l_paymentEntity:getLastId_1( Self:f_weblisketSession:getUserName_0() ) )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"removePayment()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN90837
            IF ValType( jvcN90837 ) != "C"
                jvcN90837 := JR_Caught( jvcN90837 )
                IF JR_InstanceOf( jvcN90837, "Exception" )
                l_e := jvcN90837
            l_error := e"Failed to remove Payment"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"removePayment()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN90837 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS PaymentHelper
   LOCAL l_paymentEntity, l_success, jvrv, jvx := "", jvcN91527, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentEntity := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0()
            l_success := l_paymentEntity:dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN91527
            IF ValType( jvcN91527 ) != "C"
                jvcN91527 := JR_Caught( jvcN91527 )
                IF JR_InstanceOf( jvcN91527, "Exception" )
                l_e := jvcN91527
            l_error := e"Failed to drop Admin table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN91527 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS PaymentHelper
   LOCAL l_paymentEntity, l_success, jvrv, jvx := "", jvcN92004, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentEntity := PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0()
            l_success := l_paymentEntity:createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92004
            IF ValType( jvcN92004 ) != "C"
                jvcN92004 := JR_Caught( jvcN92004 )
                IF JR_InstanceOf( jvcN92004, "Exception" )
                l_e := jvcN92004
            l_error := e"Failed to create user table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92004 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS PaymentHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN92451, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0(), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92451
            IF ValType( jvcN92451 ) != "C"
                jvcN92451 := JR_Caught( jvcN92451 )
                IF JR_InstanceOf( jvcN92451, "Exception" )
                l_e := jvcN92451
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92451 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS PaymentHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN92935, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Backup Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( PaymentEntityFactory_jcls():getInstance_0():getPaymentEntityInstance_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN92935
            IF ValType( jvcN92935 ) != "C"
                jvcN92935 := JR_Caught( jvcN92935 )
                IF JR_InstanceOf( jvcN92935, "Exception" )
                l_e := jvcN92935
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN92935 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS PaymentHelper
        RETURN ::f_commonStrings:f_NOT_IMPLEMENTED



