// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_name
   VAR f_eventListenerClassPath
   MESSAGE initFields_UserEmailEventConfiguration METHOD jm1()
   METHOD jifaces()
   METHOD jinit_UserEmailEventConfiguration_0()
   METHOD jinit_UserEmailEventConfiguration_1(l_hashMap)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getEventListenerClassPath_0()
   METHOD setEventListenerClassPath_1(l_eventListenerClassPath)
   METHOD log_0()
ENDCLASS

CREATE CLASS UserEmailEventConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventConfiguration
   UserEmailEventConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventConfiguration
   RETURN " UserEmailEventConfigurationInterface " + ::JObject:jifaces()

    
METHOD jinit_UserEmailEventConfiguration_0() CLASS UserEmailEventConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfiguration()
        ::setName_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::setEventListenerClassPath_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( e"New", Self, e" Constructor" )
        ENDIF
   RETURN Self

    
METHOD jinit_UserEmailEventConfiguration_1(l_hashMap) CLASS UserEmailEventConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventConfiguration()
        ::setName_1( l_hashMap:get_1( UserEmailEventConfigurationData_jcls():f_NAME ) )
        ::setEventListenerClassPath_1( l_hashMap:get_1( UserEmailEventConfigurationData_jcls():f_LISTENER_CLASSPATH ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( ( e"Log: " + JR_Str( ::log_0() ) ), Self, e" Constructor" )
        ENDIF
   RETURN Self

    
METHOD getName_0() CLASS UserEmailEventConfiguration
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS UserEmailEventConfiguration
        Self:f_name := l_name
    RETURN NIL

    
METHOD getEventListenerClassPath_0() CLASS UserEmailEventConfiguration
        RETURN Self:f_eventListenerClassPath

    
METHOD setEventListenerClassPath_1(l_eventListenerClassPath) CLASS UserEmailEventConfiguration
        Self:f_eventListenerClassPath := l_eventListenerClassPath
    RETURN NIL

    
METHOD log_0() CLASS UserEmailEventConfiguration
        RETURN ( ( ( ( e"\nUser Email Event Log Info:" + e"\nName: " ) + ::getName_0() ) + e"\nEventListenerClassPath: " ) + JR_Str( ::getEventListenerClassPath_0() ) )



