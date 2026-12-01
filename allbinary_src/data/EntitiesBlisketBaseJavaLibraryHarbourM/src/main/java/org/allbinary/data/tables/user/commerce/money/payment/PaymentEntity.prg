// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment
#include "hbclass.ch"

CREATE CLASS PaymentEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_PaymentEntity()
   METHOD jifaces()
   METHOD jinit_PaymentEntity_0()
   METHOD getLastId_1(l_userName)
   METHOD setDefault_2(l_userName, l_index)
   METHOD get_1(l_userName)
   METHOD getDefault_1(l_userName)
   METHOD remove_2(l_userName, l_index)
   METHOD add_2(l_userName, l_paymentInterface)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD drop_0()
   METHOD insert_1(l_values)
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS PaymentEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentEntity_jstatics
   RETURN Self

METHOD initFields_PaymentEntity() CLASS PaymentEntity
   PaymentEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"payment"
   RETURN Self

METHOD jifaces() CLASS PaymentEntity
   RETURN " PaymentEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_PaymentEntity_0() CLASS PaymentEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_PaymentEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD getLastId_1(l_userName) CLASS PaymentEntity
        RETURN ::AbSqlBean:getLargestIntegerInColumnWhere_3( PaymentData_jcls():f_ID, UserData_jcls():f_USERNAME, l_userName )

    
METHOD setDefault_2(l_userName, l_index) CLASS PaymentEntity
   LOCAL l_updateKeyAndValue, l_whereKeyAndValue, l_paymentInterface, jvcN75787, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_updateKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue:put_2( UserData_jcls():f_USERNAME, l_userName )
            l_paymentInterface := ::getDefault_1( l_userName )
            IF ( l_paymentInterface != NIL )
                l_updateKeyAndValue:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                l_whereKeyAndValue:put_2( PaymentData_jcls():f_ID, l_paymentInterface:getId_0() )
                ::AbSqlBean:updateWhere_2( l_whereKeyAndValue, l_updateKeyAndValue )
            ENDIF
            l_updateKeyAndValue:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, EntryData_jcls():getInstance_0():f_DEFAULT )
            l_whereKeyAndValue:put_2( PaymentData_jcls():f_ID, l_index:toString_0() )
            ::AbSqlBean:updateWhere_2( l_whereKeyAndValue, l_updateKeyAndValue )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"setDefault" )
            ENDIF
        RECOVER USING jvcN75787
            IF ValType( jvcN75787 ) != "C"
                jvcN75787 := JR_Caught( jvcN75787 )
                IF JR_InstanceOf( jvcN75787, "Exception" )
                l_e := jvcN75787
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"setDefault", l_e )
            ENDIF
                ELSE
                    Break( jvcN75787 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD get_1(l_userName) CLASS PaymentEntity
   LOCAL l_paymentVector, l_keyAndValue, l_paymentList, l_size, l_index, jvforN76917, l_paymentHashMap, l_payment, jvrv, jvx := "", jvcN76677, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_keyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyAndValue:put_2( UserData_jcls():f_USERNAME, l_userName )
            l_paymentList := ::AbSqlBean:getRows_1( l_keyAndValue )
            l_size := l_paymentList:size_0()
            l_index := 0
            jvforN76917 := .T.
            DO WHILE IIF( jvforN76917, ( jvforN76917 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_paymentHashMap := l_paymentList:get_1( l_index )
                l_payment := JPayment():jinit_JPayment_1( l_paymentHashMap )
                IF ( l_payment != NIL )
                    l_paymentVector:add_1( l_payment )
                ENDIF
            ENDDO
            jvrv := l_paymentVector
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76677
            IF ValType( jvcN76677 ) != "C"
                jvcN76677 := JR_Caught( jvcN76677 )
                IF JR_InstanceOf( jvcN76677, "Exception" )
                l_e := jvcN76677
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76677 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getDefault_1(l_userName) CLASS PaymentEntity
   LOCAL l_paymentHashMap, l_updateKeyAndValue, l_payment, jvrv, jvx := "", jvcN77406, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue:put_2( EntryData_jcls():getInstance_0():f_DEFAULT, EntryData_jcls():getInstance_0():f_DEFAULT )
            l_updateKeyAndValue:put_2( UserData_jcls():f_USERNAME, l_userName )
            l_paymentHashMap := ::AbSqlBean:getRow_1( l_updateKeyAndValue )
            IF ( l_paymentHashMap != NIL )
                l_payment := JPayment():jinit_JPayment_1( l_paymentHashMap )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"getDefault" )
                ENDIF
                jvrv := l_payment
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN77406
            IF ValType( jvcN77406 ) != "C"
                jvcN77406 := JR_Caught( jvcN77406 )
                IF JR_InstanceOf( jvcN77406, "Exception" )
                l_e := jvcN77406
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getDefault", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN77406 )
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

    
METHOD remove_2(l_userName, l_index) CLASS PaymentEntity
   LOCAL l_whereHashMap, jvcN78116, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( UserData_jcls():f_USERNAME, l_userName )
            l_whereHashMap:put_2( PaymentData_jcls():f_ID, l_index:toString_0() )
            ::AbSqlBean:deleteWhere_1( l_whereHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"remove" )
            ENDIF
        RECOVER USING jvcN78116
            IF ValType( jvcN78116 ) != "C"
                jvcN78116 := JR_Caught( jvcN78116 )
                IF JR_InstanceOf( jvcN78116, "Exception" )
                l_e := jvcN78116
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"remove", l_e )
            ENDIF
                ELSE
                    Break( jvcN78116 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD add_2(l_userName, l_paymentInterface) CLASS PaymentEntity
   LOCAL l_vector, l_random, l_calendar, l_time, jvcN78648, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_vector:add_1( PaymentIdGenerator():jinit_PaymentIdGenerator_0():getNext_0() )
            l_vector:add_1( l_userName )
            l_vector:add_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_vector:add_1( l_paymentInterface:getName_0() )
            l_vector:add_1( l_paymentInterface:getType_0() )
            l_vector:add_1( l_paymentInterface:getExpiration_0() )
            l_random := JRandom():jinit_JRandom_0():nextInt_1( SuperCrypt_jcls():f_KEYMAX )
            l_vector:add_1( SuperCrypt():jinit_SuperCrypt_1( l_random ):encrypt_1( l_paymentInterface:getNumber_0() ) )
            l_vector:add_1( l_random:toString_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_vector:add_1( l_time )
            ::AbSqlBean:insert_1( l_vector )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"add" )
            ENDIF
        RECOVER USING jvcN78648
            IF ValType( jvcN78648 ) != "C"
                jvcN78648 := JR_Caught( jvcN78648 )
                IF JR_InstanceOf( jvcN78648, "Exception" )
                l_e := jvcN78648
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN78648 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS PaymentEntity
   LOCAL l_entryData, l_stringBuffer
        l_entryData := EntryData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( PaymentData_jcls():f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_AUTO_INCR_86683e0931 ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_entryData:f_DEFAULT ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( PaymentData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( PaymentData_jcls():f_TYPE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( PaymentData_jcls():f_EXPIRATION ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( PaymentData_jcls():f_NUMBER ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_entryData:f_ENCRYPTION ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_entryData:f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( PaymentData_jcls():f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS PaymentEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD drop_0() CLASS PaymentEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD insert_1(l_values) CLASS PaymentEntity
        ::AbSqlBean:insert_1( l_values )
    RETURN NIL

    
METHOD dropTable_0() CLASS PaymentEntity
        RETURN ::AbSqlBean:dropTable_0()



