// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy.event
#include "hbclass.ch"

CREATE CLASS DestroyEventCircularStaticPool INHERIT JObject
   VAR f_EVENT_POOL
   MESSAGE initFields_DestroyEventCircularStaticPool METHOD jm1()
   MESSAGE jinit_DestroyEventCircularStaticPool_0 METHOD jm2()
   METHOD init_1(l_combatGameCanvas)
   METHOD getInstanceForLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS DestroyEventCircularStaticPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DestroyEventCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyEventCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyEventCircularStaticPool_jstatics
    ::f_instance := DestroyEventCircularStaticPool():jinit_DestroyEventCircularStaticPool_0()
   RETURN Self

METHOD jm1() CLASS DestroyEventCircularStaticPool
   DestroyEventCircularStaticPool_jcls()
    ::f_EVENT_POOL := AllBinaryEventCircularPool():jinit_AllBinaryEventCircularPool_1( 20 )
   RETURN Self

    
METHOD getInstance_0() CLASS DestroyEventCircularStaticPool_jstatics
        RETURN DestroyEventCircularStaticPool_jcls():f_instance

    
METHOD jm2() CLASS DestroyEventCircularStaticPool
   ::JObject:jinit_JObject_0()
   ::initFields_DestroyEventCircularStaticPool()
   RETURN Self

    
METHOD init_1(l_combatGameCanvas) CLASS DestroyEventCircularStaticPool
        Self:f_EVENT_POOL:initAllBinaryEventCircularPool_1( DestroyEventFactory():jinit_DestroyEventFactory_1( l_combatGameCanvas ) )
    RETURN NIL

    
METHOD getInstanceForLayer_1(l_layerInterface) CLASS DestroyEventCircularStaticPool
   LOCAL l_destroyedEvent
        l_destroyedEvent := Self:f_EVENT_POOL:getNextInstance_0()
        l_destroyedEvent:setLayerInterfaceForCircularStaticPool_1( l_layerInterface )
        RETURN l_destroyedEvent



