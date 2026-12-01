// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS TrackingEventCircularStaticPool INHERIT JObject
   VAR f_EVENT_POOL
   MESSAGE initFields_TrackingEventCircularStaticPool METHOD jm1()
   MESSAGE jinit_TrackingEventCircularStaticPool_0 METHOD jm2()
   METHOD init_0()
   METHOD getNextInstance_1(l_layerInterface)
ENDCLASS

CREATE CLASS TrackingEventCircularStaticPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrackingEventCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackingEventCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackingEventCircularStaticPool_jstatics
    ::f_instance := TrackingEventCircularStaticPool():jinit_TrackingEventCircularStaticPool_0()
   RETURN Self

METHOD jm1() CLASS TrackingEventCircularStaticPool
   TrackingEventCircularStaticPool_jcls()
    ::f_EVENT_POOL := AllBinaryEventCircularPool():jinit_AllBinaryEventCircularPool_1( 20 )
   RETURN Self

METHOD jm2() CLASS TrackingEventCircularStaticPool
   ::JObject:jinit_JObject_0()
   ::initFields_TrackingEventCircularStaticPool()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackingEventCircularStaticPool_jstatics
        RETURN TrackingEventCircularStaticPool_jcls():f_instance

    
METHOD init_0() CLASS TrackingEventCircularStaticPool
        Self:f_EVENT_POOL:initAllBinaryEventCircularPool_1( TrackingEventFactory():jinit_TrackingEventFactory_0() )
    RETURN NIL

    
METHOD getNextInstance_1(l_layerInterface) CLASS TrackingEventCircularStaticPool
   LOCAL l_trackingEvent
        l_trackingEvent := Self:f_EVENT_POOL:getNextInstance_0()
        l_trackingEvent:setLayerInterfaceForCircularStaticPool_1( l_layerInterface )
        RETURN l_trackingEvent



