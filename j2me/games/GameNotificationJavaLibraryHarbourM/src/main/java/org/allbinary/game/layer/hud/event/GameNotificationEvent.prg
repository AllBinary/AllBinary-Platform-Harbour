// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.event
#include "hbclass.ch"

CREATE CLASS GameNotificationEvent INHERIT AllBinaryEventObject
   VAR f_string
   VAR f_seconds
   VAR f_basicColor
   VAR f_removeable
   METHOD initFields_GameNotificationEvent()
   METHOD jinit_GameNotificationEvent_5(l_anyType, l_string, l_seconds, l_basicColor, l_permanent)
   METHOD getString_0()
   METHOD getSeconds_0()
   METHOD getBasicColorP_0()
   METHOD getPermanent_0()
   METHOD setString_1(l_string)
   METHOD setBasicColorP_1(l_basicColor)
ENDCLASS

CREATE CLASS GameNotificationEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameNotificationEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotificationEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotificationEvent_jstatics
   RETURN Self

METHOD initFields_GameNotificationEvent() CLASS GameNotificationEvent
   GameNotificationEvent_jcls()
    ::f_string := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_BLACK
   RETURN Self

    
METHOD jinit_GameNotificationEvent_5(l_anyType, l_string, l_seconds, l_basicColor, l_permanent) CLASS GameNotificationEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_GameNotificationEvent()
        ::setString_1( l_string )
        Self:f_seconds := l_seconds
        ::setBasicColorP_1( l_basicColor )
        Self:f_removeable := l_permanent
   RETURN Self

    
METHOD getString_0() CLASS GameNotificationEvent
        RETURN Self:f_string

    
METHOD getSeconds_0() CLASS GameNotificationEvent
        RETURN Self:f_seconds

    
METHOD getBasicColorP_0() CLASS GameNotificationEvent
        RETURN Self:f_basicColor

    
METHOD getPermanent_0() CLASS GameNotificationEvent
        RETURN Self:f_removeable

    
METHOD setString_1(l_string) CLASS GameNotificationEvent
        Self:f_string := l_string
    RETURN NIL

    
METHOD setBasicColorP_1(l_basicColor) CLASS GameNotificationEvent
        Self:f_basicColor := l_basicColor
    RETURN NIL



