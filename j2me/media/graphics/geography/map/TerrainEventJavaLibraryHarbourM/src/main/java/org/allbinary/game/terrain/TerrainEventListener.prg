// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEventListener INHERIT JObject
   VAR f_list
   METHOD initFields_TerrainEventListener()
   METHOD jifaces()
   METHOD jinit_TerrainEventListener_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onTerrainEvent_1(l_terrainEvent)
   METHOD getList_0()
ENDCLASS

CREATE CLASS TerrainEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEventListener_jstatics
   RETURN Self

METHOD initFields_TerrainEventListener() CLASS TerrainEventListener
   TerrainEventListener_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS TerrainEventListener
   RETURN " TerrainEventListenerInterface " + ::JObject:jifaces()

METHOD jinit_TerrainEventListener_0() CLASS TerrainEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_TerrainEventListener()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS TerrainEventListener
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onTerrainEvent_1(l_terrainEvent) CLASS TerrainEventListener
        Self:f_list:clear_0()
        Self:f_list:add_1( l_terrainEvent )
    RETURN NIL

    
METHOD getList_0() CLASS TerrainEventListener
        RETURN Self:f_list



