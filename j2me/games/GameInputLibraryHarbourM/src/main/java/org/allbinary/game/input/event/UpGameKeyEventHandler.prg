// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpGameKeyEventHandler INHERIT UpGameKeyEventHandlerBase
   VAR f_playerInputIdFactory
   METHOD initFields_UpGameKeyEventHandler()
   METHOD getInstanceForDevice_1(l_deviceId)
   METHOD getInstanceForPlayer_1(l_playerInputId)
   METHOD jinit_UpGameKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS UpGameKeyEventHandler_jstatics
   VAR f_instance
   VAR f_instanceArray
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpGameKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpGameKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpGameKeyEventHandler_jstatics
    ::f_instance := UpGameKeyEventHandler():jinit_UpGameKeyEventHandler_0()
    ::f_instanceArray := { UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0(), UpGameKeyEventHandlerBase():jinit_UpGameKeyEventHandlerBase_0() }
   RETURN Self

METHOD initFields_UpGameKeyEventHandler() CLASS UpGameKeyEventHandler
   UpGameKeyEventHandler_jcls()
    ::f_playerInputIdFactory := LocalPlayerInputIdFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS UpGameKeyEventHandler_jstatics
        RETURN UpGameKeyEventHandler_jcls():f_instance

    
METHOD getInstanceForDevice_1(l_deviceId) CLASS UpGameKeyEventHandler
   LOCAL l_playerInputId
        l_playerInputId := Self:f_playerInputIdFactory:getPlayerForDevice_1( l_deviceId )
        RETURN UpGameKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD getInstanceForPlayer_1(l_playerInputId) CLASS UpGameKeyEventHandler
        RETURN UpGameKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD jinit_UpGameKeyEventHandler_0() CLASS UpGameKeyEventHandler
   ::UpGameKeyEventHandlerBase:jinit_UpGameKeyEventHandlerBase_0()
   ::initFields_UpGameKeyEventHandler()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS UpGameKeyEventHandler
   LOCAL l_index, jvforN67447
        ::UpGameKeyEventHandlerBase:removeAllListeners_0()
        l_index := JR_I32( Len( UpGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67447 := .T.
        DO WHILE IIF( jvforN67447, ( jvforN67447 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS UpGameKeyEventHandler
   LOCAL l_index, jvforN67649
        ::UpGameKeyEventHandlerBase:removeListenerSingleThreaded_1( l_eventListenerInterface )
        l_index := JR_I32( Len( UpGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67649 := .T.
        DO WHILE IIF( jvforN67649, ( jvforN67649 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListenerSingleThreaded_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS UpGameKeyEventHandler
   LOCAL l_index, jvforN67882
        ::UpGameKeyEventHandlerBase:removeListener_1( l_eventListenerInterface )
        l_index := JR_I32( Len( UpGameKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67882 := .T.
        DO WHILE IIF( jvforN67882, ( jvforN67882 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpGameKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL



