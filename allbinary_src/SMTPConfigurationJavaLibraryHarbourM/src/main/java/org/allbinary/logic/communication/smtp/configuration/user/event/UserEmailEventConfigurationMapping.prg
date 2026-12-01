// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventConfigurationMapping INHERIT JObject
   VAR f_userEmailEventConfigurationInterface
   MESSAGE initFields_UserEmailEventConfigu_56f348af92 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventConfigurationMapping_1 METHOD jm2(l_userEmailEventConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS UserEmailEventConfigurationMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventConfigurationMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventConfigurationMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventConfigurationMapping_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventConfigurationMapping
   UserEmailEventConfigurationMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventConfigurationMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_userEmailEventConfigurationInterface) CLASS UserEmailEventConfigurationMapping
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfigu_56f348af92()
        Self:f_userEmailEventConfigurationInterface := l_userEmailEventConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS UserEmailEventConfigurationMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( UserEmailEventConfigurationData_jcls():f_NAME, Self:f_userEmailEventConfigurationInterface:getName_0() )
        l_hashMap:put_2( UserEmailEventConfigurationData_jcls():f_LISTENER_CLASSPATH, Self:f_userEmailEventConfigurationInterface:getEventListenerClassPath_0() )
        RETURN l_hashMap

    
METHOD getKey_0() CLASS UserEmailEventConfigurationMapping
        RETURN UserEmailEventConfigurationData_jcls():f_NAME

    
METHOD toVector_0() CLASS UserEmailEventConfigurationMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( Self:f_userEmailEventConfigurationInterface:getName_0() )
        l_vector:add_1( Self:f_userEmailEventConfigurationInterface:getEventListenerClassPath_0() )
        RETURN l_vector



