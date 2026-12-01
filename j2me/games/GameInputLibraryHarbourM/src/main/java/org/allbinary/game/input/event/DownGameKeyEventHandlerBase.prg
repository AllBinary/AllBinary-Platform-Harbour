// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS DownGameKeyEventHandlerBase INHERIT BasicEventHandler
   VAR f_list
   MESSAGE initFields_DownGameKeyEventHandlerBase METHOD jm1()
   METHOD jinit_DownGameKeyEventHandlerBase_0()
   METHOD addListener_1(l_playerGameInput)
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS DownGameKeyEventHandlerBase_jstatics
   VAR f_TOTAL_LISTENERS INIT e" Total PlayerGameInput Listeners: "
   VAR f_LISTENER_LABEL INIT e" PlayerGameInput Listener: "
   METHOD jclinit()
ENDCLASS

FUNCTION DownGameKeyEventHandlerBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownGameKeyEventHandlerBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownGameKeyEventHandlerBase_jstatics
   RETURN Self

METHOD jm1() CLASS DownGameKeyEventHandlerBase
   DownGameKeyEventHandlerBase_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_DownGameKeyEventHandlerBase_0() CLASS DownGameKeyEventHandlerBase
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_DownGameKeyEventHandlerBase()
   RETURN Self

    
METHOD addListener_1(l_playerGameInput) CLASS DownGameKeyEventHandlerBase
        IF ( ! Self:f_list:contains_1( l_playerGameInput ) )
            Self:f_list:add_1( l_playerGameInput )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS DownGameKeyEventHandlerBase
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS DownGameKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS DownGameKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS DownGameKeyEventHandlerBase
   LOCAL l_index, l_playerGameInput, jvcN68271, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onDownGameKeyEvent_1( l_eventObject )
            RECOVER USING jvcN68271
                IF ValType( jvcN68271 ) != "C"
                    jvcN68271 := JR_Caught( jvcN68271 )
                    IF JR_InstanceOf( jvcN68271, "Exception" )
                    l_e := jvcN68271
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68271 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS DownGameKeyEventHandlerBase
   LOCAL l_downGameKeyEventListenerInterface
        l_downGameKeyEventListenerInterface := l_eventListenerInterface
        l_downGameKeyEventListenerInterface:onDownGameKeyEvent_1( l_eventObject )
    RETURN NIL

    
METHOD toString_0() CLASS DownGameKeyEventHandlerBase
   LOCAL l_stringBuffer, l_eventListenerInterface, l_size, l_index, jvcN69212, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicEventHandler:toString_0() )
        l_stringBuffer:append_1( DownGameKeyEventHandlerBase_jcls():f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        l_eventListenerInterface := NIL
        l_size := Self:f_list:size_0()
        l_index := 0
        DO WHILE ( l_index < l_size )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_list:get_1( l_index )
                l_stringBuffer:append_1( DownGameKeyEventHandlerBase_jcls():f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN69212
                IF ValType( jvcN69212 ) != "C"
                    jvcN69212 := JR_Caught( jvcN69212 )
                    IF JR_InstanceOf( jvcN69212, "Exception" )
                    l_e := jvcN69212
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN69212 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_index++
        ENDDO
        RETURN l_stringBuffer:toString_0()



