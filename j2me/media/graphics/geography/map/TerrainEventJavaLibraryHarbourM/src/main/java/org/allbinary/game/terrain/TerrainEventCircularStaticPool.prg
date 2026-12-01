// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEventCircularStaticPool INHERIT JObject
   VAR f_EVENT_POOL
   MESSAGE initFields_TerrainEventCircularStaticPool METHOD jm1()
   MESSAGE jinit_TerrainEventCircularStaticPool_0 METHOD jm2()
   METHOD init_0()
   METHOD getNext_1(l_basicTerrainInfo)
ENDCLASS

CREATE CLASS TerrainEventCircularStaticPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TerrainEventCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEventCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEventCircularStaticPool_jstatics
    ::f_instance := TerrainEventCircularStaticPool():jinit_TerrainEventCircularStaticPool_0()
   RETURN Self

METHOD jm1() CLASS TerrainEventCircularStaticPool
   TerrainEventCircularStaticPool_jcls()
    ::f_EVENT_POOL := AllBinaryEventCircularPool():jinit_AllBinaryEventCircularPool_1( 20 )
   RETURN Self

METHOD jm2() CLASS TerrainEventCircularStaticPool
   ::JObject:jinit_JObject_0()
   ::initFields_TerrainEventCircularStaticPool()
   RETURN Self

    
METHOD getInstance_0() CLASS TerrainEventCircularStaticPool_jstatics
        RETURN TerrainEventCircularStaticPool_jcls():f_instance

    
METHOD init_0() CLASS TerrainEventCircularStaticPool
        Self:f_EVENT_POOL:initAllBinaryEventCircularPool_1( TerrainEventFactory():jinit_TerrainEventFactory_0() )
    RETURN NIL

    
METHOD getNext_1(l_basicTerrainInfo) CLASS TerrainEventCircularStaticPool
   LOCAL l_trackingEvent
        l_trackingEvent := Self:f_EVENT_POOL:getNextInstance_0()
        l_trackingEvent:setBasicTerrainInfoForCircularStaticPool_1( l_basicTerrainInfo )
        RETURN l_trackingEvent



