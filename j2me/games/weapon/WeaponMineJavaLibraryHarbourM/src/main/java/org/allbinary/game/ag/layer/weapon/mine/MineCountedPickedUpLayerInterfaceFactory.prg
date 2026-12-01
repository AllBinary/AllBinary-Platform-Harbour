// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include "hbclass.ch"

CREATE CLASS MineCountedPickedUpLayerInterfaceFactory INHERIT CountedPickedUpLayerInterfaceFactory
   VAR f_weaponLayerCircularStaticPool
   VAR f_weaponProperties
   VAR f_smallIntegerSingletonFactory
   MESSAGE initFields_MineCountedPickedUpLa_8cb3fc4bdd METHOD jm1()
   MESSAGE jinit_MineCountedPickedUpLayerIn_94097ac3c7 METHOD jm2()
   METHOD getTotal_0()
   METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS MineCountedPickedUpLayerInterfaceFactory_jstatics
   VAR f_pickedUpLayerInterfaceFactoryInterface
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MineCountedPickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineCountedPickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineCountedPickedUpLayerInterfaceFactory_jstatics
    ::f_pickedUpLayerInterfaceFactoryInterface := CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   RETURN Self

METHOD jm1() CLASS MineCountedPickedUpLayerInterfaceFactory
   MineCountedPickedUpLayerInterfaceFactory_jcls()
    ::f_weaponLayerCircularStaticPool := MineLayerCircularStaticPool_jcls():getInstance_0()
    ::f_weaponProperties := WeaponProperties():jinit_WeaponProperties_5( ( - ( 1 ) ), ( - ( 1 ) ), 0, 8000, JR_I16( 10 ) )
    ::f_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD init_0() CLASS MineCountedPickedUpLayerInterfaceFactory_jstatics
        MineCountedPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface := MineCountedPickedUpLayerInterfaceFactory():jinit_MineCountedPickedUpLayerIn_94097ac3c7()
    RETURN NIL

    
METHOD jm2() CLASS MineCountedPickedUpLayerInterfaceFactory
        ::CountedPickedUpLayerInterfaceFactory:jinit_CountedPickedUpLayerInterfaceFactory_3( PickedUpLayerTypeFactory_jcls():getInstance_0():f_MINE, IconLayerFactory_jcls():getInstance_3( FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( MineWeaponResources_jcls():getInstance_0():f_DROP_ICON_RESOURCE ):getInstance_1( 0 ), 10, 10 ), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( MineWeaponResources_jcls():getInstance_0():f_DROP_RESOURCE ):getInstance_1( 0 ) )
        ::initFields_MineCountedPickedUpLa_8cb3fc4bdd()
   RETURN Self

    
METHOD getInstance_0() CLASS MineCountedPickedUpLayerInterfaceFactory_jstatics
        RETURN MineCountedPickedUpLayerInterfaceFactory_jcls():f_pickedUpLayerInterfaceFactoryInterface

    
METHOD getTotal_0() CLASS MineCountedPickedUpLayerInterfaceFactory
        RETURN 3

    
METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z) CLASS MineCountedPickedUpLayerInterfaceFactory
   LOCAL l_sourceLayerInterface, l_angle, l_scoreableInterface
        l_sourceLayerInterface := l_hashtable:get_1( Self:f_smallIntegerSingletonFactory:getAt_1( 0 ) )
        l_angle := l_hashtable:get_1( Self:f_smallIntegerSingletonFactory:getAt_1( 1 ) )
        l_scoreableInterface := l_sourceLayerInterface
        RETURN Self:f_weaponLayerCircularStaticPool:getInstanceWeaponLayer_8( l_sourceLayerInterface, l_x, l_y, l_z, l_angle:intValue_0(), 0, Self:f_weaponProperties, l_scoreableInterface )



