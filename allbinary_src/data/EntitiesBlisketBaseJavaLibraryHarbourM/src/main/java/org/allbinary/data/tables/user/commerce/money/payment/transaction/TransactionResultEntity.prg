// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionResultEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_TransactionResultEntity()
   METHOD jifaces()
   METHOD jinit_TransactionResultEntity_0()
   METHOD remove_2(l_userName, l_orderNumber)
   METHOD add_3(l_userName, l_orderNumber, l_transactionResultInterface)
   METHOD getTransactionResultInterface_1(l_orderNumber)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS TransactionResultEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionResultEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionResultEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionResultEntity_jstatics
   RETURN Self

METHOD initFields_TransactionResultEntity() CLASS TransactionResultEntity
   TransactionResultEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"vresults"
   RETURN Self

METHOD jifaces() CLASS TransactionResultEntity
   RETURN " TransactionResultEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_TransactionResultEntity_0() CLASS TransactionResultEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_TransactionResultEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD remove_2(l_userName, l_orderNumber) CLASS TransactionResultEntity
   LOCAL l_whereHashMap, jvcN74426, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( OrderData_jcls():f_ID, l_orderNumber )
            l_whereHashMap:put_2( UserData_jcls():f_USERNAME, l_userName )
            ::AbSqlBean:deleteWhere_1( l_whereHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"remove" )
            ENDIF
        RECOVER USING jvcN74426
            IF ValType( jvcN74426 ) != "C"
                jvcN74426 := JR_Caught( jvcN74426 )
                IF JR_InstanceOf( jvcN74426, "Exception" )
                l_e := jvcN74426
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"remove", l_e )
            ENDIF
                ELSE
                    Break( jvcN74426 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD add_3(l_userName, l_orderNumber, l_transactionResultInterface) CLASS TransactionResultEntity
   LOCAL l_values, l_calendar, l_time, jvcN74950, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( l_orderNumber )
            l_values:add_1( l_userName )
            l_values:addAllList_1( l_transactionResultInterface:getValues_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := l_calendar:getTimeInMillis_0():toString_0()
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"add" )
            ENDIF
        RECOVER USING jvcN74950
            IF ValType( jvcN74950 ) != "C"
                jvcN74950 := JR_Caught( jvcN74950 )
                IF JR_InstanceOf( jvcN74950, "Exception" )
                l_e := jvcN74950
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN74950 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getTransactionResultInterface_1(l_orderNumber) CLASS TransactionResultEntity
   LOCAL l_resultHashMap, l_updateKeyAndValue, l_transactionResult, jvrv, jvx := "", jvcN75645, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_resultHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue:put_2( OrderData_jcls():f_ID, l_orderNumber )
            l_resultHashMap := ::AbSqlBean:getRow_1( l_updateKeyAndValue )
            IF ( l_resultHashMap != NIL )
                l_transactionResult := TransactionResult():jinit_TransactionResult_1( l_resultHashMap )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"getTransactionResultInterface" )
                ENDIF
                jvrv := l_transactionResult
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN75645
            IF ValType( jvcN75645 ) != "C"
                jvcN75645 := JR_Caught( jvcN75645 )
                IF JR_InstanceOf( jvcN75645, "Exception" )
                l_e := jvcN75645
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getTransactionResultInterface", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN75645 )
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

    
METHOD createTableStatement_0() CLASS TransactionResultEntity
   LOCAL l_paymentTransactionKeysFactory, l_stringBuffer
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( OrderData_jcls():f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_RESULT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_PNREF:toString_0() ):append_1( Self:f_sqlTypeStrings:f_TWELVE_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_RESPMSG:toString_0() ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_AUTHCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_SIX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_AVSADDR:toString_0() ):append_1( Self:f_sqlTypeStrings:f_ONE_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_AVSZIP:toString_0() ):append_1( Self:f_sqlTypeStrings:f_ONE_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ORIGRESULT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_STATUS:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_FRAUDCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_TWO_INT_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_FRAUDMSG:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_INT_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_ERRCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_INT_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_SCORE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_THREE_INT_NOT_NULL )
        l_stringBuffer:append_1( l_paymentTransactionKeysFactory:f_REASON1:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_REASON2:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_REASON3:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION1:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION2:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION3:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION4:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION5:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION6:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXCEPTION7:toString_0() ):append_1( Self:f_sqlTypeStrings:f_FOUR_INT_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( OrderData_jcls():f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS TransactionResultEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS TransactionResultEntity
        RETURN ::AbSqlBean:dropTable_0()



