// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS CompleteMotionGestureInputEventHandler INHERIT BasicEventHandler
   VAR f_list
   MESSAGE initFields_CompleteMotionGesture_82516c7b51 METHOD jm1()
   MESSAGE jinit_CompleteMotionGestureInput_459c14707b METHOD jm2()
   METHOD addListener_1(l_completeMotionGestureInputEventListener)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS CompleteMotionGestureInputEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CompleteMotionGestureInputEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompleteMotionGestureInputEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompleteMotionGestureInputEventHandler_jstatics
    ::f_SINGLETON := CompleteMotionGestureInputEventHandler():jinit_CompleteMotionGestureInput_459c14707b()
   RETURN Self

METHOD jm1() CLASS CompleteMotionGestureInputEventHandler
   CompleteMotionGestureInputEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS CompleteMotionGestureInputEventHandler_jstatics
        RETURN CompleteMotionGestureInputEventHandler_jcls():f_SINGLETON

    
METHOD jm2() CLASS CompleteMotionGestureInputEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_CompleteMotionGesture_82516c7b51()
   RETURN Self

    
METHOD addListener_1(l_completeMotionGestureInputEventListener) CLASS CompleteMotionGestureInputEventHandler
        IF ( ! Self:f_list:contains_1( l_completeMotionGestureInputEventListener ) )
            Self:f_list:add_1( l_completeMotionGestureInputEventListener )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS CompleteMotionGestureInputEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS CompleteMotionGestureInputEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS CompleteMotionGestureInputEventHandler
   LOCAL l_index, l_completeMotionGestureInputEventListener, jvcN67818, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_completeMotionGestureInputEventListener := Self:f_list:f_objectArray[ l_index + 1 ]
                l_completeMotionGestureInputEventListener:onCompleteMotionGestureInputEvent_1( l_eventObject )
            RECOVER USING jvcN67818
                IF ValType( jvcN67818 ) != "C"
                    jvcN67818 := JR_Caught( jvcN67818 )
                    IF JR_InstanceOf( jvcN67818, "Exception" )
                    l_e := jvcN67818
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN67818 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS CompleteMotionGestureInputEventHandler
   LOCAL l_completeMotionGestureInputEven_f2829dab93
        l_completeMotionGestureInputEven_f2829dab93 := l_eventListenerInterface
        l_completeMotionGestureInputEven_f2829dab93:onCompleteMotionGestureInputEvent_1( l_eventObject )
    RETURN NIL



