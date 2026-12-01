// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include "hbclass.ch"

CREATE CLASS UserEmailEventsConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_emailEventHashMap
   MESSAGE initFields_UserEmailEventsConfiguration METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_UserEmailEventsConfiguration_0 METHOD jm2()
   MESSAGE jinit_UserEmailEventsConfiguration_1 METHOD jm3(l_hashMap)
   METHOD init_0()
   METHOD getEventConfigurationHashMap_0()
   METHOD addUserEmailEventConfiguration_1(l_userEmailEventConfigurationInterface)
   METHOD getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
ENDCLASS

CREATE CLASS UserEmailEventsConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventsConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventsConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventsConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS UserEmailEventsConfiguration
   UserEmailEventsConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UserEmailEventsConfiguration
   RETURN " UserEmailEventsConfigurationInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS UserEmailEventsConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfiguration()
        ::init_0()
   RETURN Self

    
METHOD jm3(l_hashMap) CLASS UserEmailEventsConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventsConfiguration()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS UserEmailEventsConfiguration
        Self:f_emailEventHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e" Constructor" )
        ENDIF
    RETURN NIL

    
METHOD getEventConfigurationHashMap_0() CLASS UserEmailEventsConfiguration
        RETURN Self:f_emailEventHashMap

    
METHOD addUserEmailEventConfiguration_1(l_userEmailEventConfigurationInterface) CLASS UserEmailEventsConfiguration
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( ( e"Adding: " + l_userEmailEventConfigurationInterface:log_0() ), Self, e"addUserEmailEventConfiguration" )
        ENDIF
        Self:f_emailEventHashMap:put_2( l_userEmailEventConfigurationInterface:getName_0(), l_userEmailEventConfigurationInterface )
    RETURN NIL

    
METHOD getEventListener_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) CLASS UserEmailEventsConfiguration
   LOCAL l_userEmailEventConfigurationInterface
        l_userEmailEventConfigurationInterface := Self:f_emailEventHashMap:get_1( l_userEmailEventNameData:toString_0() )
        RETURN UserEmailEventListenerFactory_jcls():getInstance_3( l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface )



