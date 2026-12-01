// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.handler
#include "hbclass.ch"

CREATE CLASS EmailEventHandlerUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_EmailEventHandlerUtil()
   METHOD jinit_EmailEventHandlerUtil_0()
   METHOD getEventHandler_3(l_abeClientInformation, l_userEmailEventNameData, l_userVector)
ENDCLASS

CREATE CLASS EmailEventHandlerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   MESSAGE getUserEmailEventListenerVector_3 METHOD jm1(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
ENDCLASS

FUNCTION EmailEventHandlerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailEventHandlerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailEventHandlerUtil_jstatics
    ::f_instance := EmailEventHandlerUtil():jinit_EmailEventHandlerUtil_0()
   RETURN Self

METHOD initFields_EmailEventHandlerUtil() CLASS EmailEventHandlerUtil
   EmailEventHandlerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS EmailEventHandlerUtil_jstatics
        RETURN EmailEventHandlerUtil_jcls():f_instance

    
METHOD jinit_EmailEventHandlerUtil_0() CLASS EmailEventHandlerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_EmailEventHandlerUtil()
   RETURN Self

    
METHOD getEventHandler_3(l_abeClientInformation, l_userEmailEventNameData, l_userVector) CLASS EmailEventHandlerUtil
   LOCAL l_stringBuffer, l_userEmailEventHandler, l_size, l_index, jvforN71250, l_userInterface, l_vector
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Returning UserEmailEventHandler for " )
            l_stringBuffer:appendint_1( l_userVector:size_0() )
            l_stringBuffer:append_1( e" users." )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"getEventHandler" )
        ENDIF
        l_userEmailEventHandler := UserEmailEventHandler():jinit_UserEmailEventHandler_0()
        l_userEmailEventHandler:addListener_1( LogUserEmailEventListenerModule():jinit_LogUserEmailEventListenerModule_0() )
        l_size := l_userVector:size_0()
        l_index := 0
        jvforN71250 := .T.
        DO WHILE IIF( jvforN71250, ( jvforN71250 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userInterface := l_userVector:get_1( l_index )
            l_vector := EmailEventHandlerUtil_jcls():getUserEmailEventListenerVector_3( l_abeClientInformation, l_userEmailEventNameData, l_userInterface )
            l_userEmailEventHandler:addListener_1( l_vector )
        ENDDO
        RETURN l_userEmailEventHandler

    
METHOD jm1(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) CLASS EmailEventHandlerUtil_jstatics
   LOCAL l_userConfigurationInterface, l_userEmailConfigurationInterface, l_userEmailEventsConfigurationInterface, l_userEmailEventListenerInterface, l_vector
        l_userConfigurationInterface := l_userInterface:getUserConfigurationInterface_0()
        l_userEmailConfigurationInterface := l_userConfigurationInterface:getUserEmailConfigurationInterface_0()
        l_userEmailEventsConfigurationInterface := l_userEmailConfigurationInterface:getUserEmailEventsConfigurationInterface_0()
        l_userEmailEventListenerInterface := l_userEmailEventsConfigurationInterface:getEventListener_3( l_abeClientInformation, l_userEmailEventNameData, l_userInterface )
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( l_userEmailEventListenerInterface )
        RETURN l_vector



