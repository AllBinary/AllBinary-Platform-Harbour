// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS TerrainPatrolAI INHERIT PacePatrolAI
   VAR f_terrainEventListener
   VAR f_DOWN
   VAR f_CLIFF
   METHOD initFields_TerrainPatrolAI()
   METHOD jinit_TerrainPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD update_0()
   METHOD changeDirectionIfCliffReached_0()
ENDCLASS

CREATE CLASS TerrainPatrolAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainPatrolAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainPatrolAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainPatrolAI_jstatics
   RETURN Self

METHOD initFields_TerrainPatrolAI() CLASS TerrainPatrolAI
   TerrainPatrolAI_jcls()
    ::f_terrainEventListener := TerrainEventListener():jinit_TerrainEventListener_0()
    ::f_DOWN := AngleFactory_jcls():getInstance_0():f_DOWN
    ::f_CLIFF := BasicTerrainInfo():jinit_BasicTerrainInfo_1( Self:f_DOWN )
   RETURN Self

    
METHOD jinit_TerrainPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS TerrainPatrolAI
        ::PacePatrolAI:jinit_PacePatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ::initFields_TerrainPatrolAI()
        TerrainEventHandler_jcls():getInstance_1( l_ownerLayerInterface ):addListener_1( Self:f_terrainEventListener )
        Self:f_terrainEventListener:onTerrainEvent_1( TerrainEventCircularStaticPool_jcls():getInstance_0():getNext_1( Self:f_CLIFF ) )
   RETURN Self

    
METHOD update_0() CLASS TerrainPatrolAI
        ::PacePatrolAI:update_0()
        ::changeDirectionIfCliffReached_0()
    RETURN NIL

    
METHOD changeDirectionIfCliffReached_0() CLASS TerrainPatrolAI
   LOCAL l_list, l_size, l_index, jvforN71599, l_terrainEvent, l_basicTerrainInfo, l_angle
        l_list := Self:f_terrainEventListener:getList_0()
        l_size := l_list:size_0()
        l_index := 0
        jvforN71599 := .T.
        DO WHILE IIF( jvforN71599, ( jvforN71599 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_terrainEvent := l_list:removeAt_1( l_index )
            l_basicTerrainInfo := l_terrainEvent:getBasicTerrainInfo_0()
            l_angle := l_basicTerrainInfo:getAngle_0()
            IF ( JR_Eq( l_angle, Self:f_DOWN ) )
                ::nextDirection_0()
                IF ( ! Self:f_isFollowLimitedByTerrain )
                    Self:f_logUtil:putF_3( e"Following Limited", Self, e"onTerrainEvent" )
                    Self:f_isFollowLimitedByTerrain := .T.
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL



