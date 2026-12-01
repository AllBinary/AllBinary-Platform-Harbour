// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS SimpleWeaponLayer INHERIT WeaponLayer
   METHOD initFields_SimpleWeaponLayer()
   METHOD jinit_SimpleWeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition)
ENDCLASS

CREATE CLASS SimpleWeaponLayer_jstatics
   METHOD jclinit()
   METHOD createDestroyed_0()
ENDCLASS

FUNCTION SimpleWeaponLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleWeaponLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleWeaponLayer_jstatics
   RETURN Self

METHOD initFields_SimpleWeaponLayer() CLASS SimpleWeaponLayer
   SimpleWeaponLayer_jcls()
   RETURN Self

    
METHOD createDestroyed_0() CLASS SimpleWeaponLayer_jstatics
        RETURN FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0():getProcedural_1( ExplosionResources_jcls():getInstance_0():f_THIRD_EXPLOSION_RESOURCE ):getInstanceAnimation_1( NullIndexedAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ) )

    
METHOD jinit_SimpleWeaponLayer_8(l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition) CLASS SimpleWeaponLayer
        ::WeaponLayer:jinit_WeaponLayer_8( l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition )
        ::initFields_SimpleWeaponLayer()
        ::setCollidableInferface_1( CollidableWeaponBehavior():jinit_CollidableWeaponBehavior_1( .T. ) )
   RETURN Self



