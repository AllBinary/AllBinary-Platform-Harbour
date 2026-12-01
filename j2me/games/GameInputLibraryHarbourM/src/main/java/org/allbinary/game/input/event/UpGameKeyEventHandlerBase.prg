// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS UpGameKeyEventHandlerBase INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_UpGameKeyEventHandlerBase()
   METHOD jinit_UpGameKeyEventHandlerBase_0()
   METHOD addListener_1(l_playerGameInput)
   METHOD removeAllListeners_0()
   METHOD removeListenerSingleThreaded_1(l_eventListenerInterface)
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
   METHOD toString_0()
ENDCLASS

CREATE CLASS UpGameKeyEventHandlerBase_jstatics
   VAR f_TOTAL_LISTENERS INIT e" Total PlayerGameInput Listeners: "
   VAR f_LISTENER_LABEL INIT e" PlayerGameInput Listener: "
   METHOD jclinit()
ENDCLASS

FUNCTION UpGameKeyEventHandlerBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpGameKeyEventHandlerBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpGameKeyEventHandlerBase_jstatics
   RETURN Self

METHOD initFields_UpGameKeyEventHandlerBase() CLASS UpGameKeyEventHandlerBase
   UpGameKeyEventHandlerBase_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_UpGameKeyEventHandlerBase_0() CLASS UpGameKeyEventHandlerBase
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_UpGameKeyEventHandlerBase()
   RETURN Self

    
METHOD addListener_1(l_playerGameInput) CLASS UpGameKeyEventHandlerBase
        IF ( ! Self:f_list:contains_1( l_playerGameInput ) )
            Self:f_list:add_1( l_playerGameInput )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS UpGameKeyEventHandlerBase
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListenerSingleThreaded_1(l_eventListenerInterface) CLASS UpGameKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListenerSingleThreaded_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS UpGameKeyEventHandlerBase
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS UpGameKeyEventHandlerBase
   LOCAL l_index, l_playerGameInput, jvcN68281, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onUpGameKeyEvent_1( l_eventObject )
            RECOVER USING jvcN68281
                IF ValType( jvcN68281 ) != "C"
                    jvcN68281 := JR_Caught( jvcN68281 )
                    IF JR_InstanceOf( jvcN68281, "Exception" )
                    l_e := jvcN68281
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68281 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS UpGameKeyEventHandlerBase
   LOCAL l_upGameKeyEventListenerInterface
        l_upGameKeyEventListenerInterface := l_eventListenerInterface
        l_upGameKeyEventListenerInterface:onUpGameKeyEvent_1( l_eventObject )
    RETURN NIL

    
METHOD toString_0() CLASS UpGameKeyEventHandlerBase
   LOCAL l_stringBuffer, l_size, l_index, jvforN69166, l_eventListenerInterface, jvcN69174, l_e
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_list:size_0()
        l_stringBuffer:append_1( ::BasicEventHandler:toString_0() )
        l_stringBuffer:append_1( UpGameKeyEventHandlerBase_jcls():f_TOTAL_LISTENERS )
        l_stringBuffer:appendint_1( l_size )
        l_index := 0
        jvforN69166 := .T.
        DO WHILE IIF( jvforN69166, ( jvforN69166 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := Self:f_list:get_1( l_index )
                l_stringBuffer:append_1( UpGameKeyEventHandlerBase_jcls():f_LISTENER_LABEL )
                l_stringBuffer:append_1( l_eventListenerInterface:toString_0() )
            RECOVER USING jvcN69174
                IF ValType( jvcN69174 ) != "C"
                    jvcN69174 := JR_Caught( jvcN69174 )
                    IF JR_InstanceOf( jvcN69174, "Exception" )
                    l_e := jvcN69174
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_TOSTRING, l_e )
                    ELSE
                        Break( jvcN69174 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        RETURN l_stringBuffer:toString_0()



