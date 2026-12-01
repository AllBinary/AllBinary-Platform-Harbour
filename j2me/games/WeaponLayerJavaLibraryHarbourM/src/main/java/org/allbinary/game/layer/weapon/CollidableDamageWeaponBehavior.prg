// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS CollidableDamageWeaponBehavior INHERIT CollidableDestroyableDamageableBehavior
   VAR f_collided INIT .F.
   VAR f_collisionHelper
   MESSAGE initFields_CollidableDamageWeaponBehavior METHOD jm1()
   MESSAGE jinit_CollidableDamageWeaponBehavior_1 METHOD jm2(l_collidable)
   METHOD init_1(l_sourceLayerInterface)
   METHOD isCollision_2(l_ownerLayer, l_collisionLayer)
   METHOD collide_2(l_ownerLayer, l_collisionLayer)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD getCollisionTypeWith_1(l_layerInterface)
   METHOD isCollided_0()
   METHOD setCollided_1(l_collided)
ENDCLASS

CREATE CLASS CollidableDamageWeaponBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableDamageWeaponBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableDamageWeaponBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableDamageWeaponBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableDamageWeaponBehavior
   CollidableDamageWeaponBehavior_jcls()
   RETURN Self

    
METHOD jm2(l_collidable) CLASS CollidableDamageWeaponBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableDamageWeaponBehavior()
        ::setCollided_1( .F. )
        ::setCollidable_1( .T. )
        Self:f_collisionHelper := CollidableHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD init_1(l_sourceLayerInterface) CLASS CollidableDamageWeaponBehavior
        ::setCollided_1( .F. )
        Self:f_collisionHelper:setOwnerLayerInterface_1( l_sourceLayerInterface )
    RETURN NIL

    
METHOD isCollision_2(l_ownerLayer, l_collisionLayer) CLASS CollidableDamageWeaponBehavior
        IF Self:f_collisionHelper:isCollidable_1( l_collisionLayer )
            IF ( ! JR_Eq( l_ownerLayer:getGroupInterface_0()[ 1 ], l_collisionLayer:getGroupInterface_0()[ 1 ] ) )
                RETURN ::CollidableDestroyableDamageableBehavior:isCollision_2( l_ownerLayer, l_collisionLayer )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_collisionLayer) CLASS CollidableDamageWeaponBehavior
        ::CollidableDestroyableDamageableBehavior:collide_2( l_ownerLayer, l_collisionLayer )
        Self:f_collided := .T.
    RETURN NIL

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableDamageWeaponBehavior
   LOCAL l_layerInterface
        IF Self:f_collisionHelper:isCollidable_1( l_collidableInterfaceCompositeInterface )
            l_layerInterface := l_collidableInterfaceCompositeInterface
            IF ( ! JR_Eq( l_ownerLayer:getGroupInterface_0()[ 1 ], l_layerInterface:getGroupInterface_0()[ 1 ] ) )
                IF Self:f_layerCollisionUtil:isCollision_2( l_ownerLayer, l_layerInterface )
                    RETURN .T.
                ENDIF
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableDamageWeaponBehavior
        Self:f_damageUtil:process_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        Self:f_collided := .T.
    RETURN NIL

    
METHOD getCollisionTypeWith_1(l_layerInterface) CLASS CollidableDamageWeaponBehavior
        RETURN CollisionTypeFactory_jcls():getInstance_0():f_COLLISION

    
METHOD isCollided_0() CLASS CollidableDamageWeaponBehavior
        RETURN Self:f_collided

    
METHOD setCollided_1(l_collided) CLASS CollidableDamageWeaponBehavior
        Self:f_collided := l_collided
    RETURN NIL



