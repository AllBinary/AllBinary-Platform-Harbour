// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.health
#include "hbclass.ch"

CREATE CLASS HealPickedUpLayerInterfaceFactory INHERIT PickedUpLayerInterfaceFactory
   VAR f_pool
   MESSAGE initFields_HealPickedUpLayerInterfaceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_HealPickedUpLayerInterfaceFactory_0 METHOD jm2()
   METHOD getTotal_0()
   METHOD process_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS HealPickedUpLayerInterfaceFactory_jstatics
   VAR f_pickedUpLayerInterfaceFactoryInterface
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HealPickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealPickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealPickedUpLayerInterfaceFactory_jstatics
    ::f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   RETURN Self

METHOD jm1() CLASS HealPickedUpLayerInterfaceFactory
   HealPickedUpLayerInterfaceFactory_jcls()
    ::f_pool := HealLayerCircularStaticPool():jinit_HealLayerCircularStaticPool_2( HealLayerFactory():jinit_HealLayerFactory_0(), 1 )
   RETURN Self

METHOD jifaces() CLASS HealPickedUpLayerInterfaceFactory
   RETURN " PickupProcessorInterface " + ::PickedUpLayerInterfaceFactory:jifaces()

    
METHOD init_0() CLASS HealPickedUpLayerInterfaceFactory_jstatics
        HealPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface := HealPickedUpLayerInterfaceFactory():jinit_HealPickedUpLayerInterfaceFactory_0()
    RETURN NIL

    
METHOD jm2() CLASS HealPickedUpLayerInterfaceFactory
        ::PickedUpLayerInterfaceFactory:jinit_PickedUpLayerInterfaceFactory_3( PickedUpLayerTypeFactory_jcls():getInstance_0():f_HEAL, IconLayerFactory_jcls():getInstance_3( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( HealthResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ), 10, 10 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( HealthResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ) )
        ::initFields_HealPickedUpLayerInterfaceFactory()
   RETURN Self

    
METHOD getTotal_0() CLASS HealPickedUpLayerInterfaceFactory
        RETURN 1

    
METHOD getInstance_0() CLASS HealPickedUpLayerInterfaceFactory_jstatics
        RETURN HealPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface

    
METHOD process_1(l_sourceLayerInterface) CLASS HealPickedUpLayerInterfaceFactory
        Self:f_pool:visit_1( l_sourceLayerInterface )
    RETURN NIL



