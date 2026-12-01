// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventsConfigurationMapping INHERIT JObject
   VAR f_userEmailEventsConfigurationInterface
   MESSAGE initFields_UserEmailEventsConfig_072efbc6d1 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventsConfigurationMapping_1 METHOD jm2(l_userEmailEventsConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS UserEmailEventsConfigurationMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventsConfigurationMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventsConfigurationMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventsConfigurationMapping_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventsConfigurationMapping
   UserEmailEventsConfigurationMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventsConfigurationMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_userEmailEventsConfigurationInterface) CLASS UserEmailEventsConfigurationMapping
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfig_072efbc6d1()
        Self:f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS UserEmailEventsConfigurationMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN l_hashMap

    
METHOD getKey_0() CLASS UserEmailEventsConfigurationMapping
        RETURN UserEmailEventsConfigurationData_jcls():f_NAME

    
METHOD toVector_0() CLASS UserEmailEventsConfigurationMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_vector



