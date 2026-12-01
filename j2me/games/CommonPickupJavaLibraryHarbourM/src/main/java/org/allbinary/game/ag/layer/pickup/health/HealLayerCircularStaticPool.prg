// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.health
#include "hbclass.ch"

CREATE CLASS HealLayerCircularStaticPool INHERIT AllBinaryLayerCircularPool
   MESSAGE initFields_HealLayerCircularStaticPool METHOD jm1()
   METHOD jinit_HealLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total)
   METHOD visit_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS HealLayerCircularStaticPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealLayerCircularStaticPool_jstatics
   RETURN Self

METHOD jm1() CLASS HealLayerCircularStaticPool
   HealLayerCircularStaticPool_jcls()
   RETURN Self

    
METHOD jinit_HealLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total) CLASS HealLayerCircularStaticPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_HealLayerCircularStaticPool()
        ::AllBinaryLayerCircularPool:initAllBinaryLayerCircularPool_2( l_allbinaryLayerFactoryInterface, l_total )
   RETURN Self

    
METHOD visit_1(l_sourceLayerInterface) CLASS HealLayerCircularStaticPool
   LOCAL l_healLayer, l_healthInterfaceCompositeInterface, l_healthInterface
        l_healLayer := ::getNextInstance_0()
        l_healthInterfaceCompositeInterface := l_sourceLayerInterface
        l_healthInterface := l_healthInterfaceCompositeInterface:getHealthInterface_0()
        l_healLayer:visit_1( l_healthInterface )
    RETURN NIL



