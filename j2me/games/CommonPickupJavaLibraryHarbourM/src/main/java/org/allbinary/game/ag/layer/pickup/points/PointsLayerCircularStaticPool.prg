// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.points
#include "hbclass.ch"

CREATE CLASS PointsLayerCircularStaticPool INHERIT AllBinaryLayerCircularPool
   MESSAGE initFields_PointsLayerCircularStaticPool METHOD jm1()
   MESSAGE jinit_PointsLayerCircularStaticPool_2 METHOD jm2(l_allbinaryLayerFactoryInterface, l_total)
   METHOD visit_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS PointsLayerCircularStaticPool_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PointsLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PointsLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PointsLayerCircularStaticPool_jstatics
   RETURN Self

METHOD jm1() CLASS PointsLayerCircularStaticPool
   PointsLayerCircularStaticPool_jcls()
   RETURN Self

    
METHOD jm2(l_allbinaryLayerFactoryInterface, l_total) CLASS PointsLayerCircularStaticPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_PointsLayerCircularStaticPool()
        ::AllBinaryLayerCircularPool:initAllBinaryLayerCircularPool_2( l_allbinaryLayerFactoryInterface, l_total )
   RETURN Self

    
METHOD visit_1(l_sourceLayerInterface) CLASS PointsLayerCircularStaticPool
   LOCAL l_pointsLayer, l_scoreableInterface
        l_pointsLayer := ::getNextInstance_0()
        l_scoreableInterface := l_sourceLayerInterface
        l_pointsLayer:visit_1( l_scoreableInterface )
    RETURN NIL



