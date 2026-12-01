// Generated Code Do Not Modify
// package org.allbinary.game.layer.hud.event
#include "hbclass.ch"

CREATE CLASS GameNotificationEventHandler INHERIT BasicEventHandler
   VAR f_enabled INIT .F.
   MESSAGE initFields_GameNotificationEventHandler METHOD jm1()
   MESSAGE jinit_GameNotificationEventHandler_0 METHOD jm2()
   METHOD removeAllListeners_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS GameNotificationEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameNotificationEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameNotificationEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameNotificationEventHandler_jstatics
    ::f_instance := GameNotificationEventHandler():jinit_GameNotificationEventHandler_0()
   RETURN Self

METHOD jm1() CLASS GameNotificationEventHandler
   GameNotificationEventHandler_jcls()
    ::f_enabled := .T.
   RETURN Self

    
METHOD jm2() CLASS GameNotificationEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GameNotificationEventHandler()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS GameNotificationEventHandler
   LOCAL l_eventListenerInterface, l_list
        l_eventListenerInterface := NullEventListener_jcls():f_NULL_EVENT_LISTENER
        l_list := Self:f_eventListenerInterfaceList
        IF ( l_list:size_0() > 0 )
            l_eventListenerInterface := l_list:f_objectArray[ 1 ]
        ENDIF
        ::BasicEventHandler:removeAllListeners_0()
        IF ( ! JR_Eq( l_eventListenerInterface, NullEventListener_jcls():f_NULL_EVENT_LISTENER ) )
            ::addListenerInterface_1( l_eventListenerInterface )
        ENDIF
    RETURN NIL

    
METHOD getInstance_0() CLASS GameNotificationEventHandler_jstatics
        RETURN GameNotificationEventHandler_jcls():f_instance

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS GameNotificationEventHandler
   LOCAL l_gameNotificationListenerInterface
        IF ( ! Self:f_enabled )
            RETURN NIL
        ENDIF
        l_gameNotificationListenerInterface := l_eventListenerInterface
        l_gameNotificationListenerInterface:onGameNotificationEvent_1( l_eventObject )
    RETURN NIL



