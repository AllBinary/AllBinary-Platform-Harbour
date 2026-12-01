// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS GameMidletEventHandler INHERIT BasicEventHandler
   METHOD initFields_GameMidletEventHandler()
   METHOD jinit_GameMidletEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS GameMidletEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameMidletEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameMidletEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameMidletEventHandler_jstatics
    ::f_gameKeyEventHandler := GameMidletEventHandler():jinit_GameMidletEventHandler_0()
   RETURN Self

METHOD initFields_GameMidletEventHandler() CLASS GameMidletEventHandler
   GameMidletEventHandler_jcls()
   RETURN Self

    
METHOD jinit_GameMidletEventHandler_0() CLASS GameMidletEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GameMidletEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS GameMidletEventHandler_jstatics
        RETURN GameMidletEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS GameMidletEventHandler
   LOCAL l_gameMidletEventListener
        l_gameMidletEventListener := l_eventListenerInterface
        l_gameMidletEventListener:onGameEnd_1( l_eventObject )
    RETURN NIL



