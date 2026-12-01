// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include "hbclass.ch"

CREATE CLASS GameNotificationHudCompositeInterface INHERIT JObject
   MESSAGE jinit_GameNotificationHudComposi_fd9127a7d3 METHOD jm1()
   METHOD getGameNotificationHud_0()
ENDCLASS

CREATE CLASS GameNotificationHudCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameNotificationHudCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotificationHudCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotificationHudCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GameNotificationHudCompositeInterface
   RETURN Self

    
METHOD getGameNotificationHud_0() CLASS GameNotificationHudCompositeInterface
   Break( JR_AbstractMethod( "getGameNotificationHud" ) )
   RETURN NIL



