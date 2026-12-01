// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameInitializedEventHandler INHERIT BasicEventHandler
   MESSAGE initFields_GameInitializedEventHandler METHOD jm1()
   METHOD jinit_GameInitializedEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS GameInitializedEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInitializedEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInitializedEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInitializedEventHandler_jstatics
    ::f_gameKeyEventHandler := GameInitializedEventHandler():jinit_GameInitializedEventHandler_0()
   RETURN Self

METHOD jm1() CLASS GameInitializedEventHandler
   GameInitializedEventHandler_jcls()
   RETURN Self

    
METHOD jinit_GameInitializedEventHandler_0() CLASS GameInitializedEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GameInitializedEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInitializedEventHandler_jstatics
        RETURN GameInitializedEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS GameInitializedEventHandler
   LOCAL l_gameInitializedListenerInterface
        l_gameInitializedListenerInterface := (l_eventListenerInterface)
        l_gameInitializedListenerInterface:onGameInitialized_1( l_eventObject )
    RETURN NIL



