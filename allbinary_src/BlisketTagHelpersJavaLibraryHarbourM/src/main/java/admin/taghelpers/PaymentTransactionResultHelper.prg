// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS PaymentTransactionResultHelper INHERIT BasicTable
   VAR f_logUtil
   VAR f_portion
   MESSAGE initFields_PaymentTransactionResultHelper METHOD jm1()
   MESSAGE jinit_PaymentTransactionResultHelper_2 METHOD jm2(l_hashMap, l_pageContext)
   METHOD drop_0()
   METHOD create_0()
   METHOD restore_0()
   METHOD backup_0()
ENDCLASS

CREATE CLASS PaymentTransactionResultHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTransactionResultHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTransactionResultHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTransactionResultHelper_jstatics
   RETURN Self

METHOD jm1() CLASS PaymentTransactionResultHelper
   PaymentTransactionResultHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_hashMap, l_pageContext) CLASS PaymentTransactionResultHelper
   ::BasicTable:jinit_BasicTable_0()
   ::initFields_PaymentTransactionResultHelper()
        Self:f_portion := Portion():jinit_Portion_1( l_hashMap )
   RETURN Self

    
METHOD drop_0() CLASS PaymentTransactionResultHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71912, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := TransactionResultEntity():jinit_TransactionResultEntity_0():dropTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, Self:f_commonStrings:f_DROP )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71912
            IF ValType( jvcN71912 ) != "C"
                jvcN71912 := JR_Caught( jvcN71912 )
                IF JR_InstanceOf( jvcN71912, "Exception" )
                l_e := jvcN71912
            l_error := e"Failed to drop payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_DROP, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71912 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_0() CLASS PaymentTransactionResultHelper
   LOCAL l_success, jvrv, jvx := "", jvcN72342, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := TransactionResultEntity():jinit_TransactionResultEntity_0():createTable_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"create()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72342
            IF ValType( jvcN72342 ) != "C"
                jvcN72342 := JR_Caught( jvcN72342 )
                IF JR_InstanceOf( jvcN72342, "Exception" )
                l_e := jvcN72342
            l_error := e"Failed to create payment transaction result table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72342 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD restore_0() CLASS PaymentTransactionResultHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN72742, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():restoreTable_2( TransactionResultEntity():jinit_TransactionResultEntity_0(), Self:f_portion )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"restore()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72742
            IF ValType( jvcN72742 ) != "C"
                jvcN72742 := JR_Caught( jvcN72742 )
                IF JR_InstanceOf( jvcN72742, "Exception" )
                l_e := jvcN72742
            l_error := e"Failed to restore backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"restore()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72742 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD backup_0() CLASS PaymentTransactionResultHelper
   LOCAL l_success, l_result, jvrv, jvx := "", jvcN73217, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Restore Successful"
            l_result := AbSqlTableUtil_jcls():getInstance_0():backupTable_1( TransactionResultEntity():jinit_TransactionResultEntity_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"backup()" )
            ENDIF
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73217
            IF ValType( jvcN73217 ) != "C"
                jvcN73217 := JR_Caught( jvcN73217 )
                IF JR_InstanceOf( jvcN73217, "Exception" )
                l_e := jvcN73217
            l_error := e"Failed to make backup"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"backup()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN73217 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



