// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include "hbclass.ch"

CREATE CLASS GameNotificationHud INHERIT BasicHud
   VAR f_METHOD_NAME
   VAR f_lastGameNotificationEvent
   METHOD initFields_GameNotificationHud()
   METHOD jifaces()
   METHOD jinit_GameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor)
   METHOD onEvent_1(l_eventObject)
   METHOD onGameNotificationEvent_1(l_gameNotificationEvent)
   METHOD add_4(l_string, l_seconds, l_basicColor, l_permanent)
   METHOD processTick_0()
   METHOD paint_1(l_graphics)
   METHOD clear_0()
ENDCLASS

CREATE CLASS GameNotificationHud_jstatics
   VAR f_NULL_GAME_NOTIFICATION
   METHOD jclinit()
ENDCLASS

FUNCTION GameNotificationHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotificationHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotificationHud_jstatics
    ::f_NULL_GAME_NOTIFICATION := GameNotificationHud():jinit_GameNotificationHud_4( BasicHudFactory_jcls():getInstance_0():f_TOPCENTER, BasicHudFactory_jcls():getInstance_0():f_HORIZONTAL, 0, BasicColorFactory_jcls():getInstance_0():f_RED )
   RETURN Self

METHOD initFields_GameNotificationHud() CLASS GameNotificationHud
   GameNotificationHud_jcls()
    ::f_METHOD_NAME := e"onGameNotificationEvent"
    ::f_lastGameNotificationEvent := GameNotification_jcls():f_NULL_GAME_NOTIFICATION_EVENT
   RETURN Self

METHOD jifaces() CLASS GameNotificationHud
   RETURN " GameNotificationListenerInterface " + ::BasicHud:jifaces()

    
METHOD jinit_GameNotificationHud_4(l_location, l_direction, l_bufferZone, l_basicColor) CLASS GameNotificationHud
        ::BasicHud:jinit_BasicHud_4( l_location, l_direction, l_bufferZone, l_basicColor )
        ::initFields_GameNotificationHud()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS GameNotificationHud
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onGameNotificationEvent_1(l_gameNotificationEvent) CLASS GameNotificationHud
        IF ( ! JR_Eq( Self:f_lastGameNotificationEvent, l_gameNotificationEvent ) )
            Self:f_lastGameNotificationEvent := l_gameNotificationEvent
            Self:f_logUtil:putF_3( l_gameNotificationEvent:getString_0(), Self, Self:f_METHOD_NAME )
        ENDIF
        ::add_4( l_gameNotificationEvent:getString_0(), l_gameNotificationEvent:getSeconds_0(), l_gameNotificationEvent:getBasicColorP_0(), l_gameNotificationEvent:getPermanent_0() )
    RETURN NIL

    
METHOD add_4(l_string, l_seconds, l_basicColor, l_permanent) CLASS GameNotificationHud
    RETURN NIL

    
METHOD processTick_0() CLASS GameNotificationHud
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GameNotificationHud
    RETURN NIL

    
METHOD clear_0() CLASS GameNotificationHud
    RETURN NIL



