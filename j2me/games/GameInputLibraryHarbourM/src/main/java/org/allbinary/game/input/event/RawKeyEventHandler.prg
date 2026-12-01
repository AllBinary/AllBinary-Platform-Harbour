// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS RawKeyEventHandler INHERIT JObject
   VAR f_logUtil
   VAR f_eventListenerInterfaceList
   METHOD initFields_RawKeyEventHandler()
   METHOD jinit_RawKeyEventHandler_0()
   METHOD removeAllListeners_0()
   METHOD addListeners_1(l_vector)
   METHOD addListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD addListener_1(l_eventListenerInterface)
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_3(l_keyCode, l_deviceId, l_repeated)
   METHOD process_4(l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface)
   METHOD getEventListenerInterfaceListP_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS RawKeyEventHandler_jstatics
   VAR f_instance
   VAR f_TOTAL_LISTENERS INIT e"Total Listeners: "
   VAR f_LISTENER_LABEL INIT e" Listener: "
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RawKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RawKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RawKeyEventHandler_jstatics
    ::f_instance := RawKeyEventHandler():jinit_RawKeyEventHandler_0()
   RETURN Self

METHOD initFields_RawKeyEventHandler() CLASS RawKeyEventHandler
   RawKeyEventHandler_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS RawKeyEventHandler_jstatics
        RETURN RawKeyEventHandler_jcls():f_instance

    
METHOD jinit_RawKeyEventHandler_0() CLASS RawKeyEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_RawKeyEventHandler()
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD removeAllListeners_0() CLASS RawKeyEventHandler
        Self:f_eventListenerInterfaceList := BasicArrayListD():jinit_BasicArrayListD_0()
    RETURN NIL

    
METHOD addListeners_1(l_vector) CLASS RawKeyEventHandler
   LOCAL l_eventListenerInterface, l_size, l_index, jvforN68230
        l_eventListenerInterface := NIL
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68230 := .T.
        DO WHILE IIF( jvforN68230, ( jvforN68230 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_eventListenerInterface := l_vector:get_1( l_index )
            ::addListener_1( l_eventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD addListenerSingleThreaded_1(l_eventListenerInterface) CLASS RawKeyEventHandler
        IF ( ! Self:f_eventListenerInterfaceList:contains_1( l_eventListenerInterface ) )
            Self:f_eventListenerInterfaceList:add_1( l_eventListenerInterface )
        ENDIF
    RETURN NIL

    
METHOD addListener_1(l_eventListenerInterface) CLASS RawKeyEventHandler
        IF ( ! Self:f_eventListenerInterfaceList:contains_1( l_eventListenerInterface ) )
            Self:f_eventListenerInterfaceList:add_1( l_eventListenerInterface )
        ENDIF
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS RawKeyEventHandler
        Self:f_eventListenerInterfaceList:remove_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS RawKeyEventHandler
        Self:f_eventListenerInterfaceList:remove_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_3(l_keyCode, l_deviceId, l_repeated) CLASS RawKeyEventHandler
   LOCAL l_eventListenerInterface, l_index, jvcN68953, l_e, l_commonStrings
        l_eventListenerInterface := NIL
        l_index := 0
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                ::process_4( l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface )
            RECOVER USING jvcN68953
                IF ValType( jvcN68953 ) != "C"
                    jvcN68953 := JR_Caught( jvcN68953 )
                    IF JR_InstanceOf( jvcN68953, "Exception" )
                    l_e := jvcN68953
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68953 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
    RETURN NIL

    
METHOD process_4(l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface) CLASS RawKeyEventHandler
        l_eventListenerInterface:onEventRaw_3( l_keyCode, l_deviceId, l_repeated )
    RETURN NIL

    
METHOD getEventListenerInterfaceListP_0() CLASS RawKeyEventHandler
        RETURN Self:f_eventListenerInterfaceList

    
METHOD toString_0() CLASS RawKeyEventHandler
   LOCAL l_stringBuffer, l_eventListenerInterface, l_index, jvcN69873, l_e, l_commonStrings
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( RawKeyEventHandler_jcls():f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( Self:f_eventListenerInterfaceList:size_0() )
        l_eventListenerInterface := NIL
        l_index := 0
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                l_stringBuffer:append_1( RawKeyEventHandler_jcls():f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN69873
                IF ValType( jvcN69873 ) != "C"
                    jvcN69873 := JR_Caught( jvcN69873 )
                    IF JR_InstanceOf( jvcN69873, "Exception" )
                    l_e := jvcN69873
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN69873 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
        RETURN l_stringBuffer:toString_0()



