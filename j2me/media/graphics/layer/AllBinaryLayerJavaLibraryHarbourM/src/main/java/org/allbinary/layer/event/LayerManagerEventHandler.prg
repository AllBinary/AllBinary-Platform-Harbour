// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS LayerManagerEventHandler INHERIT BasicEventHandler
   VAR f_list
   VAR f_CREATE
   VAR f_DELETE
   METHOD initFields_LayerManagerEventHandler()
   METHOD jinit_LayerManagerEventHandler_0()
   METHOD addListener_1(l_layerManagerEventListener)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD fireDeleteEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS LayerManagerEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerManagerEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerEventHandler_jstatics
    ::f_instance := LayerManagerEventHandler():jinit_LayerManagerEventHandler_0()
   RETURN Self

METHOD initFields_LayerManagerEventHandler() CLASS LayerManagerEventHandler
   LayerManagerEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_CREATE := e"Create"
    ::f_DELETE := e"Delete"
   RETURN Self

    
METHOD getInstance_0() CLASS LayerManagerEventHandler_jstatics
        RETURN LayerManagerEventHandler_jcls():f_instance

    
METHOD jinit_LayerManagerEventHandler_0() CLASS LayerManagerEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_LayerManagerEventHandler()
   RETURN Self

    
METHOD addListener_1(l_layerManagerEventListener) CLASS LayerManagerEventHandler
        IF ( ! Self:f_list:contains_1( l_layerManagerEventListener ) )
            Self:f_list:add_1( l_layerManagerEventListener )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS LayerManagerEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS LayerManagerEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS LayerManagerEventHandler
   LOCAL l_index, l_layerManagerEventListener, jvcN68395, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_layerManagerEventListener := Self:f_list:f_objectArray[ l_index + 1 ]
                l_layerManagerEventListener:onCreateLayerManagerEvent_1( l_eventObject )
            RECOVER USING jvcN68395
                IF ValType( jvcN68395 ) != "C"
                    jvcN68395 := JR_Caught( jvcN68395 )
                    IF JR_InstanceOf( jvcN68395, "Exception" )
                    l_e := jvcN68395
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68395 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD fireDeleteEvent_1(l_eventObject) CLASS LayerManagerEventHandler
   LOCAL l_index, l_layerManagerEventListener, jvcN68888, l_e, l_eventListenerInterfaceList, l_eventListenerInterface, l_layerManagerEventListenerInterface, l_listenerIndex, jvcN69330
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_layerManagerEventListener := Self:f_list:f_objectArray[ l_index + 1 ]
                l_layerManagerEventListener:onDeleteLayerManagerEvent_1( l_eventObject )
            RECOVER USING jvcN68888
                IF ValType( jvcN68888 ) != "C"
                    jvcN68888 := JR_Caught( jvcN68888 )
                    IF JR_InstanceOf( jvcN68888, "Exception" )
                    l_e := jvcN68888
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN68888 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        l_eventListenerInterfaceList := Self:f_eventListenerInterfaceList
        l_eventListenerInterface := NIL
        l_layerManagerEventListenerInterface := NIL
        l_listenerIndex := 0
        DO WHILE ( l_listenerIndex < l_eventListenerInterfaceList:size_0() )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := l_eventListenerInterfaceList:f_objectArray[ l_listenerIndex + 1 ]
                l_layerManagerEventListenerInterface := (l_eventListenerInterface)
                l_layerManagerEventListenerInterface:onDeleteLayerManagerEvent_1( l_eventObject )
            RECOVER USING jvcN69330
                IF ValType( jvcN69330 ) != "C"
                    jvcN69330 := JR_Caught( jvcN69330 )
                    IF JR_InstanceOf( jvcN69330, "Exception" )
                    l_e := jvcN69330
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69330 )
                    ENDIF
                ENDIF
            END SEQUENCE
            l_listenerIndex++
        ENDDO
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS LayerManagerEventHandler
   LOCAL l_layerManagerEventListenerInterface
        l_layerManagerEventListenerInterface := (l_eventListenerInterface)
        l_layerManagerEventListenerInterface:onCreateLayerManagerEvent_1( l_eventObject )
    RETURN NIL



