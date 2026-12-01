// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.commerce.money.payment.gateway
#include "hbclass.ch"

CREATE CLASS PaymentGatewayEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   METHOD initFields_PaymentGatewayEntity()
   METHOD jifaces()
   METHOD jinit_PaymentGatewayEntity_0()
   METHOD add_1(l_paymentGatewayInterface)
   METHOD update_1(l_paymentGatewayInterface)
   METHOD getPaymentGatewayInterface_2(l_storeName, l_paymentType)
   METHOD findPaymentTypeVectorByStore_1(l_storeName)
   METHOD remove_2(l_storeName, l_paymentType)
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS PaymentGatewayEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayEntity_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayEntity() CLASS PaymentGatewayEntity
   PaymentGatewayEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"paymentgateways"
   RETURN Self

METHOD jifaces() CLASS PaymentGatewayEntity
   RETURN " PaymentGatewayEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_PaymentGatewayEntity_0() CLASS PaymentGatewayEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_PaymentGatewayEntity()
        ::setTableName_1( Self:f_tableName )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD add_1(l_paymentGatewayInterface) CLASS PaymentGatewayEntity
   LOCAL l_vector, l_calendar, l_time, jvcN76185, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"add" )
            ENDIF
            l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_vector:add_1( PaymentGatewayIdGenerator():jinit_PaymentGatewayIdGenerator_0():getNext_0() )
            l_vector:addAllList_1( PaymentGatewayEncryptedMapping():jinit_PaymentGatewayEncryptedMapping_1( l_paymentGatewayInterface ):toVector_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_vector:add_1( l_time )
            l_vector:add_1( l_time )
            ::AbSqlBean:insert_1( l_vector )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_END, Self, e"add" )
            ENDIF
        RECOVER USING jvcN76185
            IF ValType( jvcN76185 ) != "C"
                jvcN76185 := JR_Caught( jvcN76185 )
                IF JR_InstanceOf( jvcN76185, "Exception" )
                l_e := jvcN76185
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN76185 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_1(l_paymentGatewayInterface) CLASS PaymentGatewayEntity
   LOCAL l_calendar, l_time, l_whereKeyValuePairs, l_updateHashMap, jvcN76975, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_paymentGatewayInterface:setLastModified_1( l_time )
            l_whereKeyValuePairs := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyValuePairs:put_2( StoreFrontData_jcls():getInstance_0():f_NAME:toString_0(), l_paymentGatewayInterface:getStoreName_0() )
            l_whereKeyValuePairs:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_paymentGatewayInterface:getName_0() )
            IF ( l_whereKeyValuePairs:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED ) != NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Don't update TimeCreated for update" ) ) )
            ENDIF
            l_updateHashMap := PaymentGatewayEncryptedMapping():jinit_PaymentGatewayEncryptedMapping_1( l_paymentGatewayInterface ):toHashMap_0()
            ::AbSqlBean:updateWhere_2( l_whereKeyValuePairs, l_updateHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"update" )
            ENDIF
        RECOVER USING jvcN76975
            IF ValType( jvcN76975 ) != "C"
                jvcN76975 := JR_Caught( jvcN76975 )
                IF JR_InstanceOf( jvcN76975, "Exception" )
                l_e := jvcN76975
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"update", l_e )
            ENDIF
                ELSE
                    Break( jvcN76975 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getPaymentGatewayInterface_2(l_storeName, l_paymentType) CLASS PaymentGatewayEntity
   LOCAL l_paymentGatewayHashMap, l_whereKeyAndValue, l_userName, l_password, l_special1, l_special2, l_special3, l_special4, l_special5, l_special6, l_special7, l_special8, l_special9, l_superCrypt, l_paymentGatewayInterface, jvrv, jvx := "", jvcN77816, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue:put_2( StoreFrontData_jcls():getInstance_0():f_NAME:toString_0(), l_storeName )
            l_whereKeyAndValue:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_paymentType:getName_0() )
            l_paymentGatewayHashMap := ::AbSqlBean:getRow_1( l_whereKeyAndValue )
            IF ( l_paymentGatewayHashMap != NIL )
                l_userName := l_paymentGatewayHashMap:get_1( UserData_jcls():f_USERNAME:toString_0() )
                l_password := l_paymentGatewayHashMap:get_1( UserData_jcls():f_PASSWORD:toString_0() )
                l_special1 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL1:toString_0() )
                l_special2 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL2:toString_0() )
                l_special3 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL3:toString_0() )
                l_special4 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL4:toString_0() )
                l_special5 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL5:toString_0() )
                l_special6 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL6:toString_0() )
                l_special7 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL7:toString_0() )
                l_special8 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL8:toString_0() )
                l_special9 := l_paymentGatewayHashMap:get_1( PaymentGatewayData_jcls():f_SPECIAL9:toString_0() )
                l_superCrypt := SuperCrypt():jinit_SuperCrypt_1( PaymentGatewayData_jcls():f_CRYPTNUM )
                l_paymentGatewayHashMap:put_2( UserData_jcls():f_USERNAME:toString_0(), l_superCrypt:decrypt_1( l_userName ) )
                l_paymentGatewayHashMap:put_2( UserData_jcls():f_PASSWORD:toString_0(), l_superCrypt:decrypt_1( l_password ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL1:toString_0(), l_superCrypt:decrypt_1( l_special1 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL2:toString_0(), l_superCrypt:decrypt_1( l_special2 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL3:toString_0(), l_superCrypt:decrypt_1( l_special3 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL4:toString_0(), l_superCrypt:decrypt_1( l_special4 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL5:toString_0(), l_superCrypt:decrypt_1( l_special5 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL6:toString_0(), l_superCrypt:decrypt_1( l_special6 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL7:toString_0(), l_superCrypt:decrypt_1( l_special7 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL8:toString_0(), l_superCrypt:decrypt_1( l_special8 ) )
                l_paymentGatewayHashMap:put_2( PaymentGatewayData_jcls():f_SPECIAL9:toString_0(), l_superCrypt:decrypt_1( l_special9 ) )
                l_paymentGatewayInterface := PaymentGatewayInterfaceFactory():jinit_PaymentGatewayInterfaceFactory_0():getInstance_1( l_paymentGatewayHashMap )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"getPaymentGatewayInterface()" )
                ENDIF
                jvrv := l_paymentGatewayInterface
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := PaymentGatewayInterfaceFactory():jinit_PaymentGatewayInterfaceFactory_0():getInstance_1( l_paymentType )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN77816
            IF ValType( jvcN77816 ) != "C"
                jvcN77816 := JR_Caught( jvcN77816 )
                IF JR_InstanceOf( jvcN77816, "Exception" )
                l_e := jvcN77816
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( ( e"Command Failed for paymentType: " + l_paymentType:getName_0() ), Self, e"getPaymentGatewayInterface", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN77816 )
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

    
METHOD findPaymentTypeVectorByStore_1(l_storeName) CLASS PaymentGatewayEntity
   LOCAL l_paymentGatewayNameVector, l_paymentGatewayVector, l_size, l_i, jvforN80626, l_paymentTypeString, l_paymentType, jvrv, jvx := "", jvcN80355, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_paymentGatewayNameVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_paymentGatewayNameVector := ::AbSqlBean:getColumnWhere_3( PaymentGatewayData_jcls():f_NAME:toString_0(), StoreFrontData_jcls():getInstance_0():f_NAME:toString_0(), l_storeName )
            IF ( l_paymentGatewayNameVector != NIL )
                l_paymentGatewayVector := BasicArrayListD():jinit_BasicArrayListD_0()
                l_size := l_paymentGatewayNameVector:size_0()
                l_i := 0
                jvforN80626 := .T.
                DO WHILE IIF( jvforN80626, ( jvforN80626 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                    l_paymentTypeString := l_paymentGatewayNameVector:get_1( l_i )
                    l_paymentType := BasicPaymentTypeUtil_jcls():getInstance_0():get_1( l_paymentTypeString )
                    l_paymentGatewayVector:add_1( l_paymentType )
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"findPaymentTypeVectorByStore()" )
                ENDIF
                jvrv := l_paymentGatewayVector
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := BasicArrayListD():jinit_BasicArrayListD_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN80355
            IF ValType( jvcN80355 ) != "C"
                jvcN80355 := JR_Caught( jvcN80355 )
                IF JR_InstanceOf( jvcN80355, "Exception" )
                l_e := jvcN80355
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"findPaymentTypeVectorByStore", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN80355 )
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

    
METHOD remove_2(l_storeName, l_paymentType) CLASS PaymentGatewayEntity
   LOCAL l_whereHashMap, jvcN81202, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME:toString_0(), l_storeName )
            l_whereHashMap:put_2( PaymentGatewayData_jcls():f_NAME:toString_0(), l_paymentType:getName_0() )
            ::AbSqlBean:deleteWhere_1( l_whereHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"remove" )
            ENDIF
        RECOVER USING jvcN81202
            IF ValType( jvcN81202 ) != "C"
                jvcN81202 := JR_Caught( jvcN81202 )
                IF JR_InstanceOf( jvcN81202, "Exception" )
                l_e := jvcN81202
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"remove", l_e )
            ENDIF
                ELSE
                    Break( jvcN81202 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createTableStatement_0() CLASS PaymentGatewayEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE )
        l_stringBuffer:append_1( Self:f_tableName )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_START )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_ID:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_AUTO_INCR_86683e0931 )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_ENABLE )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_NAME:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentData_jcls():f_METHOD )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_MODE:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_TESTPROTOCOL:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_TESTSERVER:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_TESTPORT:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_TESTPATH:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SERVERPROTOCOL:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SERVER:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SERVERPORT:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SERVERPATH:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( UserData_jcls():f_USERNAME )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( UserData_jcls():f_PASSWORD )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_TIMEOUT:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYPROTOCOL:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYSERVER:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYPORT:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYPATH:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYUSERNAME:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYPASSWORD:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_PROXYTIMEOUT:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL1:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL2:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL3:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL4:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL5:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL6:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL7:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL8:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_SPECIAL9:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( EntryData_jcls():getInstance_0():f_TIMECREATED )
        l_stringBuffer:append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_PRIMARY_KEY )
        l_stringBuffer:append_1( PaymentGatewayData_jcls():f_ID:toString_0() )
        l_stringBuffer:append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS PaymentGatewayEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS PaymentGatewayEntity
        RETURN ::AbSqlBean:dropTable_0()



