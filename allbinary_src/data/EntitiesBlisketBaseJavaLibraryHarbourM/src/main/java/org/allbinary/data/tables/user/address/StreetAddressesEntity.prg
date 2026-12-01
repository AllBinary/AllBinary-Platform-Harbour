// Generated Code Do Not Modify
// package org.allbinary.data.tables.user.address
#include "hbclass.ch"

CREATE CLASS StreetAddressesEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_userName
   METHOD initFields_StreetAddressesEntity()
   METHOD jifaces()
   METHOD jinit_StreetAddressesEntity_0()
   METHOD jinit_StreetAddressesEntity_1(l_userName)
   METHOD remove_1(l_index)
   METHOD add_1(l_address)
   METHOD add_2(l_address, l_index)
   METHOD update_1(l_address)
   METHOD getLastId_0()
   METHOD get_0()
   METHOD get_1(l_index)
   METHOD getDefault_0()
   METHOD setDefault_1(l_value)
   METHOD getUserName_0()
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD drop_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS StreetAddressesEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StreetAddressesEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StreetAddressesEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StreetAddressesEntity_jstatics
   RETURN Self

METHOD initFields_StreetAddressesEntity() CLASS StreetAddressesEntity
   StreetAddressesEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS StreetAddressesEntity
   RETURN " StreetAddressesEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_StreetAddressesEntity_0() CLASS StreetAddressesEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_StreetAddressesEntity()
   RETURN Self

    
METHOD jinit_StreetAddressesEntity_1(l_userName) CLASS StreetAddressesEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_StreetAddressesEntity()
        Self:f_userName := l_userName
   RETURN Self

    
METHOD remove_1(l_index) CLASS StreetAddressesEntity
   LOCAL l_whereHashMap, jvcN74329, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_whereHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereHashMap:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            l_whereHashMap:put_2( StreetAddressData_jcls():f_ID, l_index:toString_0() )
            ::AbSqlBean:deleteWhere_1( l_whereHashMap )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"remove" )
            ENDIF
        RECOVER USING jvcN74329
            IF ValType( jvcN74329 ) != "C"
                jvcN74329 := JR_Caught( jvcN74329 )
                IF JR_InstanceOf( jvcN74329, "Exception" )
                l_e := jvcN74329
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"remove", l_e )
            ENDIF
                ELSE
                    Break( jvcN74329 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD add_1(l_address) CLASS StreetAddressesEntity
        ::add_2( l_address, TableDataFactory_jcls():getInstance_0():f_INTEGER_MAX_VALUE_STRING )
    RETURN NIL

    
METHOD add_2(l_address, l_index) CLASS StreetAddressesEntity
   LOCAL l_values, l_calendar, l_time, jvcN74943, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := BasicArrayListD():jinit_BasicArrayListD_0()
            l_values:add_1( l_index )
            l_values:add_1( Self:f_userName )
            l_values:add_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            l_values:add_1( l_address:getName_0() )
            l_values:add_1( l_address:getStreet_0() )
            l_values:add_1( l_address:getCity_0() )
            l_values:add_1( l_address:getState_0() )
            l_values:add_1( l_address:getCode_0() )
            l_values:add_1( l_address:getCountry_0() )
            l_calendar := Calendar_jcls():getInstance_0()
            l_time := String_jcls():newString_1( l_calendar:getTimeInMillis_0():toString_0() )
            l_values:add_1( l_time )
            ::AbSqlBean:insert_1( l_values )
            ::setDefault_1( ::getLastId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"add" )
            ENDIF
        RECOVER USING jvcN74943
            IF ValType( jvcN74943 ) != "C"
                jvcN74943 := JR_Caught( jvcN74943 )
                IF JR_InstanceOf( jvcN74943, "Exception" )
                l_e := jvcN74943
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN74943 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD update_1(l_address) CLASS StreetAddressesEntity
   LOCAL l_addressHashMap, l_whereKeyValuePairs, jvcN75876, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_addressHashMap := l_address:toHashMap_0()
            l_whereKeyValuePairs := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyValuePairs:put_2( StreetAddressData_jcls():f_ID, l_address:getId_0() )
            l_whereKeyValuePairs:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            ::AbSqlBean:updateWhere_2( l_whereKeyValuePairs, l_addressHashMap )
            ::setDefault_1( l_address:getId_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"update" )
            ENDIF
        RECOVER USING jvcN75876
            IF ValType( jvcN75876 ) != "C"
                jvcN75876 := JR_Caught( jvcN75876 )
                IF JR_InstanceOf( jvcN75876, "Exception" )
                l_e := jvcN75876
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"add", l_e )
            ENDIF
                ELSE
                    Break( jvcN75876 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getLastId_0() CLASS StreetAddressesEntity
        RETURN ::AbSqlBean:getLargestIntegerInColumnWhere_3( StreetAddressData_jcls():f_ID, UserData_jcls():f_USERNAME, ::f_userName )

    
METHOD get_0() CLASS StreetAddressesEntity
   LOCAL l_streetAddressVector, l_keyAndValue, l_addressList, l_size, l_index, jvforN76803, l_addressHashMap, l_streetAddress, jvrv, jvx := "", jvcN76560, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_streetAddressVector := BasicArrayListD():jinit_BasicArrayListD_0()
            l_keyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyAndValue:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            l_addressList := ::AbSqlBean:getRows_1( l_keyAndValue )
            l_size := l_addressList:size_0()
            l_index := 0
            jvforN76803 := .T.
            DO WHILE IIF( jvforN76803, ( jvforN76803 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_addressHashMap := l_addressList:get_1( l_index )
                l_streetAddress := StreetAddress():jinit_StreetAddress_1( l_addressHashMap )
                IF ( l_streetAddress != NIL )
                    l_streetAddressVector:add_1( l_streetAddress )
                ENDIF
            ENDDO
            jvrv := l_streetAddressVector
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76560
            IF ValType( jvcN76560 ) != "C"
                jvcN76560 := JR_Caught( jvcN76560 )
                IF JR_InstanceOf( jvcN76560, "Exception" )
                l_e := jvcN76560
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN76560 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD get_1(l_index) CLASS StreetAddressesEntity
   LOCAL l_keyAndValue, l_addressHashMap, jvrv, jvx := "", jvcN77276, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_keyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_keyAndValue:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            l_keyAndValue:put_2( StreetAddressData_jcls():f_ID, l_index:toString_0() )
            l_addressHashMap := ::AbSqlBean:getRow_1( l_keyAndValue )
            IF ( l_addressHashMap != NIL )
                jvrv := StreetAddress():jinit_StreetAddress_1( l_addressHashMap )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN77276
            IF ValType( jvcN77276 ) != "C"
                jvcN77276 := JR_Caught( jvcN77276 )
                IF JR_InstanceOf( jvcN77276, "Exception" )
                l_e := jvcN77276
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, Self:f_commonStrings:f_GET, l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN77276 )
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

    
METHOD getDefault_0() CLASS StreetAddressesEntity
   LOCAL l_addressHashMap, l_updateKeyAndValue, l_streetAddress, jvrv, jvx := "", jvcN77790, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_addressHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_updateKeyAndValue:put_2( StreetAddressData_jcls():f_DEFAULT, StreetAddressData_jcls():f_DEFAULT )
            l_updateKeyAndValue:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            l_addressHashMap := ::AbSqlBean:getRow_1( l_updateKeyAndValue )
            IF ( l_addressHashMap != NIL )
                l_streetAddress := StreetAddress():jinit_StreetAddress_1( l_addressHashMap )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"getDefault" )
                ENDIF
                jvrv := l_streetAddress
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( e"No Default Address Found", Self, e"getDefault" )
                ENDIF
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN77790
            IF ValType( jvcN77790 ) != "C"
                jvcN77790 := JR_Caught( jvcN77790 )
                IF JR_InstanceOf( jvcN77790, "Exception" )
                l_e := jvcN77790
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"getDefault", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN77790 )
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

    
METHOD setDefault_1(l_value) CLASS StreetAddressesEntity
   LOCAL l_updateKeyAndValue, l_whereKeyAndValue, l_streetAddress, jvcN78554, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_updateKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_whereKeyAndValue:put_2( UserData_jcls():f_USERNAME, Self:f_userName )
            l_streetAddress := ::getDefault_0()
            IF ( l_streetAddress != NIL )
                l_updateKeyAndValue:put_2( StreetAddressData_jcls():f_DEFAULT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
                l_whereKeyAndValue:put_2( StreetAddressData_jcls():f_ID, l_streetAddress:getId_0() )
                ::AbSqlBean:updateWhere_2( l_whereKeyAndValue, l_updateKeyAndValue )
            ENDIF
            l_whereKeyAndValue:put_2( StreetAddressData_jcls():f_ID, l_value )
            l_updateKeyAndValue:put_2( StreetAddressData_jcls():f_DEFAULT, StreetAddressData_jcls():f_DEFAULT )
            ::AbSqlBean:updateWhere_2( l_whereKeyAndValue, l_updateKeyAndValue )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"setDefault" )
            ENDIF
        RECOVER USING jvcN78554
            IF ValType( jvcN78554 ) != "C"
                jvcN78554 := JR_Caught( jvcN78554 )
                IF JR_InstanceOf( jvcN78554, "Exception" )
                l_e := jvcN78554
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"setShippingAddress", l_e )
            ENDIF
                ELSE
                    Break( jvcN78554 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getUserName_0() CLASS StreetAddressesEntity
        RETURN Self:f_userName

    
METHOD createTableStatement_0() CLASS StreetAddressesEntity
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::getTableName_0() ):append_1( Self:f_sqlStrings:f_START ):append_1( StreetAddressData_jcls():f_ID ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_AUTO_INCR_86683e0931 ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StreetAddressData_jcls():f_DEFAULT ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StreetAddressData_jcls():f_NAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( StreetAddressData_jcls():f_STREET ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( StreetAddressData_jcls():f_CITY ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( StreetAddressData_jcls():f_STATE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( StreetAddressData_jcls():f_CODE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( StreetAddressData_jcls():f_COUNTRY ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( EntryData_jcls():getInstance_0():f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( StreetAddressData_jcls():f_ID ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS StreetAddressesEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD drop_0() CLASS StreetAddressesEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD dropTable_0() CLASS StreetAddressesEntity
        RETURN ::AbSqlBean:dropTable_0()



