// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS GameKeyEventHandler INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_pressGameKeyEventHandler
   VAR f_upGameKeyEventHandler
   VAR f_downGameKeyEventHandler
   METHOD initFields_GameKeyEventHandler()
   METHOD jinit_GameKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD addListenerForPlayer_2(l_eventListenerInterface, l_playerInputId)
   METHOD addListener_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS GameKeyEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEventHandler_jstatics
    ::f_instance := GameKeyEventHandler():jinit_GameKeyEventHandler_0()
   RETURN Self

METHOD initFields_GameKeyEventHandler() CLASS GameKeyEventHandler
   GameKeyEventHandler_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_pressGameKeyEventHandler := PressGameKeyEventHandler_jcls():getInstance_0()
    ::f_upGameKeyEventHandler := UpGameKeyEventHandler_jcls():getInstance_0()
    ::f_downGameKeyEventHandler := DownGameKeyEventHandler_jcls():getInstance_0()
   RETURN Self

METHOD jinit_GameKeyEventHandler_0() CLASS GameKeyEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_GameKeyEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS GameKeyEventHandler_jstatics
        RETURN GameKeyEventHandler_jcls():f_instance

    
METHOD removeAllListeners_0() CLASS GameKeyEventHandler
        Self:f_pressGameKeyEventHandler:removeAllListeners_0()
        Self:f_upGameKeyEventHandler:removeAllListeners_0()
        Self:f_downGameKeyEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD addListenerForPlayer_2(l_eventListenerInterface, l_playerInputId) CLASS GameKeyEventHandler
        Self:f_logUtil:putF_3( l_eventListenerInterface:toString_0(), Self, Self:f_commonStrings:f_ADD_LISTENER )
        Self:f_pressGameKeyEventHandler:addListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_upGameKeyEventHandler:getInstanceForPlayer_1( l_playerInputId ):addListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_downGameKeyEventHandler:getInstanceForPlayer_1( l_playerInputId ):addListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD addListener_1(l_eventListenerInterface) CLASS GameKeyEventHandler
        Self:f_logUtil:putF_3( l_eventListenerInterface:toString_0(), Self, Self:f_commonStrings:f_ADD_LISTENER )
        Self:f_pressGameKeyEventHandler:addListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_upGameKeyEventHandler:addListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_downGameKeyEventHandler:addListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS GameKeyEventHandler
        Self:f_logUtil:putF_3( l_eventListenerInterface:toString_0(), Self, Self:f_commonStrings:f_REMOVE_LISTENER )
        Self:f_pressGameKeyEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_upGameKeyEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
        Self:f_downGameKeyEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL



