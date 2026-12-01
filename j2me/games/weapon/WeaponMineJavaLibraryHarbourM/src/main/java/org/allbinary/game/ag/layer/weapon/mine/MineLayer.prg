// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include "hbclass.ch"

CREATE CLASS MineLayer INHERIT SimpleWeaponLayer
   VAR f_viewPositionEventHandler
   METHOD initFields_MineLayer()
   METHOD jinit_MineLayer_1(l_viewPosition)
   METHOD initXYZ_3(l_x, l_y, l_z)
   METHOD damage_2(l_damage, l_damageType)
   METHOD getDamage_1(l_damageType)
   METHOD setDestroyed_1(l_destroyed)
ENDCLASS

CREATE CLASS MineLayer_jstatics
   VAR f_NAME INIT e"MineLayer"
   METHOD jclinit()
ENDCLASS

FUNCTION MineLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineLayer_jstatics
   RETURN Self

METHOD initFields_MineLayer() CLASS MineLayer
   MineLayer_jcls()
    ::f_viewPositionEventHandler := ViewPositionEventHandler_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_MineLayer_1(l_viewPosition) CLASS MineLayer
        ::SimpleWeaponLayer:jinit_SimpleWeaponLayer_8( MineLayer_jcls():f_NAME, RemoteInfo_jcls():f_REMOTE_INFO, JR_I32( - ( 1 ) ), NoMovementFactory_jcls():getInstance_0():getMovmentInstance_0(), FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():get_1( MineWeaponResources_jcls():getInstance_0():f_RESOURCE ):getInstance_1( 0 ), SimpleWeaponLayer_jcls():createDestroyed_0(), Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 10, 10 ), l_viewPosition )
        ::initFields_MineLayer()
   RETURN Self

    
METHOD initXYZ_3(l_x, l_y, l_z) CLASS MineLayer
        ::setPosition_3( JR_I32( l_x + 5 ), JR_I32( l_y + 5 ), l_z )
        Self:f_viewPositionEventHandler:addListener_1( Self )
        SecondaryPlayerQueueFactory_jcls():getInstance_0():add_1( DropWeaponSound_jcls():getInstance_0() )
    RETURN NIL

    
METHOD damage_2(l_damage, l_damageType) CLASS MineLayer
        Self:f_totalDamage := JR_I32( ::getInitDamage_0() + 1 )
    RETURN NIL

    
METHOD getDamage_1(l_damageType) CLASS MineLayer
        ::SimpleWeaponLayer:getDamage_1( l_damageType )
        RETURN ::getInitDamage_0()

    
METHOD setDestroyed_1(l_destroyed) CLASS MineLayer
        ::SimpleWeaponLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            Self:f_viewPositionEventHandler:removeListener_1( Self )
        ENDIF
    RETURN NIL



