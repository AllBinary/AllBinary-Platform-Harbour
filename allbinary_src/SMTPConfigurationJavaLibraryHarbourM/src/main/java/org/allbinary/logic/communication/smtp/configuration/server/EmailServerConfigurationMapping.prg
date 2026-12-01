// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.server
#include "hbclass.ch"

CREATE CLASS EmailServerConfigurationMapping INHERIT JObject
   VAR f_emailServerConfigurationInterface
   MESSAGE initFields_EmailServerConfigurationMapping METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_EmailServerConfigurationMapping_1 METHOD jm2(l_emailServerConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS EmailServerConfigurationMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailServerConfigurationMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailServerConfigurationMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailServerConfigurationMapping_jstatics
   RETURN Self

METHOD jm1() CLASS EmailServerConfigurationMapping
   EmailServerConfigurationMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS EmailServerConfigurationMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_emailServerConfigurationInterface) CLASS EmailServerConfigurationMapping
   ::JObject:jinit_JObject_0()
   ::initFields_EmailServerConfigurationMapping()
        Self:f_emailServerConfigurationInterface := l_emailServerConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS EmailServerConfigurationMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( EmailServerConfigurationData_jcls():f_SERVER, Self:f_emailServerConfigurationInterface:getSmtpServer_0() )
        l_hashMap:put_2( EmailServerConfigurationData_jcls():f_ACCOUNT, Self:f_emailServerConfigurationInterface:getAccountName_0() )
        l_hashMap:put_2( EmailServerConfigurationData_jcls():f_PASSWORD, Self:f_emailServerConfigurationInterface:getPassword_0() )
        RETURN l_hashMap

    
METHOD getKey_0() CLASS EmailServerConfigurationMapping
        RETURN EmailServerConfigurationData_jcls():f_NAME

    
METHOD toVector_0() CLASS EmailServerConfigurationMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_emailServerConfigurationInterface:getSmtpServer_0() )
        RETURN l_vector



