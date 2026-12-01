// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS GameEventHandlerUtil INHERIT JObject
   METHOD initFields_GameEventHandlerUtil()
   METHOD jinit_GameEventHandlerUtil_0()
ENDCLASS

CREATE CLASS GameEventHandlerUtil_jstatics
   METHOD jclinit()
   METHOD removeAllListeners_0()
ENDCLASS

FUNCTION GameEventHandlerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameEventHandlerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameEventHandlerUtil_jstatics
   RETURN Self

METHOD initFields_GameEventHandlerUtil() CLASS GameEventHandlerUtil
   GameEventHandlerUtil_jcls()
   RETURN Self

METHOD jinit_GameEventHandlerUtil_0() CLASS GameEventHandlerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameEventHandlerUtil()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS GameEventHandlerUtil_jstatics
        BasicMotionGesturesHandler_jcls():getInstance_0():removeAllListeners_0()
        GameKeyEventHandler_jcls():getInstance_0():removeAllListeners_0()
        GameInputMotionEventProcessorFactory_jcls():getInstance_0():addListener_0()
    RETURN NIL



