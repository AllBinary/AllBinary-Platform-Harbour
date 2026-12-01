// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user
#include "hbclass.ch"

CREATE CLASS UserEmailConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_userEmailEventsConfigurationInterface
   METHOD initFields_UserEmailConfiguration()
   METHOD jifaces()
   METHOD jinit_UserEmailConfiguration_0()
   METHOD jinit_UserEmailConfiguration_1(l_hashMap)
   MESSAGE getUserEmailEventsConfigurationInterface_0 METHOD jm1()
   MESSAGE setUserEmailEventsConfigurationInterface_1 METHOD jm2(l_userEmailEventsConfigurationInterface)
ENDCLASS

CREATE CLASS UserEmailConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailConfiguration_jstatics
   RETURN Self

METHOD initFields_UserEmailConfiguration() CLASS UserEmailConfiguration
   UserEmailConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailConfiguration
   RETURN " UserEmailConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_UserEmailConfiguration_0() CLASS UserEmailConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfiguration()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setUserEmailEventsConfigurationInterface_1( UserEmailEventsConfiguration():jinit_UserEmailEventsConfiguration_0() )
   RETURN Self

    
METHOD jinit_UserEmailConfiguration_1(l_hashMap) CLASS UserEmailConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailConfiguration()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setUserEmailEventsConfigurationInterface_1( UserEmailEventsConfiguration():jinit_UserEmailEventsConfiguration_1( l_hashMap ) )
   RETURN Self

    
METHOD jm1() CLASS UserEmailConfiguration
        RETURN Self:f_userEmailEventsConfigurationInterface

    
METHOD jm2(l_userEmailEventsConfigurationInterface) CLASS UserEmailConfiguration
        Self:f_userEmailEventsConfigurationInterface := l_userEmailEventsConfigurationInterface
    RETURN NIL



