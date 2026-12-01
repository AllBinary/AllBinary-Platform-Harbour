// Generated Code Do Not Modify
// package org.allbinary.business.user.modules.configuration
#include "hbclass.ch"

CREATE CLASS UserConfiguration INHERIT JObject
   VAR f_userEmailConfigurationInterface
   VAR f_timeCreated
   VAR f_timeLastModified
   METHOD initFields_UserConfiguration()
   METHOD jifaces()
   METHOD jinit_UserConfiguration_0()
   METHOD jinit_UserConfiguration_1(l_hashMap)
   METHOD getUserEmailConfigurationInterface_0()
   METHOD setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface)
   METHOD getTimeCreated_0()
   METHOD getTimeLastModified_0()
   METHOD setTimeCreated_1(l_timeCreated)
   METHOD setTimeLastModified_1(l_timeLastModified)
ENDCLASS

CREATE CLASS UserConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserConfiguration_jstatics
   RETURN Self

METHOD initFields_UserConfiguration() CLASS UserConfiguration
   UserConfiguration_jcls()
   RETURN Self

METHOD jifaces() CLASS UserConfiguration
   RETURN " UserConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_UserConfiguration_0() CLASS UserConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfiguration()
        Self:f_userEmailConfigurationInterface := UserEmailConfiguration():jinit_UserEmailConfiguration_0()
        Self:f_timeCreated := TimeCreated():jinit_TimeCreated_1( 0 )
        Self:f_timeLastModified := TimeLastModified():jinit_TimeLastModified_1( 0 )
   RETURN Self

    
METHOD jinit_UserConfiguration_1(l_hashMap) CLASS UserConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserConfiguration()
        Self:f_userEmailConfigurationInterface := UserEmailConfiguration():jinit_UserEmailConfiguration_1( l_hashMap )
        Self:f_timeCreated := TimeCreated():jinit_TimeCreated_1( l_hashMap:get_1( EntryData_jcls():getInstance_0():f_TIMECREATED ) )
        Self:f_timeLastModified := TimeLastModified():jinit_TimeLastModified_1( l_hashMap:get_1( EntryData_jcls():getInstance_0():f_LASTMODIFIED ) )
   RETURN Self

    
METHOD getUserEmailConfigurationInterface_0() CLASS UserConfiguration
        RETURN Self:f_userEmailConfigurationInterface

    
METHOD setUserEmailConfigurationInterface_1(l_userEmailConfigurationInterface) CLASS UserConfiguration
        Self:f_userEmailConfigurationInterface := l_userEmailConfigurationInterface
    RETURN NIL

    
METHOD getTimeCreated_0() CLASS UserConfiguration
        RETURN Self:f_timeCreated

    
METHOD getTimeLastModified_0() CLASS UserConfiguration
        RETURN Self:f_timeLastModified

    
METHOD setTimeCreated_1(l_timeCreated) CLASS UserConfiguration
        Self:f_timeCreated := l_timeCreated
    RETURN NIL

    
METHOD setTimeLastModified_1(l_timeLastModified) CLASS UserConfiguration
        Self:f_timeLastModified := l_timeLastModified
    RETURN NIL



