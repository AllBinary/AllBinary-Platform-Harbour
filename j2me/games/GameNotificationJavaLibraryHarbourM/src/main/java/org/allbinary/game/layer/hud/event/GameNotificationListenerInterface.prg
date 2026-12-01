// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.event
#include "hbclass.ch"

CREATE CLASS GameNotificationListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_GameNotificationListenerInterface_0 METHOD jm1()
   METHOD onGameNotificationEvent_1(l_gameNotificationEvent)
ENDCLASS

CREATE CLASS GameNotificationListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameNotificationListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotificationListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotificationListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameNotificationListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS GameNotificationListenerInterface
   RETURN Self

    
METHOD onGameNotificationEvent_1(l_gameNotificationEvent) CLASS GameNotificationListenerInterface
   Break( JR_AbstractMethod( "onGameNotificationEvent" ) )
   RETURN NIL



