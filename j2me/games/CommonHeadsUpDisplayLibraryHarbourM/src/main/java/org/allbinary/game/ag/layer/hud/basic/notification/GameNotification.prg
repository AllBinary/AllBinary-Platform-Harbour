// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include "hbclass.ch"

CREATE CLASS GameNotification INHERIT JObject
   VAR f_stringList
   VAR f_timeList
   VAR f_colorList
   METHOD initFields_GameNotification()
   METHOD jinit_GameNotification_0()
   METHOD add_3(l_string, l_seconds, l_basicColor)
   METHOD clear_0()
   METHOD getSize_0()
ENDCLASS

CREATE CLASS GameNotification_jstatics
   VAR f_NULL_GAME_NOTIFICATION_EVENT
   METHOD jclinit()
ENDCLASS

FUNCTION GameNotification_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotification_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotification_jstatics
    ::f_NULL_GAME_NOTIFICATION_EVENT := GameNotificationEvent():jinit_GameNotificationEvent_5( NullUtil_jcls():getInstance_0():f_NULL_OBJECT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, 0, BasicColorFactory_jcls():getInstance_0():f_RED, BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

METHOD initFields_GameNotification() CLASS GameNotification
   GameNotification_jcls()
    ::f_stringList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_timeList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_colorList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jinit_GameNotification_0() CLASS GameNotification
   ::JObject:jinit_JObject_0()
   ::initFields_GameNotification()
   RETURN Self

    
METHOD add_3(l_string, l_seconds, l_basicColor) CLASS GameNotification
        IF ( ! Self:f_stringList:contains_1( l_string ) )
            Self:f_stringList:add_1( l_string )
            Self:f_timeList:add_1( l_seconds )
            Self:f_colorList:add_1( l_basicColor )
        ENDIF
    RETURN NIL

    
METHOD clear_0() CLASS GameNotification
        Self:f_stringList:clear_0()
        Self:f_timeList:clear_0()
        Self:f_colorList:clear_0()
    RETURN NIL

    
METHOD getSize_0() CLASS GameNotification
        RETURN Self:f_stringList:size_0()



