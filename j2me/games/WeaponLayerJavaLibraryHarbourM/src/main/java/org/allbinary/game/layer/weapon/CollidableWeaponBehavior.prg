// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon
#include "hbclass.ch"

CREATE CLASS CollidableWeaponBehavior INHERIT CollidableDestroyableDamageableBehavior
   VAR f_collided INIT .F.
   VAR f_collisionHelper
   METHOD initFields_CollidableWeaponBehavior()
   METHOD jinit_CollidableWeaponBehavior_1(l_collidable)
   METHOD init_1(l_sourceLayerInterface)
   METHOD isCollision_2(l_ownerLayer, l_collisionLayer)
   METHOD collide_2(l_ownerLayer, l_collisionLayer)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD getCollisionTypeWith_1(l_layerInterface)
   METHOD isCollided_0()
   METHOD setCollided_1(l_collided)
ENDCLASS

CREATE CLASS CollidableWeaponBehavior_jstatics
   VAR f_NULL_COLLIDABLE_WEAPON_BEHAVIOR
   METHOD jclinit()
   METHOD getNullInstance_0()
ENDCLASS

FUNCTION CollidableWeaponBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableWeaponBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableWeaponBehavior_jstatics
    ::f_NULL_COLLIDABLE_WEAPON_BEHAVIOR := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD initFields_CollidableWeaponBehavior() CLASS CollidableWeaponBehavior
   CollidableWeaponBehavior_jcls()
   RETURN Self

    
METHOD getNullInstance_0() CLASS CollidableWeaponBehavior_jstatics
        IF ( JR_Eq( CollidableWeaponBehavior_jcls():f_NULL_COLLIDABLE_WEAPON_BEHAVIOR, NullUtil_jcls():getInstance_0():f_NULL_OBJECT ) )
            CollidableWeaponBehavior_jcls():f_NULL_COLLIDABLE_WEAPON_BEHAVIOR := CollidableWeaponBehavior():jinit_CollidableWeaponBehavior_1( .F. )
        ENDIF
        RETURN CollidableWeaponBehavior_jcls():f_NULL_COLLIDABLE_WEAPON_BEHAVIOR

    
METHOD jinit_CollidableWeaponBehavior_1(l_collidable) CLASS CollidableWeaponBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableWeaponBehavior()
        ::setCollided_1( .F. )
        ::setCollidable_1( .T. )
        Self:f_collisionHelper := CollidableHelperFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD init_1(l_sourceLayerInterface) CLASS CollidableWeaponBehavior
        ::setCollided_1( .F. )
        Self:f_collisionHelper:setOwnerLayerInterface_1( l_sourceLayerInterface )
    RETURN NIL

    
METHOD isCollision_2(l_ownerLayer, l_collisionLayer) CLASS CollidableWeaponBehavior
        IF Self:f_collisionHelper:isCollidable_1( l_collisionLayer )
            IF ( ! JR_Eq( l_ownerLayer:getGroupInterface_0()[ 1 ], l_collisionLayer:getGroupInterface_0()[ 1 ] ) )
                RETURN ::CollidableDestroyableDamageableBehavior:isCollision_2( l_ownerLayer, l_collisionLayer )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_collisionLayer) CLASS CollidableWeaponBehavior
        ::CollidableDestroyableDamageableBehavior:collide_2( l_ownerLayer, l_collisionLayer )
        Self:f_collided := .T.
    RETURN NIL

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableWeaponBehavior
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

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableWeaponBehavior
   LOCAL l_ownerDamageableInterface, l_damageableInterface
        l_ownerDamageableInterface := l_ownerLayer
        l_damageableInterface := l_collidableInterfaceCompositeInterface
        Self:f_damageUtil:process_2( l_ownerDamageableInterface, l_damageableInterface )
        Self:f_collided := .T.
    RETURN NIL

    
METHOD getCollisionTypeWith_1(l_layerInterface) CLASS CollidableWeaponBehavior
        RETURN CollisionTypeFactory_jcls():getInstance_0():f_COLLISION

    
METHOD isCollided_0() CLASS CollidableWeaponBehavior
        RETURN Self:f_collided

    
METHOD setCollided_1(l_collided) CLASS CollidableWeaponBehavior
        Self:f_collided := l_collided
    RETURN NIL



