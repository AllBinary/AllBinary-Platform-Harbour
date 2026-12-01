// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.server
#include "hbclass.ch"

CREATE CLASS EmailServerConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_accountName
   VAR f_password
   VAR f_smtpServer
   METHOD initFields_EmailServerConfiguration()
   METHOD jifaces()
   METHOD jinit_EmailServerConfiguration_0()
   METHOD jinit_EmailServerConfiguration_1(l_hashMap)
   METHOD jinit_EmailServerConfiguration_3(l_account, l_password, l_server)
   METHOD setSmtpServer_1(l_value)
   METHOD getSmtpServer_0()
   METHOD getAccountName_0()
   METHOD setAccountName_1(l_accountName)
   METHOD getPassword_0()
   METHOD setPassword_1(l_password)
   METHOD log_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS EmailServerConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailServerConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailServerConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailServerConfiguration_jstatics
   RETURN Self

METHOD initFields_EmailServerConfiguration() CLASS EmailServerConfiguration
   EmailServerConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EmailServerConfiguration
   RETURN " EmailServerConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_EmailServerConfiguration_0() CLASS EmailServerConfiguration
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfiguration()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setSmtpServer_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

    
METHOD jinit_EmailServerConfiguration_1(l_hashMap) CLASS EmailServerConfiguration
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfiguration()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, e"EmailServerConfiguration(HashMap)" )
        ENDIF
        ::setAccountName_1( l_hashMap:get_1( EmailServerConfigurationData_jcls():f_ACCOUNT ) )
        ::setPassword_1( l_hashMap:get_1( EmailServerConfigurationData_jcls():f_PASSWORD ) )
        ::setSmtpServer_1( l_hashMap:get_1( EmailServerConfigurationData_jcls():f_SERVER ) )
        ::log_0()
   RETURN Self

    
METHOD jinit_EmailServerConfiguration_3(l_account, l_password, l_server) CLASS EmailServerConfiguration
   LOCAL l_commonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfiguration()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, e"EmailServerConfiguration(HashMap)" )
        ENDIF
        ::setAccountName_1( l_account )
        ::setPassword_1( l_password )
        ::setSmtpServer_1( l_server )
        ::log_0()
   RETURN Self

    
METHOD setSmtpServer_1(l_value) CLASS EmailServerConfiguration
        Self:f_smtpServer := l_value
    RETURN NIL

    
METHOD getSmtpServer_0() CLASS EmailServerConfiguration
        RETURN Self:f_smtpServer

    
METHOD getAccountName_0() CLASS EmailServerConfiguration
        RETURN Self:f_accountName

    
METHOD setAccountName_1(l_accountName) CLASS EmailServerConfiguration
        Self:f_accountName := l_accountName
    RETURN NIL

    
METHOD getPassword_0() CLASS EmailServerConfiguration
        RETURN Self:f_password

    
METHOD setPassword_1(l_password) CLASS EmailServerConfiguration
        Self:f_password := l_password
    RETURN NIL

    
METHOD log_0() CLASS EmailServerConfiguration
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( ::toString_0(), Self, e"EmailServerConfiguration" )
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS EmailServerConfiguration
        RETURN ( ( ( ( ( ( e"Email Server Configuration:\n" + e"Smtp Server: \n" ) + JR_Str( ::getSmtpServer_0() ) ) + e"\nAccount Name: " ) + JR_Str( ::getAccountName_0() ) ) + e"\nPassword: " ) + JR_Str( ::getPassword_0() ) )



