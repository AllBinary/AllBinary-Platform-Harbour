// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.life
#include "hbclass.ch"

CREATE CLASS LifePickedUpLayerInterfaceFactory INHERIT PickedUpLayerInterfaceFactory
   VAR f_pool
   MESSAGE initFields_LifePickedUpLayerInterfaceFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_LifePickedUpLayerInterfaceFactory_0 METHOD jm2()
   METHOD getTotal_0()
   METHOD process_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS LifePickedUpLayerInterfaceFactory_jstatics
   VAR f_pickedUpLayerInterfaceFactoryInterface
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LifePickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifePickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifePickedUpLayerInterfaceFactory_jstatics
    ::f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   RETURN Self

METHOD jm1() CLASS LifePickedUpLayerInterfaceFactory
   LifePickedUpLayerInterfaceFactory_jcls()
    ::f_pool := LifeLayerCircularStaticPool():jinit_LifeLayerCircularStaticPool_2( LifeLayerFactory():jinit_LifeLayerFactory_0(), 1 )
   RETURN Self

METHOD jifaces() CLASS LifePickedUpLayerInterfaceFactory
   RETURN " PickupProcessorInterface " + ::PickedUpLayerInterfaceFactory:jifaces()

    
METHOD init_0() CLASS LifePickedUpLayerInterfaceFactory_jstatics
        LifePickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface := LifePickedUpLayerInterfaceFactory():jinit_LifePickedUpLayerInterfaceFactory_0()
    RETURN NIL

    
METHOD jm2() CLASS LifePickedUpLayerInterfaceFactory
        ::PickedUpLayerInterfaceFactory:jinit_PickedUpLayerInterfaceFactory_3( PickedUpLayerTypeFactory_jcls():getInstance_0():f_LIFE, IconLayerFactory_jcls():getInstance_3( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( LifeResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ), 10, 10 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( LifeResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ) )
        ::initFields_LifePickedUpLayerInterfaceFactory()
   RETURN Self

    
METHOD getTotal_0() CLASS LifePickedUpLayerInterfaceFactory
        RETURN 1

    
METHOD getInstance_0() CLASS LifePickedUpLayerInterfaceFactory_jstatics
        RETURN LifePickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface

    
METHOD process_1(l_sourceLayerInterface) CLASS LifePickedUpLayerInterfaceFactory
        Self:f_pool:visit_1( l_sourceLayerInterface )
    RETURN NIL



