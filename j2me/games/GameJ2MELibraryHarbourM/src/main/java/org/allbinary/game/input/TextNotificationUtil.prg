// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS TextNotificationUtil INHERIT JObject
   VAR f_TWO
   VAR f_FALSE
   VAR f_gameNotificationEventHandler
   METHOD initFields_TextNotificationUtil()
   METHOD jinit_TextNotificationUtil_0()
   METHOD fireError_1(l_message)
   METHOD fireNew_1(l_message)
   METHOD fireSuccess_1(l_message)
   METHOD fire_1(l_message)
ENDCLASS

CREATE CLASS TextNotificationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TextNotificationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextNotificationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextNotificationUtil_jstatics
    ::f_instance := TextNotificationUtil():jinit_TextNotificationUtil_0()
   RETURN Self

METHOD initFields_TextNotificationUtil() CLASS TextNotificationUtil
   TextNotificationUtil_jcls()
    ::f_TWO := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 )
    ::f_FALSE := BooleanFactory_jcls():getInstance_0():f_FALSE
    ::f_gameNotificationEventHandler := GameNotificationEventHandler_jcls():getInstance_0()
   RETURN Self

METHOD jinit_TextNotificationUtil_0() CLASS TextNotificationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TextNotificationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS TextNotificationUtil_jstatics
        RETURN TextNotificationUtil_jcls():f_instance

    
METHOD fireError_1(l_message) CLASS TextNotificationUtil
        PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( ErrorSound_jcls():getInstance_0() )
        ::fire_1( l_message )
    RETURN NIL

    
METHOD fireNew_1(l_message) CLASS TextNotificationUtil
        PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
        ::fire_1( l_message )
    RETURN NIL

    
METHOD fireSuccess_1(l_message) CLASS TextNotificationUtil
        PrimaryPlayerQueueFactory_jcls():getInstance_0():add_1( SelectSound_jcls():getInstance_0() )
        ::fire_1( l_message )
    RETURN NIL

    
METHOD fire_1(l_message) CLASS TextNotificationUtil
   LOCAL l_gameNotificationEvent
        l_gameNotificationEvent := GameNotificationEvent():jinit_GameNotificationEvent_5( Self, l_message, Self:f_TWO, BasicColorFactory_jcls():getInstance_0():f_RED, Self:f_FALSE )
        Self:f_gameNotificationEventHandler:fireEvent_1( l_gameNotificationEvent )
    RETURN NIL



