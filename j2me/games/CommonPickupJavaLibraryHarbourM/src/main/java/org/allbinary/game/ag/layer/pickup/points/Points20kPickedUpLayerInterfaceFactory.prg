// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.points
#include "hbclass.ch"

CREATE CLASS Points20kPickedUpLayerInterfaceFactory INHERIT PickedUpLayerInterfaceFactory
   VAR f_pool
   MESSAGE initFields_Points20kPickedUpLaye_87b572526e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_Points20kPickedUpLayerInte_821600f458 METHOD jm2()
   METHOD getTotal_0()
   METHOD process_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS Points20kPickedUpLayerInterfaceFactory_jstatics
   VAR f_pickedUpLayerInterfaceFactoryInterface
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Points20kPickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Points20kPickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Points20kPickedUpLayerInterfaceFactory_jstatics
    ::f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   RETURN Self

METHOD jm1() CLASS Points20kPickedUpLayerInterfaceFactory
   Points20kPickedUpLayerInterfaceFactory_jcls()
    ::f_pool := PointsLayerCircularStaticPool():jinit_PointsLayerCircularStaticPool_2( PointsLayerFactory():jinit_PointsLayerFactory_1( JR_I32( GameConfigurationUtil_jcls():getInstance_0():getCompetitionValue_0() * 20000 ) ), 1 )
   RETURN Self

METHOD jifaces() CLASS Points20kPickedUpLayerInterfaceFactory
   RETURN " PickupProcessorInterface " + ::PickedUpLayerInterfaceFactory:jifaces()

    
METHOD init_0() CLASS Points20kPickedUpLayerInterfaceFactory_jstatics
        Points20kPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface := Points20kPickedUpLayerInterfaceFactory():jinit_Points20kPickedUpLayerInte_821600f458()
    RETURN NIL

    
METHOD jm2() CLASS Points20kPickedUpLayerInterfaceFactory
        ::PickedUpLayerInterfaceFactory:jinit_PickedUpLayerInterfaceFactory_3( PickedUpLayerTypeFactory_jcls():getInstance_0():f_POINTS, IconLayerFactory_jcls():getInstance_3( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( PointsResources_jcls():getInstance_0():f_RESOURCE_2 ):getInstance_1( 0 ), 10, 10 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( PointsResources_jcls():getInstance_0():f_RESOURCE_2 ):getInstance_1( 0 ) )
        ::initFields_Points20kPickedUpLaye_87b572526e()
   RETURN Self

    
METHOD getTotal_0() CLASS Points20kPickedUpLayerInterfaceFactory
        RETURN 1

    
METHOD getInstance_0() CLASS Points20kPickedUpLayerInterfaceFactory_jstatics
        RETURN Points20kPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface

    
METHOD process_1(l_sourceLayerInterface) CLASS Points20kPickedUpLayerInterfaceFactory
        Self:f_pool:visit_1( l_sourceLayerInterface )
    RETURN NIL



