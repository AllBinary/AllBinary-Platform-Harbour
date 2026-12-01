// Generated Code Do Not Modify
// package org.allbinary.business.init.db
#include "hbclass.ch"

CREATE CLASS DbConnectionInfo INHERIT JObject
   VAR f_jdbcDriver
   VAR f_name
   VAR f_userName
   VAR f_password
   VAR f_schema
   VAR f_server
   VAR f_port
   VAR f_url
   VAR f_host
   VAR f_SCHEMA_SEP
   VAR f_USER_NAME_KEY
   VAR f_PASSWORD_KEY
   METHOD initFields_DbConnectionInfo()
   METHOD jifaces()
   METHOD jinit_DbConnectionInfo_0()
   METHOD updateUrl_0()
   METHOD getUrl_0()
   METHOD getJdbcDriver_0()
   METHOD getName_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD updateHost_0()
   METHOD getHost_0()
   METHOD getSchema_0()
   METHOD getServer_0()
   METHOD getPort_0()
   METHOD setJdbcDriver_1(l_value)
   METHOD setName_1(l_value)
   METHOD setUserName_1(l_value)
   METHOD setPassword_1(l_value)
   METHOD setSchema_1(l_value)
   METHOD setServer_1(l_value)
   METHOD setPort_1(l_value)
   METHOD getUserNameKey_0()
   METHOD getPasswordKey_0()
ENDCLASS

CREATE CLASS DbConnectionInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DbConnectionInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DbConnectionInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DbConnectionInfo_jstatics
   RETURN Self

METHOD initFields_DbConnectionInfo() CLASS DbConnectionInfo
   DbConnectionInfo_jcls()
    ::f_SCHEMA_SEP := e"://"
    ::f_USER_NAME_KEY := e"?user="
    ::f_PASSWORD_KEY := ( e"" + Chr( 38 ) + e"password=" )
   RETURN Self

METHOD jifaces() CLASS DbConnectionInfo
   RETURN " DatabaseConnectionInfoInterface " + ::JObject:jifaces()

    
METHOD jinit_DbConnectionInfo_0() CLASS DbConnectionInfo
   ::JObject:jinit_JObject_0()
   ::initFields_DbConnectionInfo()
   RETURN Self

    
METHOD updateUrl_0() CLASS DbConnectionInfo
   LOCAL l_stringBuffer
        ::updateHost_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::getHost_0() )
        l_stringBuffer:append_1( ::getName_0() )
        l_stringBuffer:append_1( ::getUserNameKey_0() )
        l_stringBuffer:append_1( ::getUserName_0() )
        l_stringBuffer:append_1( ::getPasswordKey_0() )
        l_stringBuffer:append_1( ::getPassword_0() )
        Self:f_url := l_stringBuffer:toString_0()
    RETURN NIL

    
METHOD getUrl_0() CLASS DbConnectionInfo
        RETURN Self:f_url

    
METHOD getJdbcDriver_0() CLASS DbConnectionInfo
        RETURN Self:f_jdbcDriver

    
METHOD getName_0() CLASS DbConnectionInfo
        RETURN Self:f_name

    
METHOD getUserName_0() CLASS DbConnectionInfo
        RETURN Self:f_userName

    
METHOD getPassword_0() CLASS DbConnectionInfo
        RETURN Self:f_password

    
METHOD updateHost_0() CLASS DbConnectionInfo
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::getSchema_0() )
        l_stringBuffer:append_1( Self:f_SCHEMA_SEP )
        l_stringBuffer:append_1( ::getServer_0() )
        IF ( ( ::getPort_0() != NIL ) .AND. ( ::getPort_0():length_0() > 1 ) )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_COLON )
            l_stringBuffer:append_1( ::getPort_0() )
        ENDIF
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        Self:f_host := l_stringBuffer:toString_0()
    RETURN NIL

    
METHOD getHost_0() CLASS DbConnectionInfo
        RETURN Self:f_host

    
METHOD getSchema_0() CLASS DbConnectionInfo
        RETURN Self:f_schema

    
METHOD getServer_0() CLASS DbConnectionInfo
        RETURN Self:f_server

    
METHOD getPort_0() CLASS DbConnectionInfo
        RETURN Self:f_port

    
METHOD setJdbcDriver_1(l_value) CLASS DbConnectionInfo
        Self:f_jdbcDriver := l_value
    RETURN NIL

    
METHOD setName_1(l_value) CLASS DbConnectionInfo
        Self:f_name := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD setUserName_1(l_value) CLASS DbConnectionInfo
        Self:f_userName := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS DbConnectionInfo
        Self:f_password := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD setSchema_1(l_value) CLASS DbConnectionInfo
        Self:f_schema := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD setServer_1(l_value) CLASS DbConnectionInfo
        Self:f_server := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD setPort_1(l_value) CLASS DbConnectionInfo
        Self:f_port := l_value
        ::updateUrl_0()
    RETURN NIL

    
METHOD getUserNameKey_0() CLASS DbConnectionInfo
        RETURN Self:f_USER_NAME_KEY

    
METHOD getPasswordKey_0() CLASS DbConnectionInfo
        RETURN Self:f_PASSWORD_KEY



