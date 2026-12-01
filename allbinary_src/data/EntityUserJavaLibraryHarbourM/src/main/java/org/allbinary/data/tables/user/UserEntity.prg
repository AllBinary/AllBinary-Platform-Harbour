// Generated Code Do Not Modify
// package org.allbinary.data.tables.user
#include "hbclass.ch"

CREATE CLASS UserEntity INHERIT AbSqlBean
   VAR f_logUtil
   VAR f_tableName
   VAR f_COMMAND_SUCCESS_FOR_USER
   VAR f_PASSWORD_LABEL
   VAR f_EQUALS
   VAR f_COMMAND_SUCCESS_BUT_LOGIN_FAILED
   VAR f_INVALID_PASSWORD_LABEL
   VAR f_NOT_EQUAL
   VAR f_END_QUOTES
   METHOD initFields_UserEntity()
   METHOD jifaces()
   METHOD jinit_UserEntity_0()
   METHOD insert_1(l_values)
   METHOD getAdministrators_0()
   METHOD getStoreManagers_1(l_storeFrontInterface)
   METHOD getCustomers_0()
   METHOD getUsersWithRole_1(l_userRole)
   METHOD getUsers_1(l_storeFrontInterface)
   METHOD getUser_1(l_userName)
   METHOD deleteWhere_2(l_key, l_value)
   METHOD login_2(l_userName, l_password)
   METHOD update_2(l_userName, l_updatedValues)
   METHOD dropTables_0()
   METHOD createTableStatement_0()
   METHOD createTable_0()
   METHOD dropTable_0()
ENDCLASS

CREATE CLASS UserEntity_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEntity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEntity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEntity_jstatics
   RETURN Self

METHOD initFields_UserEntity() CLASS UserEntity
   UserEntity_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_tableName := e"user"
    ::f_COMMAND_SUCCESS_FOR_USER := e"Command Success for user: "
    ::f_PASSWORD_LABEL := e" Password: "
    ::f_EQUALS := e"=="
    ::f_COMMAND_SUCCESS_BUT_LOGIN_FAILED := e"Command Success but login failed for user: "
    ::f_INVALID_PASSWORD_LABEL := e" Password: \n\""
    ::f_NOT_EQUAL := e"\"!=\""
    ::f_END_QUOTES := CommonSeps_jcls():getInstance_0():f_QUOTE
   RETURN Self

METHOD jifaces() CLASS UserEntity
   RETURN " UserEntityInterface " + ::AbSqlBean:jifaces()

    
METHOD jinit_UserEntity_0() CLASS UserEntity
        ::AbSqlBean:jinit_AbSqlBean_1( UserDbInitInfo():jinit_UserDbInitInfo_0() )
        ::initFields_UserEntity()
        ::setTableName_1( Self:f_tableName )
   RETURN Self

    
METHOD insert_1(l_values) CLASS UserEntity
   LOCAL jvcN78435, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, ::f_INSERT )
            ENDIF
        RECOVER USING jvcN78435
            IF ValType( jvcN78435 ) != "C"
                jvcN78435 := JR_Caught( jvcN78435 )
                IF JR_InstanceOf( jvcN78435, "Exception" )
                l_e := jvcN78435
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, ::f_INSERT, l_e )
            ENDIF
                ELSE
                    Break( jvcN78435 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getAdministrators_0() CLASS UserEntity
        RETURN ::getUsersWithRole_1( UserRoleFactory_jcls():getInstance_0():f_ADMINISTRATOR )

    
METHOD getStoreManagers_1(l_storeFrontInterface) CLASS UserEntity
   LOCAL l_keysAndValues, l_usersVector, l_usersHashMapVector, l_size, l_i, jvforN79189, l_userHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_usersVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues:put_2( UserRoleData_jcls():f_NAME:toString_0(), UserRoleFactory_jcls():getInstance_0():f_STOREMANAGER:toString_0() )
        l_keysAndValues:put_2( UserData_jcls():f_PERMISSIONS, l_storeFrontInterface:getName_0() )
        l_usersHashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_usersHashMapVector:size_0()
        l_i := 0
        jvforN79189 := .T.
        DO WHILE IIF( jvforN79189, ( jvforN79189 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_userHashMap := l_usersHashMapVector:get_1( l_i )
            IF ( l_userHashMap != NIL )
                l_usersVector:add_1( User():jinit_User_1( l_userHashMap ) )
            ENDIF
        ENDDO
        RETURN l_usersVector

    
METHOD getCustomers_0() CLASS UserEntity
        RETURN ::getUsersWithRole_1( UserRoleFactory_jcls():getInstance_0():f_CUSTOMER )

    
METHOD getUsersWithRole_1(l_userRole) CLASS UserEntity
   LOCAL l_keysAndValues, l_usersVector, l_usersHashMapVector, l_size, l_index, jvforN79801, l_userHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_usersVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues:put_2( UserRoleData_jcls():f_NAME:toString_0(), l_userRole:toString_0() )
        l_usersHashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_usersHashMapVector:size_0()
        l_index := 0
        jvforN79801 := .T.
        DO WHILE IIF( jvforN79801, ( jvforN79801 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userHashMap := l_usersHashMapVector:get_1( l_index )
            IF ( l_userHashMap != NIL )
                l_usersVector:add_1( User():jinit_User_1( l_userHashMap ) )
            ENDIF
        ENDDO
        RETURN l_usersVector

    
METHOD getUsers_1(l_storeFrontInterface) CLASS UserEntity
   LOCAL l_keysAndValues, l_usersVector, l_usersHashMapVector, l_size, l_index, jvforN80329, l_userHashMap
        l_keysAndValues := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_usersVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_keysAndValues:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, l_storeFrontInterface:getName_0() )
        l_usersHashMapVector := ::AbSqlBean:getRows_1( l_keysAndValues )
        l_size := l_usersHashMapVector:size_0()
        l_index := 0
        jvforN80329 := .T.
        DO WHILE IIF( jvforN80329, ( jvforN80329 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userHashMap := l_usersHashMapVector:get_1( l_index )
            IF ( l_userHashMap != NIL )
                l_usersVector:add_1( User():jinit_User_1( l_userHashMap ) )
            ENDIF
        ENDDO
        RETURN l_usersVector

    
METHOD getUser_1(l_userName) CLASS UserEntity
   LOCAL l_row, l_userHashMap
        l_row := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_row:put_2( UserData_jcls():f_USERNAME, l_userName )
        l_userHashMap := ::AbSqlBean:getRow_1( l_row )
        IF ( l_userHashMap != NIL )
            RETURN CreateUserFactory_jcls():getInstance_1( l_userHashMap )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD deleteWhere_2(l_key, l_value) CLASS UserEntity
   LOCAL jvcN80890, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::AbSqlBean:deleteWhere_2( l_key, l_value )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_SUCCESS, Self, e"deleteWhere" )
            ENDIF
        RECOVER USING jvcN80890
            IF ValType( jvcN80890 ) != "C"
                jvcN80890 := JR_Caught( jvcN80890 )
                IF JR_InstanceOf( jvcN80890, "Exception" )
                l_e := jvcN80890
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"deleteWhere", l_e )
            ENDIF
                ELSE
                    Break( jvcN80890 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD login_2(l_userName, l_password) CLASS UserEntity
   LOCAL l_isUserNameAndPasswordCorrect, l_result, l_encryption, jvrv, jvx := "", l_stringBuffer, jvcN81265, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isUserNameAndPasswordCorrect := 0
            l_result := ::AbSqlBean:getField_3( UserData_jcls():f_USERNAME, l_userName, UserData_jcls():f_PASSWORD )
            l_encryption := ::AbSqlBean:getField_3( UserData_jcls():f_USERNAME, l_userName, EntryData_jcls():getInstance_0():f_ENCRYPTION )
            IF ( ( l_encryption != NIL ) .AND. ( l_encryption:compareTo_1( Self:f_stringUtil:f_EMPTY_STRING ) != 0 ) )
                l_isUserNameAndPasswordCorrect := l_result:compareTo_1( SuperCrypt():jinit_SuperCrypt_1( l_encryption:intValue_0() ):encrypt_1( l_password ) )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    Self:f_logUtil:putF_3( ( ( e"Command Success but login failed for user: " + l_userName ) + e" because user did not exist" ), Self, e"login" )
                ENDIF
                jvrv := GLOBALS2_jcls():f_LOGINFAILED
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( l_isUserNameAndPasswordCorrect == 0 )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( Self:f_COMMAND_SUCCESS_FOR_USER )
                    l_stringBuffer:append_1( l_userName )
                    l_stringBuffer:append_1( Self:f_PASSWORD_LABEL )
                    l_stringBuffer:append_1( l_password )
                    l_stringBuffer:append_1( Self:f_EQUALS )
                    l_stringBuffer:append_1( l_result )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"login" )
                ENDIF
                jvrv := GLOBALS2_jcls():f_LOGINSUCCESS
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( Self:f_COMMAND_SUCCESS_BUT_LOGIN_FAILED )
                    l_stringBuffer:append_1( l_userName )
                    l_stringBuffer:append_1( Self:f_INVALID_PASSWORD_LABEL )
                    l_stringBuffer:append_1( SuperCrypt():jinit_SuperCrypt_1( l_encryption:intValue_0() ):encrypt_1( l_password ) )
                    l_stringBuffer:append_1( Self:f_NOT_EQUAL )
                    l_stringBuffer:append_1( l_result )
                    l_stringBuffer:append_1( Self:f_END_QUOTES )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"login" )
                ENDIF
                jvrv := GLOBALS2_jcls():f_LOGINFAILED
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN81265
            IF ValType( jvcN81265 ) != "C"
                jvcN81265 := JR_Caught( jvcN81265 )
                IF JR_InstanceOf( jvcN81265, "Exception" )
                l_e := jvcN81265
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLLOGGING )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_FAILURE, Self, e"login", l_e )
            ENDIF
            RETURN e"Error"
                ELSE
                    Break( jvcN81265 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_2(l_userName, l_updatedValues) CLASS UserEntity
        ::AbSqlBean:updateWhere_3( UserData_jcls():f_USERNAME, l_userName, l_updatedValues )
    RETURN NIL

    
METHOD dropTables_0() CLASS UserEntity
        RETURN ::AbSqlBean:dropTable_0()

    
METHOD createTableStatement_0() CLASS UserEntity
   LOCAL l_entryData, l_stringBuffer
        l_entryData := EntryData_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_sqlStrings:f_CREATE_TABLE ):append_1( ::f_tableName ):append_1( Self:f_sqlStrings:f_START ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( UserData_jcls():f_PREFIXNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_FIRSTNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_LASTNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_MIDDLENAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_SUFFIXNAME ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_COMPANY ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_POSITIONATCOMPANY ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_MAINEMAIL ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( UserData_jcls():f_SECONDARYEMAIL ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_HOMEPHONE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_CELLPHONE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_WORKPHONE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_OTHERCONTACT ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_ELECTRONICDEVICE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_FAX ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserRoleData_jcls():f_NAME:toString_0() ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( UserData_jcls():f_CONFIGURATION ):append_1( Self:f_sqlTypeStrings:f_BLOB_NOT_NULL ):append_1( UserData_jcls():f_PERMISSIONS ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( l_entryData:f_ENCRYPTION ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( UserData_jcls():f_SECRET ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( UserData_jcls():f_PASSWORD ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN_NOT_NULL ):append_1( l_entryData:f_ENABLE ):append_1( Self:f_sqlTypeStrings:f_MAX_CHAR_COLUMN ):append_1( l_entryData:f_TIMECREATED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( l_entryData:f_LASTMODIFIED ):append_1( Self:f_sqlTypeStrings:f_MAX_BIG_INT_UNSIGNED_NOT_NULL ):append_1( Self:f_sqlStrings:f_PRIMARY_KEY ):append_1( UserData_jcls():f_USERNAME ):append_1( Self:f_sqlStrings:f_END )
        RETURN l_stringBuffer:toString_0()

    
METHOD createTable_0() CLASS UserEntity
        RETURN ::AbSqlBean:createTable_1( ::createTableStatement_0() )

    
METHOD dropTable_0() CLASS UserEntity
        RETURN ::AbSqlBean:dropTable_0()



