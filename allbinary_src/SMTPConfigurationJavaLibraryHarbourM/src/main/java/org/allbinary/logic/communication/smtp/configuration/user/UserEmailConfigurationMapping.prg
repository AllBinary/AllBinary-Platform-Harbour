// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user
#include "hbclass.ch"

CREATE CLASS UserEmailConfigurationMapping INHERIT JObject
   VAR f_userEmailConfigurationInterface
   MESSAGE initFields_UserEmailConfigurationMapping METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailConfigurationMapping_1 METHOD jm2(l_userEmailConfigurationInterface)
   METHOD toHashMap_0()
   METHOD getKey_0()
   METHOD toVector_0()
ENDCLASS

CREATE CLASS UserEmailConfigurationMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailConfigurationMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailConfigurationMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailConfigurationMapping_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailConfigurationMapping
   UserEmailConfigurationMapping_jcls()
   RETURN Self

METHOD jifaces() CLASS UserEmailConfigurationMapping
   RETURN " TableMappingInterface " + ::JObject:jifaces()

    
METHOD jm2(l_userEmailConfigurationInterface) CLASS UserEmailConfigurationMapping
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfigurationMapping()
        Self:f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
   RETURN Self

    
METHOD toHashMap_0() CLASS UserEmailConfigurationMapping
   LOCAL l_hashMap
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        RETURN l_hashMap

    
METHOD getKey_0() CLASS UserEmailConfigurationMapping
        RETURN UserEmailConfigurationData_jcls():f_NAME

    
METHOD toVector_0() CLASS UserEmailConfigurationMapping
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_vector



