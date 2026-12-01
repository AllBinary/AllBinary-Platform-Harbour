// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS PressGameKeyEventHandler INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_PressGameKeyEventHandler()
   METHOD jinit_PressGameKeyEventHandler_0()
   METHOD addListener_1(l_playerGameInput)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS PressGameKeyEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PressGameKeyEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PressGameKeyEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PressGameKeyEventHandler_jstatics
    ::f_instance := PressGameKeyEventHandler():jinit_PressGameKeyEventHandler_0()
   RETURN Self

METHOD initFields_PressGameKeyEventHandler() CLASS PressGameKeyEventHandler
   PressGameKeyEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PressGameKeyEventHandler_jstatics
        RETURN PressGameKeyEventHandler_jcls():f_instance

    
METHOD jinit_PressGameKeyEventHandler_0() CLASS PressGameKeyEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_PressGameKeyEventHandler()
   RETURN Self

    
METHOD addListener_1(l_playerGameInput) CLASS PressGameKeyEventHandler
        IF ( ! Self:f_list:contains_1( l_playerGameInput ) )
            Self:f_list:add_1( l_playerGameInput )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS PressGameKeyEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS PressGameKeyEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS PressGameKeyEventHandler
   LOCAL l_index, l_playerGameInput, jvcN68962, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_playerGameInput := Self:f_list:f_objectArray[ l_index + 1 ]
                l_playerGameInput:onPressGameKeyEvent_1( l_eventObject )
            RECOVER USING jvcN68962
                IF ValType( jvcN68962 ) != "C"
                    jvcN68962 := JR_Caught( jvcN68962 )
                    IF JR_InstanceOf( jvcN68962, "Exception" )
                    l_e := jvcN68962
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68962 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS PressGameKeyEventHandler
   LOCAL l_pressGameKeyEventListenerInterface
        l_pressGameKeyEventListenerInterface := (l_eventListenerInterface)
        l_pressGameKeyEventListenerInterface:onPressGameKeyEvent_1( l_eventObject )
    RETURN NIL



