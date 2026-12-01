// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include "hbclass.ch"

CREATE CLASS MineLayerCircularStaticPool INHERIT JObject
   MESSAGE initFields_MineLayerCircularStaticPool METHOD jm1()
   METHOD jinit_MineLayerCircularStaticPool_0()
ENDCLASS

CREATE CLASS MineLayerCircularStaticPool_jstatics
   VAR f_WEAPON_LAYER_CIRCULAR_STATIC_POOL
   METHOD jclinit()
   METHOD init_1(l_viewPositionFactoryInterface)
   METHOD getInstance_0()
ENDCLASS

FUNCTION MineLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineLayerCircularStaticPool_jstatics
    ::f_WEAPON_LAYER_CIRCULAR_STATIC_POOL := WeaponLayerCircularPool():jinit_WeaponLayerCircularPool_0()
   RETURN Self

METHOD jm1() CLASS MineLayerCircularStaticPool
   MineLayerCircularStaticPool_jcls()
   RETURN Self

METHOD jinit_MineLayerCircularStaticPool_0() CLASS MineLayerCircularStaticPool
   ::JObject:jinit_JObject_0()
   ::initFields_MineLayerCircularStaticPool()
   RETURN Self

    
METHOD init_1(l_viewPositionFactoryInterface) CLASS MineLayerCircularStaticPool_jstatics
        MineCountedPickedUpLayerInterfaceFactory_jcls():init_0()
        MineLayerCircularStaticPool_jcls():f_WEAPON_LAYER_CIRCULAR_STATIC_POOL:initAllBinaryLayerCircularPool_2( MineLayerFactory():jinit_MineLayerFactory_1( l_viewPositionFactoryInterface ), 20 )
    RETURN NIL

    
METHOD getInstance_0() CLASS MineLayerCircularStaticPool_jstatics
        RETURN MineLayerCircularStaticPool_jcls():f_WEAPON_LAYER_CIRCULAR_STATIC_POOL



