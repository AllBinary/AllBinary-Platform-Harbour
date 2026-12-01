// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS DamageWeaponLayer INHERIT WeaponLayer
   METHOD initFields_DamageWeaponLayer()
   METHOD jinit_DamageWeaponLayer_11(l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType)
ENDCLASS

CREATE CLASS DamageWeaponLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DamageWeaponLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DamageWeaponLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DamageWeaponLayer_jstatics
   RETURN Self

METHOD initFields_DamageWeaponLayer() CLASS DamageWeaponLayer
   DamageWeaponLayer_jcls()
   RETURN Self

    
METHOD jinit_DamageWeaponLayer_11(l_name, l_remoteInfo, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition, l_username, l_actorSessionId, l_id, l_multiPlayerType) CLASS DamageWeaponLayer
        ::WeaponLayer:jinit_WeaponLayer_8( l_name, l_remoteInfo, l_multiPlayerType, l_movement, l_animationInterface, l_destroyedAnimationInterface, l_rectangle, l_viewPosition )
        ::initFields_DamageWeaponLayer()
        ::setCollidableInferface_1( CollidableDamageWeaponBehavior():jinit_CollidableDamageWeaponBehavior_1( .T. ) )
   RETURN Self



