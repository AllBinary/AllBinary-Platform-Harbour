// Generated Code Do Not Modify
// package org.allbinary.logic.communication.ftp.configuration
#include "hbclass.ch"

CREATE CLASS FtpConfigurationMapping INHERIT JObject
   VAR f_ftpConfigurationInterface
   METHOD initFields_FtpConfigurationMapping()
   METHOD jifaces()
   METHOD jinit_FtpConfigurationMapping_1(l_ftpConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS FtpConfigurationMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FtpConfigurationMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FtpConfigurationMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FtpConfigurationMapping_jstatics
   RETURN Self

METHOD initFields_FtpConfigurationMapping() CLASS FtpConfigurationMapping
   FtpConfigurationMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS FtpConfigurationMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jinit_FtpConfigurationMapping_1(l_ftpConfigurationInterface) CLASS FtpConfigurationMapping
   ::JObject:jinit_JObject_0()
   ::initFields_FtpConfigurationMapping()
        Self:f_ftpConfigurationInterface := l_ftpConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS FtpConfigurationMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( FtpConfigurationData_jcls():f_SERVER, Self:f_ftpConfigurationInterface:getServer_0() )
        l_hashMap:put_2( FtpConfigurationData_jcls():f_USERNAME, Self:f_ftpConfigurationInterface:getUserName_0() )
        l_hashMap:put_2( FtpConfigurationData_jcls():f_PASSWORD, Self:f_ftpConfigurationInterface:getPassword_0() )
        l_hashMap:put_2( FtpConfigurationData_jcls():f_PATH, Self:f_ftpConfigurationInterface:getPath_0() )
        RETURN l_hashMap

    
METHOD getKey_0() CLASS FtpConfigurationMapping
        RETURN FtpConfigurationData_jcls():f_NAME

    
METHOD toVector_0() CLASS FtpConfigurationMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_ftpConfigurationInterface:getServer_0() )
        l_vector:add_1( Self:f_ftpConfigurationInterface:getUserName_0() )
        l_vector:add_1( Self:f_ftpConfigurationInterface:getPassword_0() )
        l_vector:add_1( Self:f_ftpConfigurationInterface:getPath_0() )
        RETURN l_vector



