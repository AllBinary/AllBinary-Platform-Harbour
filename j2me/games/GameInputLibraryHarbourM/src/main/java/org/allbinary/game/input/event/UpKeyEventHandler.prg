// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpKeyEventHandler INHERIT UpKeyEventHandlerBase
   VAR f_playerInputIdFactory
   METHOD initFields_UpKeyEventHandler()
   METHOD getInstanceForDevice_1(l_deviceId)
   METHOD getInstanceForPlayer_1(l_playerInputId)
   METHOD jinit_UpKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS UpKeyEventHandler_jstatics
   VAR f_instance
   VAR f_instanceArray
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpKeyEventHandler_jstatics
    ::f_instance := UpKeyEventHandler():jinit_UpKeyEventHandler_0()
    ::f_instanceArray := { UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0(), UpKeyEventHandlerBase():jinit_UpKeyEventHandlerBase_0() }
   RETURN Self

METHOD initFields_UpKeyEventHandler() CLASS UpKeyEventHandler
   UpKeyEventHandler_jcls()
    ::f_playerInputIdFactory := LocalPlayerInputIdFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS UpKeyEventHandler_jstatics
        RETURN UpKeyEventHandler_jcls():f_instance

    
METHOD getInstanceForDevice_1(l_deviceId) CLASS UpKeyEventHandler
   LOCAL l_playerInputId
        l_playerInputId := Self:f_playerInputIdFactory:getPlayerForDevice_1( l_deviceId )
        RETURN UpKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD getInstanceForPlayer_1(l_playerInputId) CLASS UpKeyEventHandler
        RETURN UpKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD jinit_UpKeyEventHandler_0() CLASS UpKeyEventHandler
   ::UpKeyEventHandlerBase:jinit_UpKeyEventHandlerBase_0()
   ::initFields_UpKeyEventHandler()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS UpKeyEventHandler
   LOCAL l_index, jvforN67447
        ::UpKeyEventHandlerBase:removeAllListeners_0()
        l_index := JR_I32( Len( UpKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67447 := .T.
        DO WHILE IIF( jvforN67447, ( jvforN67447 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS UpKeyEventHandler
   LOCAL l_index, jvforN67649
        ::UpKeyEventHandlerBase:removeListenerSingleThreaded_1( l_eventListenerInterface )
        l_index := JR_I32( Len( UpKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67649 := .T.
        DO WHILE IIF( jvforN67649, ( jvforN67649 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListenerSingleThreaded_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS UpKeyEventHandler
   LOCAL l_index, jvforN67882
        ::UpKeyEventHandlerBase:removeListener_1( l_eventListenerInterface )
        l_index := JR_I32( Len( UpKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67882 := .T.
        DO WHILE IIF( jvforN67882, ( jvforN67882 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            UpKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL



