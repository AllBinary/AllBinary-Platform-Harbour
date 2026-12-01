// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupLayerCircularStaticPool INHERIT AllBinaryLayerCircularPool
   MESSAGE initFields_PickupLayerCircularStaticPool METHOD jm1()
   MESSAGE jinit_PickupLayerCircularStaticPool_0 METHOD jm2()
   METHOD getInstanceXYZ_4(l_pickedUpLayerInterfaceFactoryInterface, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS PickupLayerCircularStaticPool_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PickupLayerCircularStaticPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupLayerCircularStaticPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupLayerCircularStaticPool_jstatics
    ::f_SINGLETON := PickupLayerCircularStaticPool():jinit_PickupLayerCircularStaticPool_0()
   RETURN Self

METHOD jm1() CLASS PickupLayerCircularStaticPool
   PickupLayerCircularStaticPool_jcls()
   RETURN Self

    
METHOD jm2() CLASS PickupLayerCircularStaticPool
   ::AllBinaryLayerCircularPool:jinit_AllBinaryLayerCircularPool_0()
   ::initFields_PickupLayerCircularStaticPool()
   RETURN Self

    
METHOD getInstance_0() CLASS PickupLayerCircularStaticPool_jstatics
        RETURN PickupLayerCircularStaticPool_jcls():f_SINGLETON

    
METHOD getInstanceXYZ_4(l_pickedUpLayerInterfaceFactoryInterface, l_x, l_y, l_z) CLASS PickupLayerCircularStaticPool
   LOCAL l_pickupLayer
        l_pickupLayer := ::getNextInstance_0()
        l_pickupLayer:initXYZ_3( l_x, l_y, l_z )
        l_pickupLayer:init_2( l_pickedUpLayerInterfaceFactoryInterface, l_pickedUpLayerInterfaceFactoryInterface:getAnimationInterface_0() )
        RETURN l_pickupLayer



