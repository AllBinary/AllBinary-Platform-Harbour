// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.event
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionEventHandler INHERIT BasicEventHandler
   VAR f_list
   MESSAGE initFields_GeographicMapCellPosi_b7ee257e0f METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionE_a71b622d27 METHOD jm2()
   METHOD addListener_1(l_miniMapLayer)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD fireRemoveEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS GeographicMapCellPositionEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GeographicMapCellPositionEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionEventHandler_jstatics
    ::f_instance := GeographicMapCellPositionEventHandler():jinit_GeographicMapCellPositionE_a71b622d27()
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionEventHandler
   GeographicMapCellPositionEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GeographicMapCellPositionEventHandler_jstatics
        RETURN GeographicMapCellPositionEventHandler_jcls():f_instance

    
METHOD jm2() CLASS GeographicMapCellPositionEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_GeographicMapCellPosi_b7ee257e0f()
   RETURN Self

    
METHOD addListener_1(l_miniMapLayer) CLASS GeographicMapCellPositionEventHandler
        IF ( ! Self:f_list:contains_1( l_miniMapLayer ) )
            Self:f_list:add_1( l_miniMapLayer )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS GeographicMapCellPositionEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS GeographicMapCellPositionEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS GeographicMapCellPositionEventHandler
   LOCAL l_index, l_miniMapLayer, jvcN70529, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_miniMapLayer := Self:f_list:get_1( l_index )
                l_miniMapLayer:onGeographicMapCellPositionEvent_1( l_eventObject )
            RECOVER USING jvcN70529
                IF ValType( jvcN70529 ) != "C"
                    jvcN70529 := JR_Caught( jvcN70529 )
                    IF JR_InstanceOf( jvcN70529, "Exception" )
                    l_e := jvcN70529
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN70529 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD fireRemoveEvent_1(l_eventObject) CLASS GeographicMapCellPositionEventHandler
   LOCAL l_list, l_index, l_miniMapLayer, jvcN70969, l_e, l_eventListenerInterface, l_geographicMapCellPositionEvent_b00a39ed23, l_size, jvforN71369, jvcN71377
        l_list := Self:f_eventListenerInterfaceList
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_miniMapLayer := Self:f_list:get_1( l_index )
                l_miniMapLayer:onRemoveGeographicMapCellPositionEvent_1( l_eventObject )
            RECOVER USING jvcN70969
                IF ValType( jvcN70969 ) != "C"
                    jvcN70969 := JR_Caught( jvcN70969 )
                    IF JR_InstanceOf( jvcN70969, "Exception" )
                    l_e := jvcN70969
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN70969 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        l_eventListenerInterface := NIL
        l_geographicMapCellPositionEvent_b00a39ed23 := NIL
        l_size := l_list:size_0()
        l_index := 0
        jvforN71369 := .T.
        DO WHILE IIF( jvforN71369, ( jvforN71369 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_eventListenerInterface := l_list:get_1( l_index )
                l_geographicMapCellPositionEvent_b00a39ed23 := (l_eventListenerInterface)
                l_geographicMapCellPositionEvent_b00a39ed23:onRemoveGeographicMapCellPositionEvent_1( l_eventObject )
            RECOVER USING jvcN71377
                IF ValType( jvcN71377 ) != "C"
                    jvcN71377 := JR_Caught( jvcN71377 )
                    IF JR_InstanceOf( jvcN71377, "Exception" )
                    l_e := jvcN71377
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN71377 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS GeographicMapCellPositionEventHandler
   LOCAL l_geographicMapCellPositionEvent_b00a39ed23
        l_geographicMapCellPositionEvent_b00a39ed23 := (l_eventListenerInterface)
        l_geographicMapCellPositionEvent_b00a39ed23:onGeographicMapCellPositionEvent_1( l_eventObject )
    RETURN NIL



