// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS GameInputProcessor INHERIT JObject
   METHOD initFields_GameInputProcessor()
   METHOD jinit_GameInputProcessor_0()
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
   METHOD processReleasedEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_analogValue)
   METHOD process_2(l_allbinaryLayerManager, l_keyAsInteger)
   METHOD processReleased_2(l_allbinaryLayerManager, l_keyAsInteger)
ENDCLASS

CREATE CLASS GameInputProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameInputProcessor_jstatics
    ::f_instance := GameInputProcessor():jinit_GameInputProcessor_0()
   RETURN Self

METHOD initFields_GameInputProcessor() CLASS GameInputProcessor
   GameInputProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS GameInputProcessor_jstatics
        RETURN GameInputProcessor_jcls():f_instance

    
METHOD jinit_GameInputProcessor_0() CLASS GameInputProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS GameInputProcessor
    RETURN NIL

    
METHOD processReleasedEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS GameInputProcessor
    RETURN NIL

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_analogValue) CLASS GameInputProcessor
    RETURN NIL

    
METHOD process_2(l_allbinaryLayerManager, l_keyAsInteger) CLASS GameInputProcessor
    RETURN NIL

    
METHOD processReleased_2(l_allbinaryLayerManager, l_keyAsInteger) CLASS GameInputProcessor
    RETURN NIL



