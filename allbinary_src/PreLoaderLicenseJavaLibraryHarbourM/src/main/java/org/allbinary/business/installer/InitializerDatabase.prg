// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS InitializerDatabase INHERIT JObject
   VAR f_logUtil
   VAR f_adminDbUserName
   VAR f_adminDbPassword
   VAR f_adminJdbcDriver
   VAR f_adminSchema
   VAR f_adminServer
   VAR f_adminPort
   VAR f_initDb
   METHOD initFields_InitializerDatabase()
   METHOD jinit_InitializerDatabase_2_AbeC_8a938d2f80(l_abeClientInformation, l_map)
   METHOD jinit_InitializerDatabase_2_AbeC_cd9a450192(l_abeClientInformation, l_initHashMap)
   METHOD getFormData_2(l_abeClientInformation, l_hashMap)
   METHOD isJdbcDriverValid_1(l_jdbcDriverClassPathString)
   METHOD isValid_0()
   METHOD getJdbcDriverValidationInfo_1(l_jdbcDriver)
   METHOD getInvalidInfo_0()
   METHOD createUsers_0()
   METHOD createDatabases_0()
   METHOD createTables_0()
   METHOD getAdminDbUserName_0()
   METHOD setAdminDbUserName_1(l_adminDbUserName)
   METHOD getAdminDbPassword_0()
   METHOD setAdminDbPassword_1(l_adminDbPassword)
   METHOD getAdminJdbcDriver_0()
   METHOD setAdminJdbcDriver_1(l_adminJdbcDriver)
   METHOD getAdminSchema_0()
   METHOD setAdminSchema_1(l_adminSchema)
   METHOD getAdminServer_0()
   METHOD setAdminServer_1(l_adminServer)
   METHOD getAdminPort_0()
   METHOD setAdminPort_1(l_adminPort)
   METHOD jinit_InitializerDatabase_2(a1, a2)
ENDCLASS

CREATE CLASS InitializerDatabase_jstatics
   VAR f_MAXDB INIT 30
   VAR f_MAX INIT 16
   VAR f_MIN INIT 4
   VAR f_MINPASSWORD INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION InitializerDatabase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitializerDatabase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitializerDatabase_jstatics
   RETURN Self

METHOD initFields_InitializerDatabase() CLASS InitializerDatabase
   InitializerDatabase_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_InitializerDatabase_2_AbeC_8a938d2f80(l_abeClientInformation, l_map) CLASS InitializerDatabase
   LOCAL l_stringBuffer, l_hashMap, l_keys, l_keyArray, l_size, l_index, jvforN71901, l_key, l_values
   ::JObject:jinit_JObject_0()
   ::initFields_InitializerDatabase()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keys := l_map:keySet_0()
        l_keyArray := l_keys:toArray_0()
        l_size := Len( l_keyArray )
        l_index := 0
        jvforN71901 := .T.
        DO WHILE IIF( jvforN71901, ( jvforN71901 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := l_keyArray[ l_index + 1 ]
            l_values := l_map:get_1( l_key )
            l_hashMap:put_2( String_jcls():newString_1( l_key ), String_jcls():newString_1( l_values[ 1 ] ) )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"key: " )
            l_stringBuffer:append_1( l_key )
            l_stringBuffer:append_1( e" Value: " )
            l_stringBuffer:append_1( l_values[ 1 ] )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getFormData()" )
        ENDDO
        ::getFormData_2( l_abeClientInformation, l_hashMap )
   RETURN Self

    
METHOD jinit_InitializerDatabase_2_AbeC_cd9a450192(l_abeClientInformation, l_initHashMap) CLASS InitializerDatabase
   ::JObject:jinit_JObject_0()
   ::initFields_InitializerDatabase()
        ::getFormData_2( l_abeClientInformation, l_initHashMap )
   RETURN Self

    
METHOD getFormData_2(l_abeClientInformation, l_hashMap) CLASS InitializerDatabase
   LOCAL l_initializerData, l_dbConnectionInfo, l_adminDbName, jvcN72633, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_initializerData := InitializerData_jcls():getInstance_0()
            ::setAdminDbUserName_1( l_hashMap:get_1( l_initializerData:f_DBUSER ) )
            ::setAdminDbPassword_1( l_hashMap:get_1( l_initializerData:f_DBPASSWORD ) )
            ::setAdminJdbcDriver_1( l_hashMap:get_1( l_initializerData:f_ADMINJDBCDRIVER ) )
            ::setAdminSchema_1( l_hashMap:get_1( l_initializerData:f_ADMINSCHEMA ) )
            ::setAdminServer_1( l_hashMap:get_1( l_initializerData:f_ADMINSERVER ) )
            ::setAdminPort_1( l_hashMap:get_1( l_initializerData:f_ADMINPORT ) )
            l_dbConnectionInfo := DbConnectionInfo():jinit_DbConnectionInfo_0()
            l_adminDbName := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            l_dbConnectionInfo:setJdbcDriver_1( ::getAdminJdbcDriver_0() )
            l_dbConnectionInfo:setName_1( l_adminDbName )
            l_dbConnectionInfo:setUserName_1( ::getAdminDbUserName_0() )
            l_dbConnectionInfo:setPassword_1( ::getAdminDbPassword_0() )
            l_dbConnectionInfo:setSchema_1( ::getAdminSchema_0() )
            l_dbConnectionInfo:setServer_1( ::getAdminServer_0() )
            l_dbConnectionInfo:setPort_1( ::getAdminPort_0() )
            Self:f_initDb := DynamicInitDb():jinit_DynamicInitDb_2( l_abeClientInformation, l_dbConnectionInfo )
        RECOVER USING jvcN72633
            IF ValType( jvcN72633 ) != "C"
                jvcN72633 := JR_Caught( jvcN72633 )
                IF JR_InstanceOf( jvcN72633, "Exception" )
                l_e := jvcN72633
            Self:f_logUtil:put_4( e"Unable to get form data", Self, e"getFormData()", l_e )
                ELSE
                    Break( jvcN72633 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isJdbcDriverValid_1(l_jdbcDriverClassPathString) CLASS InitializerDatabase
   LOCAL jvrv, jvx := "", jvcN73600, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Class_jcls():forName_1( l_jdbcDriverClassPathString ):newInstance_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73600
            IF ValType( jvcN73600 ) != "C"
                jvcN73600 := JR_Caught( jvcN73600 )
                IF JR_InstanceOf( jvcN73600, "Exception" )
                l_e := jvcN73600
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN73600 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS InitializerDatabase
   LOCAL l_isValid, l_stringValidationUtil
        l_isValid := .T.
        IF ( ! ::isJdbcDriverValid_1( Self:f_adminJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_adminDbUserName, InitializerDatabase_jcls():f_MIN, InitializerDatabase_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_adminDbPassword, InitializerDatabase_jcls():f_MINPASSWORD, InitializerDatabase_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        RETURN l_isValid

    
METHOD getJdbcDriverValidationInfo_1(l_jdbcDriver) CLASS InitializerDatabase
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"The JDBC driver (" )
        l_stringBuffer:append_1( l_jdbcDriver )
        l_stringBuffer:append_1( e") you have provided is not valid.<br/>" )
        RETURN l_stringBuffer:toString_0()

    
METHOD getInvalidInfo_0() CLASS InitializerDatabase
   LOCAL l_isValid, l_isJdbcDriversValid, l_stringBuffer, l_stringValidationUtil
        l_isValid := .T.
        l_isJdbcDriversValid := .T.
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( ! ::isJdbcDriverValid_1( Self:f_adminJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( ::getAdminJdbcDriver_0() ) )
        ENDIF
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_adminDbUserName, InitializerDatabase_jcls():f_MIN, InitializerDatabase_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Admin username should be < " + JR_Str( InitializerDatabase_jcls():f_MAX ) ) + e" and > " ) + JR_Str( InitializerDatabase_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_adminDbPassword, InitializerDatabase_jcls():f_MINPASSWORD, InitializerDatabase_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Admin password should be < " + JR_Str( InitializerDatabase_jcls():f_MAX ) ) + e" and > " ) + JR_Str( InitializerDatabase_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_isJdbcDriversValid )
            l_stringBuffer:append_1( InitializerData_jcls():getInstance_0():getJdbcDriverSolutionInfo_0() )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD createUsers_0() CLASS InitializerDatabase
   LOCAL jvrv, jvx := "", jvcN75187, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_initDb:addUsers_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75187
            IF ValType( jvcN75187 ) != "C"
                jvcN75187 := JR_Caught( jvcN75187 )
                IF JR_InstanceOf( jvcN75187, "Exception" )
                l_e := jvcN75187
            Self:f_logUtil:put_4( e"Unable to Create Users", Self, e"createUsers()", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN75187 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createDatabases_0() CLASS InitializerDatabase
   LOCAL jvrv, jvx := "", jvcN75344, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_initDb:addDatabases_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75344
            IF ValType( jvcN75344 ) != "C"
                jvcN75344 := JR_Caught( jvcN75344 )
                IF JR_InstanceOf( jvcN75344, "Exception" )
                l_e := jvcN75344
            Self:f_logUtil:put_4( e"Unable to Create Databases", Self, e"createDatabases()", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN75344 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD createTables_0() CLASS InitializerDatabase
   LOCAL jvrv, jvx := "", jvcN75497, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_initDb:addTables_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75497
            IF ValType( jvcN75497 ) != "C"
                jvcN75497 := JR_Caught( jvcN75497 )
                IF JR_InstanceOf( jvcN75497, "Exception" )
                l_e := jvcN75497
            Self:f_logUtil:put_4( e"Unable to Create Tables", Self, e"createTables()", l_e )
            RETURN .F.
                ELSE
                    Break( jvcN75497 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getAdminDbUserName_0() CLASS InitializerDatabase
        RETURN Self:f_adminDbUserName

    
METHOD setAdminDbUserName_1(l_adminDbUserName) CLASS InitializerDatabase
        Self:f_adminDbUserName := l_adminDbUserName
    RETURN NIL

    
METHOD getAdminDbPassword_0() CLASS InitializerDatabase
        RETURN Self:f_adminDbPassword

    
METHOD setAdminDbPassword_1(l_adminDbPassword) CLASS InitializerDatabase
        Self:f_adminDbPassword := l_adminDbPassword
    RETURN NIL

    
METHOD getAdminJdbcDriver_0() CLASS InitializerDatabase
        RETURN Self:f_adminJdbcDriver

    
METHOD setAdminJdbcDriver_1(l_adminJdbcDriver) CLASS InitializerDatabase
        Self:f_adminJdbcDriver := l_adminJdbcDriver
    RETURN NIL

    
METHOD getAdminSchema_0() CLASS InitializerDatabase
        RETURN Self:f_adminSchema

    
METHOD setAdminSchema_1(l_adminSchema) CLASS InitializerDatabase
        Self:f_adminSchema := l_adminSchema
    RETURN NIL

    
METHOD getAdminServer_0() CLASS InitializerDatabase
        RETURN Self:f_adminServer

    
METHOD setAdminServer_1(l_adminServer) CLASS InitializerDatabase
        Self:f_adminServer := l_adminServer
    RETURN NIL

    
METHOD getAdminPort_0() CLASS InitializerDatabase
        RETURN Self:f_adminPort

    
METHOD setAdminPort_1(l_adminPort) CLASS InitializerDatabase
        Self:f_adminPort := l_adminPort
    RETURN NIL


METHOD jinit_InitializerDatabase_2(a1, a2) CLASS InitializerDatabase
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "Map")
        RETURN ::jinit_InitializerDatabase_2_AbeC_8a938d2f80(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_InitializerDatabase_2_AbeC_cd9a450192(a1, a2)
    ENDIF
    RETURN ::jinit_InitializerDatabase_2_AbeC_8a938d2f80(a1, a2)


