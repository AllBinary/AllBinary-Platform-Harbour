// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpKeyEventHandlerBase INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_UpKeyEventHandlerBase()
   METHOD jinit_UpKeyEventHandlerBase_0()
   METHOD addListener_1(l_playerGameInput)
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEventForInteger_1(l_eventObject)
   METHOD processForInteger_2(l_eventObject, l_eventListenerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS UpKeyEventHandlerBase_jstatics
   VAR f_TOTAL_LISTENERS INIT e" Total PlayerGameInput Listeners: "
   VAR f_LISTENER_LABEL INIT e" PlayerGameInput Listener: "
   METHOD jclinit()
ENDCLASS

FUNCTION UpKeyEventHandlerBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpKeyEventHandlerBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpKeyEventHandlerBase_jstatics
   RETURN Self

METHOD initFields_UpKeyEventHandlerBase() CLASS UpKeyEventHandlerBase
   UpKeyEventHandlerBase_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_UpKeyEventHandlerBase_0() CLASS UpKeyEventHandlerBase
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_UpKeyEventHandlerBase()
   RETURN Self

    
METHOD addListener_1(l_playerGameInput) CLASS UpKeyEventHandlerBase
        IF ( ! Self:f_list:contains_1( l_playerGameInput ) )
            Self:f_list:add_1( l_playerGameInput )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS UpKeyEventHandlerBase
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS UpKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS UpKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEventForInteger_1(l_eventObject) CLASS UpKeyEventHandlerBase
   LOCAL l_index, l_playerGameInput, jvcN68235, l_e, l_eventListenerInterface, jvcN68590
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onUpKeyEvent_1( l_eventObject )
            RECOVER USING jvcN68235
                IF ValType( jvcN68235 ) != "C"
                    jvcN68235 := JR_Caught( jvcN68235 )
                    IF JR_InstanceOf( jvcN68235, "Exception" )
                    l_e := jvcN68235
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68235 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        l_index := 0
        l_eventListenerInterface := NIL
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                ::processForInteger_2( l_eventObject, l_eventListenerInterface )
            RECOVER USING jvcN68590
                IF ValType( jvcN68590 ) != "C"
                    jvcN68590 := JR_Caught( jvcN68590 )
                    IF JR_InstanceOf( jvcN68590, "Exception" )
                    l_e := jvcN68590
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68590 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
    RETURN NIL

    
METHOD processForInteger_2(l_eventObject, l_eventListenerInterface) CLASS UpKeyEventHandlerBase
   LOCAL l_upKeyEventListenerInterface
        l_upKeyEventListenerInterface := l_eventListenerInterface
        l_upKeyEventListenerInterface:onUpKeyEvent_1( l_eventObject )
    RETURN NIL

    
METHOD toString_0() CLASS UpKeyEventHandlerBase
   LOCAL l_stringBuffer, l_index, jvforN69339, l_eventListenerInterface, jvcN69347, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicEventHandler:toString_0() )
        l_stringBuffer:append_1( UpKeyEventHandlerBase_jcls():f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        l_index := 0
        jvforN69339 := .T.
        DO WHILE IIF( jvforN69339, ( jvforN69339 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_list:size_0() ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_list:get_1( l_index )
                l_stringBuffer:append_1( UpKeyEventHandlerBase_jcls():f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN69347
                IF ValType( jvcN69347 ) != "C"
                    jvcN69347 := JR_Caught( jvcN69347 )
                    IF JR_InstanceOf( jvcN69347, "Exception" )
                    l_e := jvcN69347
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN69347 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        RETURN l_stringBuffer:toString_0()



