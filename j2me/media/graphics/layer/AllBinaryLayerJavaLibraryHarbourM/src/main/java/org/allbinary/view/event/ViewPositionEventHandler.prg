// Generated Code Do Not Modify
// package org.allbinary.view.event
#include "hbclass.ch"

CREATE CLASS ViewPositionEventHandler INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_ViewPositionEventHandler()
   METHOD jinit_ViewPositionEventHandler_0()
   METHOD addListener_1(l_layerInterface)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS ViewPositionEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ViewPositionEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionEventHandler_jstatics
    ::f_SINGLETON := ViewPositionEventHandler():jinit_ViewPositionEventHandler_0()
   RETURN Self

METHOD initFields_ViewPositionEventHandler() CLASS ViewPositionEventHandler
   ViewPositionEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ViewPositionEventHandler_jstatics
        RETURN ViewPositionEventHandler_jcls():f_SINGLETON

    
METHOD jinit_ViewPositionEventHandler_0() CLASS ViewPositionEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ViewPositionEventHandler()
   RETURN Self

    
METHOD addListener_1(l_layerInterface) CLASS ViewPositionEventHandler
        IF ( ! Self:f_list:contains_1( l_layerInterface ) )
            Self:f_list:add_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS ViewPositionEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS ViewPositionEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS ViewPositionEventHandler
   LOCAL l_index, l_layerInterface, jvcN69703, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_layerInterface := Self:f_list:f_objectArray[ l_index + 1 ]
                l_layerInterface:onChangeEvent_1( l_eventObject )
            RECOVER USING jvcN69703
                IF ValType( jvcN69703 ) != "C"
                    jvcN69703 := JR_Caught( jvcN69703 )
                    IF JR_InstanceOf( jvcN69703, "Exception" )
                    l_e := jvcN69703
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69703 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS ViewPositionEventHandler
   LOCAL l_viewPositionEventListenerInterface
        l_viewPositionEventListenerInterface := (l_eventListenerInterface)
        l_viewPositionEventListenerInterface:onChangeEvent_1( l_eventObject )
    RETURN NIL



