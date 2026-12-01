// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS CollidableDestroyableDamageableBehavior INHERIT CollidableBaseBehavior
   VAR f_damageUtil
   MESSAGE initFields_CollidableDestroyable_ec15f660fd METHOD jm1()
   MESSAGE jinit_CollidableDestroyableDamag_6af937ded6 METHOD jm2(l_collidable)
   METHOD isCollision_2(l_ownerLayer, l_collisionLayer)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
ENDCLASS

CREATE CLASS CollidableDestroyableDamageableBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableDestroyableDamageableBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableDestroyableDamageableBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableDestroyableDamageableBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableDestroyableDamageableBehavior
   CollidableDestroyableDamageableBehavior_jcls()
    ::f_damageUtil := DamageUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_collidable) CLASS CollidableDestroyableDamageableBehavior
        ::CollidableBaseBehavior:jinit_CollidableBaseBehavior_1( l_collidable )
        ::initFields_CollidableDestroyable_ec15f660fd()
   RETURN Self

    
METHOD isCollision_2(l_ownerLayer, l_collisionLayer) CLASS CollidableDestroyableDamageableBehavior
        IF ( ! JR_Eq( l_ownerLayer:getGroupInterface_0()[ 1 ], l_collisionLayer:getGroupInterface_0()[ 1 ] ) )
            RETURN ::CollidableBaseBehavior:isCollision_2( l_ownerLayer, l_collisionLayer )
        ENDIF
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableDestroyableDamageableBehavior
   LOCAL l_ownerCollidableDestroyableDamageableLayer, l_collidableDestroyableDamageableLayer
        l_ownerCollidableDestroyableDamageableLayer := l_ownerLayer
        l_collidableDestroyableDamageableLayer := l_collidableInterfaceCompositeInterface
        l_ownerCollidableDestroyableDamageableLayer:damage_2( l_collidableDestroyableDamageableLayer:getDamage_1( 0 ), 0 )
    RETURN NIL

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableDestroyableDamageableBehavior
        ForcedLogUtil_jcls():log_2( e"No Longer Used", Self )
        RETURN .F.

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableDestroyableDamageableBehavior
        ForcedLogUtil_jcls():log_2( e"No Longer Used", Self )
    RETURN NIL



