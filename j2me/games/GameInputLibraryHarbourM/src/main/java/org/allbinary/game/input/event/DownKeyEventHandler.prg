// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownKeyEventHandler INHERIT DownKeyEventHandlerBase
   VAR f_playerInputIdFactory
   METHOD initFields_DownKeyEventHandler()
   METHOD getInstanceForDevice_1(l_deviceId)
   METHOD getInstanceForPlayer_1(l_playerInputId)
   METHOD jinit_DownKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
ENDCLASS

CREATE CLASS DownKeyEventHandler_jstatics
   VAR f_instance
   VAR f_instanceArray
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DownKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownKeyEventHandler_jstatics
    ::f_instance := DownKeyEventHandler():jinit_DownKeyEventHandler_0()
    ::f_instanceArray := { DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0(), DownKeyEventHandlerBase():jinit_DownKeyEventHandlerBase_0() }
   RETURN Self

METHOD initFields_DownKeyEventHandler() CLASS DownKeyEventHandler
   DownKeyEventHandler_jcls()
    ::f_playerInputIdFactory := LocalPlayerInputIdFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DownKeyEventHandler_jstatics
        RETURN DownKeyEventHandler_jcls():f_instance

    
METHOD getInstanceForDevice_1(l_deviceId) CLASS DownKeyEventHandler
   LOCAL l_playerInputId
        l_playerInputId := Self:f_playerInputIdFactory:getPlayerForDevice_1( l_deviceId )
        RETURN DownKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD getInstanceForPlayer_1(l_playerInputId) CLASS DownKeyEventHandler
        RETURN DownKeyEventHandler_jcls():f_instanceArray[ l_playerInputId + 1 ]

    
METHOD jinit_DownKeyEventHandler_0() CLASS DownKeyEventHandler
   ::DownKeyEventHandlerBase:jinit_DownKeyEventHandlerBase_0()
   ::initFields_DownKeyEventHandler()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS DownKeyEventHandler
   LOCAL l_index, jvforN67459
        ::DownKeyEventHandlerBase:removeAllListeners_0()
        l_index := JR_I32( Len( DownKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67459 := .T.
        DO WHILE IIF( jvforN67459, ( jvforN67459 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS DownKeyEventHandler
   LOCAL l_index, jvforN67661
        ::DownKeyEventHandlerBase:removeListenerSingleThreaded_1( l_eventListenerInterface )
        l_index := JR_I32( Len( DownKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67661 := .T.
        DO WHILE IIF( jvforN67661, ( jvforN67661 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListenerSingleThreaded_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS DownKeyEventHandler
   LOCAL l_index, jvforN67894
        ::DownKeyEventHandlerBase:removeListener_1( l_eventListenerInterface )
        l_index := JR_I32( Len( DownKeyEventHandler_jcls():f_instanceArray ) - 1 )
        jvforN67894 := .T.
        DO WHILE IIF( jvforN67894, ( jvforN67894 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            DownKeyEventHandler_jcls():f_instanceArray[ l_index + 1 ]:removeListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL



