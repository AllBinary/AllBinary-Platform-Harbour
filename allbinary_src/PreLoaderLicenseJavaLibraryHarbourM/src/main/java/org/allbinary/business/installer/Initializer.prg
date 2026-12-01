// Generated Code Do Not Modify
// package org.allbinary.business.installer
#include "hbclass.ch"

CREATE CLASS Initializer INHERIT JObject
   VAR f_logUtil
   VAR f_userJdbcDriver
   VAR f_userName
   VAR f_userUserName
   VAR f_userPassword
   VAR f_userSchema
   VAR f_userServer
   VAR f_userPort
   VAR f_historyJdbcDriver
   VAR f_historyName
   VAR f_historyUserName
   VAR f_historyPassword
   VAR f_historySchema
   VAR f_historyServer
   VAR f_historyPort
   VAR f_logJdbcDriver
   VAR f_logName
   VAR f_logUserName
   VAR f_logPassword
   VAR f_logSchema
   VAR f_logServer
   VAR f_logPort
   VAR f_inventoryJdbcDriver
   VAR f_inventoryName
   VAR f_inventoryUserName
   VAR f_inventoryPassword
   VAR f_inventorySchema
   VAR f_inventoryServer
   VAR f_inventoryPort
   VAR f_staticPagesJdbcDriver
   VAR f_staticPagesName
   VAR f_staticPagesUserName
   VAR f_staticPagesPassword
   VAR f_staticPagesSchema
   VAR f_staticPagesServer
   VAR f_staticPagesPort
   METHOD initFields_Initializer()
   METHOD jinit_Initializer_1_Map(l_map)
   METHOD jinit_Initializer_1_HashMap(l_initHashMap)
   METHOD getFormData_1(l_hashMap)
   METHOD isJdbcDriverValid_1(l_jdbcDriverClassPathString)
   METHOD isValid_0()
   METHOD getJdbcDriverValidationInfo_1(l_jdbcDriver)
   METHOD getJdbcDriverSolutionInfo_0()
   METHOD getInvalidInfo_0()
   METHOD set_0()
   METHOD jinit_Initializer_1(a1)
ENDCLASS

CREATE CLASS Initializer_jstatics
   VAR f_MAXDB INIT 30
   VAR f_MAX INIT 16
   VAR f_MIN INIT 4
   VAR f_MINPASSWORD INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION Initializer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Initializer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Initializer_jstatics
   RETURN Self

METHOD initFields_Initializer() CLASS Initializer
   Initializer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_Initializer_1_Map(l_map) CLASS Initializer
   LOCAL l_stringBuffer, l_hashMap, l_keys, l_keyArray, l_size, l_index, jvforN72892, l_key, l_values
   ::JObject:jinit_JObject_0()
   ::initFields_Initializer()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_keys := l_map:keySet_0()
        l_keyArray := l_keys:toArray_0()
        l_size := Len( l_keyArray )
        l_index := 0
        jvforN72892 := .T.
        DO WHILE IIF( jvforN72892, ( jvforN72892 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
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
        ::getFormData_1( l_hashMap )
   RETURN Self

    
METHOD jinit_Initializer_1_HashMap(l_initHashMap) CLASS Initializer
   ::JObject:jinit_JObject_0()
   ::initFields_Initializer()
        ::getFormData_1( l_initHashMap )
   RETURN Self

    
METHOD getFormData_1(l_hashMap) CLASS Initializer
   LOCAL l_initializerData, jvcN73532, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_initializerData := InitializerData_jcls():getInstance_0()
            Self:f_userJdbcDriver := l_hashMap:get_1( l_initializerData:f_CUSTOMERJDBCDRIVER )
            Self:f_userName := l_hashMap:get_1( l_initializerData:f_CUSTOMERNAME )
            Self:f_userUserName := l_hashMap:get_1( l_initializerData:f_CUSTOMERUSERNAME )
            Self:f_userPassword := l_hashMap:get_1( l_initializerData:f_CUSTOMERPASSWORD )
            Self:f_userSchema := l_hashMap:get_1( l_initializerData:f_CUSTOMERSCHEMA )
            Self:f_userServer := l_hashMap:get_1( l_initializerData:f_CUSTOMERSERVER )
            Self:f_userPort := l_hashMap:get_1( l_initializerData:f_CUSTOMERPORT )
            Self:f_historyJdbcDriver := l_hashMap:get_1( l_initializerData:f_HISTORYJDBCDRIVER )
            Self:f_historyName := l_hashMap:get_1( l_initializerData:f_HISTORYNAME )
            Self:f_historyUserName := l_hashMap:get_1( l_initializerData:f_HISTORYUSERNAME )
            Self:f_historyPassword := l_hashMap:get_1( l_initializerData:f_HISTORYPASSWORD )
            Self:f_historySchema := l_hashMap:get_1( l_initializerData:f_HISTORYSCHEMA )
            Self:f_historyServer := l_hashMap:get_1( l_initializerData:f_HISTORYSERVER )
            Self:f_historyPort := l_hashMap:get_1( l_initializerData:f_HISTORYPORT )
            Self:f_logJdbcDriver := l_hashMap:get_1( l_initializerData:f_LOGJDBCDRIVER )
            Self:f_logName := l_hashMap:get_1( l_initializerData:f_LOGNAME )
            Self:f_logUserName := l_hashMap:get_1( l_initializerData:f_LOGUSERNAME )
            Self:f_logPassword := l_hashMap:get_1( l_initializerData:f_LOGPASSWORD )
            Self:f_logSchema := l_hashMap:get_1( l_initializerData:f_LOGSCHEMA )
            Self:f_logServer := l_hashMap:get_1( l_initializerData:f_LOGSERVER )
            Self:f_logPort := l_hashMap:get_1( l_initializerData:f_LOGPORT )
            Self:f_inventoryJdbcDriver := l_hashMap:get_1( l_initializerData:f_INVENTORYJDBCDRIVER )
            Self:f_inventoryName := l_hashMap:get_1( l_initializerData:f_INVENTORYNAME )
            Self:f_inventoryUserName := l_hashMap:get_1( l_initializerData:f_INVENTORYUSERNAME )
            Self:f_inventoryPassword := l_hashMap:get_1( l_initializerData:f_INVENTORYPASSWORD )
            Self:f_inventorySchema := l_hashMap:get_1( l_initializerData:f_INVENTORYSCHEMA )
            Self:f_inventoryServer := l_hashMap:get_1( l_initializerData:f_INVENTORYSERVER )
            Self:f_inventoryPort := l_hashMap:get_1( l_initializerData:f_INVENTORYPORT )
            Self:f_staticPagesJdbcDriver := l_hashMap:get_1( l_initializerData:f_STATICPAGESJDBCDRIVER )
            Self:f_staticPagesName := l_hashMap:get_1( l_initializerData:f_STATICPAGESNAME )
            Self:f_staticPagesUserName := l_hashMap:get_1( l_initializerData:f_STATICPAGESUSERNAME )
            Self:f_staticPagesPassword := l_hashMap:get_1( l_initializerData:f_STATICPAGESPASSWORD )
            Self:f_staticPagesSchema := l_hashMap:get_1( l_initializerData:f_STATICPAGESSCHEMA )
            Self:f_staticPagesServer := l_hashMap:get_1( l_initializerData:f_STATICPAGESSERVER )
            Self:f_staticPagesPort := l_hashMap:get_1( l_initializerData:f_STATICPAGESPORT )
        RECOVER USING jvcN73532
            IF ValType( jvcN73532 ) != "C"
                jvcN73532 := JR_Caught( jvcN73532 )
                IF JR_InstanceOf( jvcN73532, "Exception" )
                l_e := jvcN73532
            Self:f_logUtil:put_4( e"Unable to get form data", Self, e"getFormData()", l_e )
                ELSE
                    Break( jvcN73532 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD isJdbcDriverValid_1(l_jdbcDriverClassPathString) CLASS Initializer
   LOCAL jvrv, jvx := "", jvcN76053, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Class_jcls():forName_1( l_jdbcDriverClassPathString ):newInstance_0()
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76053
            IF ValType( jvcN76053 ) != "C"
                jvcN76053 := JR_Caught( jvcN76053 )
                IF JR_InstanceOf( jvcN76053, "Exception" )
                l_e := jvcN76053
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_PRELOADERERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76053 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD isValid_0() CLASS Initializer
   LOCAL l_isValid, l_stringValidationUtil
        l_isValid := .T.
        IF ( ! ::isJdbcDriverValid_1( Self:f_userJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_userName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_userUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_userPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_historyJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_historyName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_historyUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_historyPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_logJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_logName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_logUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_logPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_inventoryJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_inventoryPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_staticPagesJdbcDriver ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPagesName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPagesUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_staticPagesPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_isValid := .F.
        ENDIF
        RETURN l_isValid

    
METHOD getJdbcDriverValidationInfo_1(l_jdbcDriver) CLASS Initializer
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"The JDBC driver (" )
        l_stringBuffer:append_1( l_jdbcDriver )
        l_stringBuffer:append_1( e") you have provided is not valid.<br/>" )
        RETURN l_stringBuffer:toString_0()

    
METHOD getJdbcDriverSolutionInfo_0() CLASS Initializer
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>" )
        l_stringBuffer:append_1( e"1. A JDBC driver you specified is not in your classpath.<br/>" )
        l_stringBuffer:append_1( e"Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>" )
        l_stringBuffer:append_1( e"Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>" )
        l_stringBuffer:append_1( e"Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>" )
        l_stringBuffer:append_1( e"2. The JDBC driver you specified does not exit.<br/>" )
        l_stringBuffer:append_1( e"Solution: Get a JDBC driver. <br/>" )
        l_stringBuffer:append_1( e"3. The JDBC driver you specified is not valid.<br/>" )
        l_stringBuffer:append_1( e"Solution: Use a valid JDBC driver.<p/>" )
        RETURN l_stringBuffer:toString_0()

    
METHOD getInvalidInfo_0() CLASS Initializer
   LOCAL l_isJdbcDriversValid, l_stringBuffer, l_stringValidationUtil
        l_isJdbcDriversValid := .T.
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( ! ::isJdbcDriverValid_1( Self:f_userJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( Self:f_userJdbcDriver ) )
        ENDIF
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_userName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_stringBuffer:append_1( ( ( ( ( e"User db name should be < " + JR_Str( Initializer_jcls():f_MAXDB ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_userUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"User db username should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_userPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"User DB password should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_historyJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( Self:f_historyJdbcDriver ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_historyName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_stringBuffer:append_1( ( ( ( ( e"History db should be < " + JR_Str( Initializer_jcls():f_MAXDB ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_historyUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"History db username should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_historyPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"History db password should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_logJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( Self:f_logJdbcDriver ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_logName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_stringBuffer:append_1( ( ( ( ( e"Log db should be < " + JR_Str( Initializer_jcls():f_MAXDB ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_logUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Log db username should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_logPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Log db password should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_inventoryJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( Self:f_inventoryJdbcDriver ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_stringBuffer:append_1( ( ( ( ( e"Inventory db should be < " + JR_Str( Initializer_jcls():f_MAXDB ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_inventoryUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Inventory db username should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_inventoryPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Inventory DB password should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! ::isJdbcDriverValid_1( Self:f_staticPagesJdbcDriver ) )
            l_isJdbcDriversValid := .F.
            l_stringBuffer:append_1( ::getJdbcDriverValidationInfo_1( Self:f_staticPagesJdbcDriver ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPagesName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAXDB ) )
            l_stringBuffer:append_1( ( ( ( ( e"Static Pages db should be < " + JR_Str( Initializer_jcls():f_MAXDB ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidRequired_3( Self:f_staticPagesUserName, Initializer_jcls():f_MIN, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Static Pages db username should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MIN ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_stringValidationUtil:isValidNotRequired_3( Self:f_staticPagesPassword, Initializer_jcls():f_MINPASSWORD, Initializer_jcls():f_MAX ) )
            l_stringBuffer:append_1( ( ( ( ( e"Static Pages DB password should be < " + JR_Str( Initializer_jcls():f_MAX ) ) + e" and > " ) + JR_Str( Initializer_jcls():f_MINPASSWORD ) ) + e" characters in length.<br />" ) )
        ENDIF
        IF ( ! l_isJdbcDriversValid )
            l_stringBuffer:append_1( ::getJdbcDriverSolutionInfo_0() )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD set_0() CLASS Initializer
   LOCAL l_userDbInitInfo, l_historyDbInitInfo, l_logDbInitInfo, l_staticPagesDbInitInfo, l_inventoryDbInitInfo
        Self:f_logUtil:putF_3( e"Creating DB connection files", Self, e"set()" )
        l_userDbInitInfo := UserDbInitInfo():jinit_UserDbInitInfo_1( .F. )
        l_userDbInitInfo:setJdbcDriver_1( Self:f_userJdbcDriver )
        l_userDbInitInfo:setName_1( Self:f_userName )
        l_userDbInitInfo:setUserName_1( Self:f_userUserName )
        l_userDbInitInfo:setPassword_1( Self:f_userPassword )
        l_userDbInitInfo:setSchema_1( Self:f_userSchema )
        l_userDbInitInfo:setServer_1( Self:f_userServer )
        l_userDbInitInfo:setPort_1( Self:f_userPort )
        l_userDbInitInfo:setHasRead_1( .T. )
        l_userDbInitInfo:write_0()
        l_historyDbInitInfo := HistoryDbInitInfo():jinit_HistoryDbInitInfo_1( .F. )
        l_historyDbInitInfo:setJdbcDriver_1( Self:f_historyJdbcDriver )
        l_historyDbInitInfo:setName_1( Self:f_historyName )
        l_historyDbInitInfo:setUserName_1( Self:f_historyUserName )
        l_historyDbInitInfo:setPassword_1( Self:f_historyPassword )
        l_historyDbInitInfo:setSchema_1( Self:f_historySchema )
        l_historyDbInitInfo:setServer_1( Self:f_historyServer )
        l_historyDbInitInfo:setPort_1( Self:f_historyPort )
        l_historyDbInitInfo:setHasRead_1( .T. )
        l_historyDbInitInfo:write_0()
        l_logDbInitInfo := LogDbInitInfo():jinit_LogDbInitInfo_1( .F. )
        l_logDbInitInfo:setJdbcDriver_1( Self:f_logJdbcDriver )
        l_logDbInitInfo:setName_1( Self:f_logName )
        l_logDbInitInfo:setUserName_1( Self:f_logUserName )
        l_logDbInitInfo:setPassword_1( Self:f_logPassword )
        l_logDbInitInfo:setSchema_1( Self:f_logSchema )
        l_logDbInitInfo:setServer_1( Self:f_logServer )
        l_logDbInitInfo:setPort_1( Self:f_logPort )
        l_logDbInitInfo:setHasRead_1( .T. )
        l_logDbInitInfo:write_0()
        l_staticPagesDbInitInfo := StaticPagesDbInitInfo():jinit_StaticPagesDbInitInfo_1( .F. )
        l_staticPagesDbInitInfo:setJdbcDriver_1( Self:f_staticPagesJdbcDriver )
        l_staticPagesDbInitInfo:setName_1( Self:f_staticPagesName )
        l_staticPagesDbInitInfo:setUserName_1( Self:f_staticPagesUserName )
        l_staticPagesDbInitInfo:setPassword_1( Self:f_staticPagesPassword )
        l_staticPagesDbInitInfo:setSchema_1( Self:f_staticPagesSchema )
        l_staticPagesDbInitInfo:setServer_1( Self:f_staticPagesServer )
        l_staticPagesDbInitInfo:setPort_1( Self:f_staticPagesPort )
        l_staticPagesDbInitInfo:setHasRead_1( .T. )
        l_staticPagesDbInitInfo:write_0()
        l_inventoryDbInitInfo := InventoryDbInitInfo():jinit_InventoryDbInitInfo_1( .F. )
        l_inventoryDbInitInfo:setJdbcDriver_1( Self:f_inventoryJdbcDriver )
        l_inventoryDbInitInfo:setName_1( Self:f_inventoryName )
        l_inventoryDbInitInfo:setUserName_1( Self:f_inventoryUserName )
        l_inventoryDbInitInfo:setPassword_1( Self:f_inventoryPassword )
        l_inventoryDbInitInfo:setSchema_1( Self:f_inventorySchema )
        l_inventoryDbInitInfo:setServer_1( Self:f_inventoryServer )
        l_inventoryDbInitInfo:setPort_1( Self:f_inventoryPort )
        l_inventoryDbInitInfo:setHasRead_1( .T. )
        l_inventoryDbInitInfo:write_0()
        Self:f_logUtil:putF_3( e"Created DB connection files", Self, e"set()" )
    RETURN NIL


METHOD jinit_Initializer_1(a1) CLASS Initializer
    IF JR_IsA(a1, "Map")
        RETURN ::jinit_Initializer_1_Map(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_Initializer_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_Initializer_1_Map(a1)


