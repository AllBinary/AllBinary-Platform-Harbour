// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentTransactionHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   METHOD initFields_PaymentTransactionHelper()
   METHOD jinit_PaymentTransactionHelper_2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS PaymentTransactionHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionHelper_jstatics
   RETURN Self

METHOD initFields_PaymentTransactionHelper() CLASS PaymentTransactionHelper
   PaymentTransactionHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentTransactionHelper_2(l_hashMap, l_pageContext) CLASS PaymentTransactionHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_PaymentTransactionHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS PaymentTransactionHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71754, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := TransactionEntity():jinit_TransactionEntity_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71754
            IF ValType( jvcN71754 ) != "C"
                jvcN71754 := JR_Caught( jvcN71754 )
                IF JR_InstanceOf( jvcN71754, "Exception" )
                l_e := jvcN71754
            l_error := e"Failed to drop payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71754 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS PaymentTransactionHelper
   LOCAL l_success, jvrv, jvx := "", jvcN72184, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := TransactionEntity():jinit_TransactionEntity_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72184
            IF ValType( jvcN72184 ) != "C"
                jvcN72184 := JR_Caught( jvcN72184 )
                IF JR_InstanceOf( jvcN72184, "Exception" )
                l_e := jvcN72184
            l_error := e"Failed to create payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72184 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS PaymentTransactionHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72584, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( TransactionEntity():jinit_TransactionEntity_0(), ::f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72584
            IF ValType( jvcN72584 ) != "C"
                jvcN72584 := JR_Caught( jvcN72584 )
                IF JR_InstanceOf( jvcN72584, "Exception" )
                l_e := jvcN72584
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72584 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS PaymentTransactionHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN73056, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( TransactionEntity():jinit_TransactionEntity_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73056
            IF ValType( jvcN73056 ) != "C"
                jvcN73056 := JR_Caught( jvcN73056 )
                IF JR_InstanceOf( jvcN73056, "Exception" )
                l_e := jvcN73056
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73056 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



