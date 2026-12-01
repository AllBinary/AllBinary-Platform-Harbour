// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEventHandler INHERIT BasicEventHandler
   VAR f_list
   METHOD initFields_TerrainEventHandler()
   METHOD jinit_TerrainEventHandler_0()
   METHOD addListener_1(l_terrainEventListener)
   METHOD removeAllListeners_0()
   METHOD removeListener_1(l_eventListenerInterface)
   METHOD fireEvent_1(l_eventObject)
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS TerrainEventHandler_jstatics
   VAR f_hashtable
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_1(l_anyType)
ENDCLASS

FUNCTION TerrainEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEventHandler_jstatics
    ::f_hashtable := StdUtil_jcls():getInstance_0():f_NULL_TABLE
   RETURN Self

METHOD initFields_TerrainEventHandler() CLASS TerrainEventHandler
   TerrainEventHandler_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD init_0() CLASS TerrainEventHandler_jstatics
        TerrainEventHandler_jcls():f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
    RETURN NIL

    
METHOD getInstance_1(l_anyType) CLASS TerrainEventHandler_jstatics
   LOCAL l_eventHandlerCanBeNull
        l_eventHandlerCanBeNull := TerrainEventHandler_jcls():f_hashtable:get_1( l_anyType )
        IF ( l_eventHandlerCanBeNull == NIL )
            l_eventHandlerCanBeNull := TerrainEventHandler():jinit_TerrainEventHandler_0()
            TerrainEventHandler_jcls():f_hashtable:put_2( l_anyType, l_eventHandlerCanBeNull )
        ENDIF
        RETURN l_eventHandlerCanBeNull

    
METHOD jinit_TerrainEventHandler_0() CLASS TerrainEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_TerrainEventHandler()
   RETURN Self

    
METHOD addListener_1(l_terrainEventListener) CLASS TerrainEventHandler
        IF ( ! Self:f_list:contains_1( l_terrainEventListener ) )
            Self:f_list:add_1( l_terrainEventListener )
        ENDIF
    RETURN NIL

    
METHOD removeAllListeners_0() CLASS TerrainEventHandler
        Self:f_list:clear_0()
        ::BasicEventHandler:removeAllListeners_0()
    RETURN NIL

    
METHOD removeListener_1(l_eventListenerInterface) CLASS TerrainEventHandler
        Self:f_list:remove_1( l_eventListenerInterface )
        ::BasicEventHandler:removeListener_1( l_eventListenerInterface )
    RETURN NIL

    
METHOD fireEvent_1(l_eventObject) CLASS TerrainEventHandler
   LOCAL l_index, l_terrainEventListener, jvcN69438, l_e
        l_index := Self:f_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_terrainEventListener := Self:f_list:get_1( l_index )
                l_terrainEventListener:onTerrainEvent_1( l_eventObject )
            RECOVER USING jvcN69438
                IF ValType( jvcN69438 ) != "C"
                    jvcN69438 := JR_Caught( jvcN69438 )
                    IF JR_InstanceOf( jvcN69438, "Exception" )
                    l_e := jvcN69438
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, EventStrings_jcls():getInstance_0():f_FIRE_EVENT, l_e )
                    ELSE
                        Break( jvcN69438 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDDO
        ::BasicEventHandler:fireEvent_1( l_eventObject )
    RETURN NIL

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS TerrainEventHandler
   LOCAL l_terrainEventListenerInterface
        l_terrainEventListenerInterface := l_eventListenerInterface
        l_terrainEventListenerInterface:onTerrainEvent_1( l_eventObject )
    RETURN NIL



