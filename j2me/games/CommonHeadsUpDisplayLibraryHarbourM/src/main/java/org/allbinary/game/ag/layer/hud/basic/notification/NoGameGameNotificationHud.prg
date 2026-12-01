// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.hud.basic.notification
#include "hbclass.ch"

CREATE CLASS NoGameGameNotificationHud INHERIT GameNotificationHud
   METHOD initFields_NoGameGameNotificationHud()
   METHOD jinit_NoGameGameNotificationHud_0()
ENDCLASS

CREATE CLASS NoGameGameNotificationHud_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoGameGameNotificationHud_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoGameGameNotificationHud_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoGameGameNotificationHud_jstatics
   RETURN Self

METHOD initFields_NoGameGameNotificationHud() CLASS NoGameGameNotificationHud
   NoGameGameNotificationHud_jcls()
   RETURN Self

    
METHOD jinit_NoGameGameNotificationHud_0() CLASS NoGameGameNotificationHud
        ::GameNotificationHud:jinit_GameNotificationHud_4( BasicHudFactory_jcls():getInstance_0():f_TOPCENTER, BasicHudFactory_jcls():getInstance_0():f_HORIZONTAL, 2, BasicColorFactory_jcls():getInstance_0():f_RED )
        ::initFields_NoGameGameNotificationHud()
        Self:f_updateMaxWidth := 40
        Self:f_updateMaxHeight := 14
   RETURN Self



