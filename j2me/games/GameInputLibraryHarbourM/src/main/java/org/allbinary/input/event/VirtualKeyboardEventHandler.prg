// Generated Code Do Not Modify
// package org.allbinary.input.event
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardEventHandler INHERIT BasicEventHandler
   VAR f_SHOW_EVENT
   VAR f_HIDE_EVENT
   MESSAGE initFields_VirtualKeyboardEventHandler METHOD jm1()
   METHOD jinit_VirtualKeyboardEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
   METHOD open_0()
   METHOD close_0()
ENDCLASS

CREATE CLASS VirtualKeyboardEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION VirtualKeyboardEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardEventHandler_jstatics
    ::f_gameKeyEventHandler := VirtualKeyboardEventHandler():jinit_VirtualKeyboardEventHandler_0()
   RETURN Self

METHOD jm1() CLASS VirtualKeyboardEventHandler
   VirtualKeyboardEventHandler_jcls()
    ::f_SHOW_EVENT := VirtualKeyboardEvent():jinit_VirtualKeyboardEvent_1( BooleanFactory_jcls():getInstance_0():f_TRUE )
    ::f_HIDE_EVENT := VirtualKeyboardEvent():jinit_VirtualKeyboardEvent_1( BooleanFactory_jcls():getInstance_0():f_FALSE )
   RETURN Self

    
METHOD jinit_VirtualKeyboardEventHandler_0() CLASS VirtualKeyboardEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_VirtualKeyboardEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS VirtualKeyboardEventHandler_jstatics
        RETURN VirtualKeyboardEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS VirtualKeyboardEventHandler
   LOCAL l_virtualKeyboardEventListenerInterface
        l_virtualKeyboardEventListenerInterface := l_eventListenerInterface
        l_virtualKeyboardEventListenerInterface:onVirtualKeyboardEvent_1( l_eventObject )
    RETURN NIL

    
METHOD open_0() CLASS VirtualKeyboardEventHandler
   LOCAL jvcN69203, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            JThread_jcls():sleep_1( 120 )
            ::fireEvent_1( Self:f_SHOW_EVENT )
        RECOVER USING jvcN69203
            IF ValType( jvcN69203 ) != "C"
                jvcN69203 := JR_Caught( jvcN69203 )
                IF JR_InstanceOf( jvcN69203, "Exception" )
                l_e := jvcN69203
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"open", l_e )
                ELSE
                    Break( jvcN69203 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD close_0() CLASS VirtualKeyboardEventHandler
   LOCAL jvcN69387, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            JThread_jcls():sleep_1( 120 )
            ::fireEvent_1( Self:f_HIDE_EVENT )
        RECOVER USING jvcN69387
            IF ValType( jvcN69387 ) != "C"
                jvcN69387 := JR_Caught( jvcN69387 )
                IF JR_InstanceOf( jvcN69387, "Exception" )
                l_e := jvcN69387
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CLOSE, l_e )
                ELSE
                    Break( jvcN69387 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



