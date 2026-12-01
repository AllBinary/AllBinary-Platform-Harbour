// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownGameKeyEventHandler INHERIT DownGameKeyEventHandlerBase
   VAR f_playerInputIdFactory
   METHOD initFields_DownGameKeyEventHandler()
   METHOD getInstanceForDevice_1(l_deviceId)
   METHOD getInstanceForPlayer_1(l_playerInputId)
   METHOD jinit_DownGameKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS DownGameKeyEventHandler_jstatics
   VAR f_instance
   VAR f_instanceArray
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownGameKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownGameKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownGameKeyEventHandler_jstatics
    ::f_instance := DownGameKeyEventHandler():jinit_DownGameKeyEventHandler_0()
    ::f_instanceArray := { DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0(), DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0(), DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0(), DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0(), DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0(), DownGameKeyEventHandlerBase():jinit_DownGameKeyEventHandlerBase_0() }
   RETURN Self

METHOD initFields_DownGameKeyEventHandler() CLASS DownGameKeyEventHandler
   DownGameKeyEventHandler_jcls()
    ::f_playerInputIdFactory := LocalPlayerInputIdFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DownGameKeyEventHandler_jstatics
        RETURN DownGameKeyEventHandler_jcls():f_instance

    
METHOD getInstanceForDevice_1(l_deviceId) CLASS DownGameKeyEventHandler
   LOCAL l_playerInputId
        l_playerInputId := Self:f_playerInputIdFactory:getPlayerForDevice_1( l_deviceId )
        RETURN DownGameKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD getInstanceForPlayer_1(l_playerInputId) CLASS DownGameKeyEventHandler
        RETURN DownGameKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD jinit_DownGameKeyEventHandler_0() CLASS DownGameKeyEventHandler
   ::DownGameKeyEventHandlerBase:jinit_DownGameKeyEventHandlerBase_0()
   ::initFields_DownGameKeyEventHandler()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS DownGameKeyEventHandler
   LOCAL l_index, jvforN67447
        ::DownGameKeyEventHandlerBase:removeAllListeners_0()
        l_index := JR_I32( Len( DownGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67447 := .T.
        DO WHILE IIF( jvforN67447, ( jvforN67447 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS DownGameKeyEventHandler
   LOCAL l_index, jvforN67649
        ::DownGameKeyEventHandlerBase:removeListenerSingleThreaded_1( l_eventListenerInterface )
        l_index := JR_I32( Len( DownGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67649 := .T.
        DO WHILE IIF( jvforN67649, ( jvforN67649 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListenerSingleThreaded_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS DownGameKeyEventHandler
   LOCAL l_index, jvforN67882
        ::DownGameKeyEventHandlerBase:removeListener_1( l_eventListenerInterface )
        l_index := JR_I32( Len( DownGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67882 := .T.
        DO WHILE IIF( jvforN67882, ( jvforN67882 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL



