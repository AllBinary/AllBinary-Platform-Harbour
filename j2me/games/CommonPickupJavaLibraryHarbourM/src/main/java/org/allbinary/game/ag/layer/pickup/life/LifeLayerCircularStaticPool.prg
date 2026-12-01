// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.life
#include "hbclass.ch"

CREATE CLASS LifeLayerCircularStaticPool INHERIT AllBinaryLayerCircularPool
   MESSAGE initFields_LifeLayerCircularStaticPool METHOD jm1()
   METHOD jinit_LifeLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total)
   METHOD visit_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS LifeLayerCircularStaticPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeLayerCircularStaticPool_jstatics
   RETURN Self

METHOD jm1() CLASS LifeLayerCircularStaticPool
   LifeLayerCircularStaticPool_jcls()
   RETURN Self

    
METHOD jinit_LifeLayerCircularStaticPool_2(l_allbinaryLayerFactoryInterface, l_total) CLASS LifeLayerCircularStaticPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_LifeLayerCircularStaticPool()
        ::AllBinaryLayerCircularPool:initAllBinaryLayerCircularPool_2( l_allbinaryLayerFactoryInterface, l_total )
   RETURN Self

    
METHOD visit_1(l_sourceLayerInterface) CLASS LifeLayerCircularStaticPool
   LOCAL l_lifeLayer, l_lifeInterfaceCompositeInterface, l_lifeInterface
        l_lifeLayer := ::getNextInstance_0()
        l_lifeInterfaceCompositeInterface := l_sourceLayerInterface
        l_lifeInterface := l_lifeInterfaceCompositeInterface:getLifeInterface_0()
        l_lifeLayer:visit_1( l_lifeInterface )
    RETURN NIL



