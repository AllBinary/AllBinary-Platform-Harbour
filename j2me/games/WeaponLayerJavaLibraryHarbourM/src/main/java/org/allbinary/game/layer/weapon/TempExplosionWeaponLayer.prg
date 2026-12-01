// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS TempExplosionWeaponLayer INHERIT SimpleWeaponLayer
   VAR f_weaponProperties
   VAR f_timeDelayHelper
   METHOD initFields_TempExplosionWeaponLayer()
   METHOD jinit_TempExplosionWeaponLayer_6(l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay)
   METHOD processTick_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS TempExplosionWeaponLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TempExplosionWeaponLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TempExplosionWeaponLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TempExplosionWeaponLayer_jstatics
   RETURN Self

METHOD initFields_TempExplosionWeaponLayer() CLASS TempExplosionWeaponLayer
   TempExplosionWeaponLayer_jcls()
    ::f_weaponProperties := WeaponProperties():jinit_WeaponProperties_5( ( - ( 1 ) ), ( - ( 1 ) ), 0, 1000, JR_I16( 0 ) )
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 0 )
   RETURN Self

    
METHOD jinit_TempExplosionWeaponLayer_6(l_name, l_movement, l_animationInterface, l_rectangle, l_viewPosition, l_timeDelay) CLASS TempExplosionWeaponLayer
        ::SimpleWeaponLayer:jinit_SimpleWeaponLayer_8( l_name, RemoteInfo_jcls():f_REMOTE_INFO, JR_I32( - ( 1 ) ), l_movement, l_animationInterface, SimpleWeaponLayer_jcls():createDestroyed_0(), l_rectangle, l_viewPosition )
        ::initFields_TempExplosionWeaponLayer()
        Self:f_timeDelayHelper:f_delay := l_timeDelay
   RETURN Self

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS TempExplosionWeaponLayer
        IF Self:f_timeDelayHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            ::getCollidableInferface_0():collide_2( Self, Self )
            Self:f_totalDamage := JR_I32( ::getInitDamage_0() + 1 )
        ENDIF
        ::SimpleWeaponLayer:processTick_1( l_allBinaryLayerManager )
    RETURN NIL



