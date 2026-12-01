// Generated Code Do Not Modify
// package org.allbinary.logic.communication.ftp.configuration
#include "hbclass.ch"

CREATE CLASS FtpConfiguration INHERIT JObject
   VAR f_ftpServer
   VAR f_ftpPath
   VAR f_ftpUserName
   VAR f_ftpPassword
   METHOD initFields_FtpConfiguration()
   METHOD jifaces()
   METHOD jinit_FtpConfiguration_0()
   METHOD jinit_FtpConfiguration_1(l_hashMap)
   METHOD getServer_0()
   METHOD getPath_0()
   METHOD getUserName_0()
   METHOD getPassword_0()
   METHOD setServer_1(l_value)
   METHOD setPath_1(l_value)
   METHOD setUserName_1(l_value)
   METHOD setPassword_1(l_value)
ENDCLASS

CREATE CLASS FtpConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FtpConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FtpConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FtpConfiguration_jstatics
   RETURN Self

METHOD initFields_FtpConfiguration() CLASS FtpConfiguration
   FtpConfiguration_jcls()
   RETURN Self

METHOD jifaces() CLASS FtpConfiguration
   RETURN " FtpConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_FtpConfiguration_0() CLASS FtpConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfiguration()
   RETURN Self

    
METHOD jinit_FtpConfiguration_1(l_hashMap) CLASS FtpConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfiguration()
        Self:f_ftpServer := l_hashMap:get_1( FtpConfigurationData_jcls():f_SERVER )
        Self:f_ftpPath := l_hashMap:get_1( FtpConfigurationData_jcls():f_PATH )
        Self:f_ftpUserName := l_hashMap:get_1( FtpConfigurationData_jcls():f_USERNAME )
        Self:f_ftpPassword := l_hashMap:get_1( FtpConfigurationData_jcls():f_PASSWORD )
   RETURN Self

    
METHOD getServer_0() CLASS FtpConfiguration
        RETURN Self:f_ftpServer

    
METHOD getPath_0() CLASS FtpConfiguration
        RETURN Self:f_ftpPath

    
METHOD getUserName_0() CLASS FtpConfiguration
        RETURN Self:f_ftpUserName

    
METHOD getPassword_0() CLASS FtpConfiguration
        RETURN Self:f_ftpPassword

    
METHOD setServer_1(l_value) CLASS FtpConfiguration
        Self:f_ftpServer := l_value
    RETURN NIL

    
METHOD setPath_1(l_value) CLASS FtpConfiguration
        Self:f_ftpPath := l_value
    RETURN NIL

    
METHOD setUserName_1(l_value) CLASS FtpConfiguration
        Self:f_ftpUserName := l_value
    RETURN NIL

    
METHOD setPassword_1(l_value) CLASS FtpConfiguration
        Self:f_ftpPassword := l_value
    RETURN NIL



