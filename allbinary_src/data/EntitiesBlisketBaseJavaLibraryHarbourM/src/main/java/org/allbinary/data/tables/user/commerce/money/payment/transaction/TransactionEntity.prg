// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.transaction
#include "hbclass.ch"

CREATE CLASS TransactionEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_TransactionEntity()
   METHOD jifaces()
   METHOD jinit_TransactionEntity_0()
   METHOD remove_2(l_userName, l_orderNumber)
   METHOD add_3(l_userName, l_orderNumber, l_paymentTransactionInterface)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS TransactionEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransactionEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransactionEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransactionEntity_jstatics
   RETURN Self

METHOD initFields_TransactionEntity() CLASS TransactionEntity
   TransactionEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"vtrans"
   RETURN Self

METHOD jifaces() CLASS TransactionEntity
   RETURN " TransactionEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_TransactionEntity_0() CLASS TransactionEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_TransactionEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD remove_2(l_userName, l_orderNumber) CLASS TransactionEntity
   LOCAL l_whereHashMap, jvcN75009, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( OrderData_jcls():f_ID, l_orderNumber )
            l_whereHashMap:put_2( UserData_jcls():f_USERNAME, l_userName )
            ::AbSqlBean:deleteWhere_1( l_whereHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"remove" )
            ENDIF
        RECOVER USING jvcN75009
            IF ValType( jvcN75009 ) != "C"
                jvcN75009 := JR_Caught( jvcN75009 )
                IF JR_InstanceOf( jvcN75009, "Exception" )
                l_e := jvcN75009
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"remove", l_e )
            ENDIF
                ELSE
                    Break( jvcN75009 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD add_3(l_userName, l_orderNumber, l_paymentTransactionInterface) CLASS TransactionEntity
   LOCAL l_values, l_calendar, l_time, jvcN75533, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( l_orderNumber )
            l_values:add_1( l_userName )
            l_values:addAllList_1( l_paymentTransactionInterface:toVector_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values:add_1( l_time )
            l_values:add_1( l_time )
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"add" )
            ENDIF
        RECOVER USING jvcN75533
            IF ValType( jvcN75533 ) != "C"
                jvcN75533 := JR_Caught( jvcN75533 )
                IF JR_InstanceOf( jvcN75533, "Exception" )
                l_e := jvcN75533
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN75533 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS TransactionEntity
   LOCAL l_paymentTransactionKeysFactory, l_stringBuffer
        l_paymentTransactionKeysFactory := PaymentTransactionKeysFactory_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( OrderData_jcls():f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_TRXTYPE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_TENDER:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ACCT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EXPDATE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_AMT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_AUTHCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_MICR:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_CHECKNUM:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_NAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_STREET:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_CITY:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_STATE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ZIP:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DL:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_EMAIL:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_COMMENT1:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_COMMENT2:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ORIGID:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_PONUM:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DESC:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DESC1TO4:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_INVNUM:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOZIP:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SWIPE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_TAXAMT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_COMMCARD:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DUTYAMT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_FREIGHTAMT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ORDERDATE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_TAXEXEMPT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_COUNTRYCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_CUSTCODE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_CVV2:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ABA:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_ACCTTYPE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DISCOUNT:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_FIRSTNAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_LASTNAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPFROMZIP:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_PRENOTE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_CHKTYPE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_DOB:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_PHONENUM:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SS:toString_0() ):append_1( e" VARCHAR(30) NOT NULL," ):append_1( l_paymentTransactionKeysFactory:f_COMPANYNAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_COUNTRY:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOCITY:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOFIRSTNAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOLASTNAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOSTATE:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SHIPTOSTREET:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SPECIAL1:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SPECIAL2:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_paymentTransactionKeysFactory:f_SPECIAL3:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( OrderData_jcls():f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS TransactionEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS TransactionEntity
        RETURN ::AbSqlBean:dropTable_0()



