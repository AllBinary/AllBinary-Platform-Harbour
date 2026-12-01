// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownKeyEventHandlerBase INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_DownKeyEventHandlerBase()
   METHOD jinit_DownKeyEventHandlerBase_0()
   METHOD addListener_1(l_playerGameInput)
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEventI_1(l_eventObject)
   METHOD fireEventForGameKeyEvent_1(l_eventObject)
   METHOD processI_2(l_eventObject, l_eventListenerInterface)
   METHOD processEvent_2(l_eventObject, l_eventListenerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS DownKeyEventHandlerBase_jstatics
   VAR f_TOTAL_LISTENERS INIT e" Total PlayerGameInput Listeners: "
   VAR f_LISTENER_LABEL INIT e" PlayerGameInput Listener: "
   METHOD jclinit()
ENDCLASS

FUNCTION DownKeyEventHandlerBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownKeyEventHandlerBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownKeyEventHandlerBase_jstatics
   RETURN Self

METHOD initFields_DownKeyEventHandlerBase() CLASS DownKeyEventHandlerBase
   DownKeyEventHandlerBase_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_DownKeyEventHandlerBase_0() CLASS DownKeyEventHandlerBase
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_DownKeyEventHandlerBase()
   RETURN Self

    
METHOD addListener_1(l_playerGameInput) CLASS DownKeyEventHandlerBase
        IF ( ! Self:f_list:contains_1( l_playerGameInput ) )
            Self:f_list:add_1( l_playerGameInput )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS DownKeyEventHandlerBase
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS DownKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS DownKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEventI_1(l_eventObject) CLASS DownKeyEventHandlerBase
   LOCAL l_index, l_playerGameInput, jvcN68411, l_e, l_eventListenerInterface, jvcN68770
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onDownKey_1( l_eventObject )
            RECOVER USING jvcN68411
                IF ValType( jvcN68411 ) != "C"
                    jvcN68411 := JR_Caught( jvcN68411 )
                    IF JR_InstanceOf( jvcN68411, "Exception" )
                    l_e := jvcN68411
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68411 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        l_index := 0
        l_eventListenerInterface := NIL
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                ::processI_2( l_eventObject, l_eventListenerInterface )
            RECOVER USING jvcN68770
                IF ValType( jvcN68770 ) != "C"
                    jvcN68770 := JR_Caught( jvcN68770 )
                    IF JR_InstanceOf( jvcN68770, "Exception" )
                    l_e := jvcN68770
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68770 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
    RETURN NIL

    
METHOD fireEventForGameKeyEvent_1(l_eventObject) CLASS DownKeyEventHandlerBase
   LOCAL l_size, l_index, l_playerGameInput, jvcN69162, l_e, l_eventListenerInterface, jvcN69506
        l_size := Self:f_list:size_0()
        l_index := l_size
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onDownKeyEvent_1( l_eventObject )
            RECOVER USING jvcN69162
                IF ValType( jvcN69162 ) != "C"
                    jvcN69162 := JR_Caught( jvcN69162 )
                    IF JR_InstanceOf( jvcN69162, "Exception" )
                    l_e := jvcN69162
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69162 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        l_index := 0
        l_eventListenerInterface := NIL
        DO WHILE ( l_index < Self:f_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_eventListenerInterfaceList:get_1( l_index )
                ::processEvent_2( l_eventObject, l_eventListenerInterface )
            RECOVER USING jvcN69506
                IF ValType( jvcN69506 ) != "C"
                    jvcN69506 := JR_Caught( jvcN69506 )
                    IF JR_InstanceOf( jvcN69506, "Exception" )
                    l_e := jvcN69506
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69506 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
    RETURN NIL

    
METHOD processI_2(l_eventObject, l_eventListenerInterface) CLASS DownKeyEventHandlerBase
   LOCAL l_downKeyEventListenerInterface
        l_downKeyEventListenerInterface := l_eventListenerInterface
        l_downKeyEventListenerInterface:onDownKey_1( l_eventObject )
    RETURN NIL

    
METHOD processEvent_2(l_eventObject, l_eventListenerInterface) CLASS DownKeyEventHandlerBase
   LOCAL l_downKeyEventListenerInterface
        l_downKeyEventListenerInterface := l_eventListenerInterface
        l_downKeyEventListenerInterface:onDownKeyEvent_1( l_eventObject )
    RETURN NIL

    
METHOD toString_0() CLASS DownKeyEventHandlerBase
   LOCAL l_stringBuffer, l_eventListenerInterface, l_index, jvforN70455, jvcN70463, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicEventHandler:toString_0() )
        l_stringBuffer:append_1( DownKeyEventHandlerBase_jcls():f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        l_eventListenerInterface := NIL
        l_index := 0
        jvforN70455 := .T.
        DO WHILE IIF( jvforN70455, ( jvforN70455 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_list:size_0() ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_list:get_1( l_index )
                l_stringBuffer:append_1( DownKeyEventHandlerBase_jcls():f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN70463
                IF ValType( jvcN70463 ) != "C"
                    jvcN70463 := JR_Caught( jvcN70463 )
                    IF JR_InstanceOf( jvcN70463, "Exception" )
                    l_e := jvcN70463
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN70463 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        RETURN l_stringBuffer:toString_0()



