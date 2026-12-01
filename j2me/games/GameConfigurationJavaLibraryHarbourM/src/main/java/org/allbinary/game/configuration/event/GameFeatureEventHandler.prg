// Generated Code Do Not Modify
// package org.allbinary.game.configuration.event
#include "hbclass.ch"

CREATE CLASS GameFeatureEventHandler INHERIT BasicEventHandler
   METHOD initFields_GameFeatureEventHandler()
   METHOD jinit_GameFeatureEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS GameFeatureEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameFeatureEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureEventHandler_jstatics
    ::f_gameKeyEventHandler := GameFeatureEventHandler():jinit_GameFeatureEventHandler_0()
   RETURN Self

METHOD initFields_GameFeatureEventHandler() CLASS GameFeatureEventHandler
   GameFeatureEventHandler_jcls()
   RETURN Self

    
METHOD jinit_GameFeatureEventHandler_0() CLASS GameFeatureEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GameFeatureEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS GameFeatureEventHandler_jstatics
        RETURN GameFeatureEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS GameFeatureEventHandler
   LOCAL l_gameFeatureListenerInterface
        l_gameFeatureListenerInterface := (l_eventListenerInterface)
        l_gameFeatureListenerInterface:onGameFeatureChange_1( l_eventObject )
    RETURN NIL



