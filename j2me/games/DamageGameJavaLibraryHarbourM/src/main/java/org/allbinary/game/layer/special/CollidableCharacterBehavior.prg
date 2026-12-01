// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS CollidableCharacterBehavior INHERIT CollidableDestroyableDamageableBehavior
   MESSAGE initFields_CollidableCharacterBehavior METHOD jm1()
   METHOD jinit_CollidableCharacterBehavior_1(l_collidable)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
ENDCLASS

CREATE CLASS CollidableCharacterBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableCharacterBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableCharacterBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableCharacterBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableCharacterBehavior
   CollidableCharacterBehavior_jcls()
   RETURN Self

    
METHOD jinit_CollidableCharacterBehavior_1(l_collidable) CLASS CollidableCharacterBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableCharacterBehavior()
   RETURN Self

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableCharacterBehavior
   LOCAL l_collisionTypeFactory, l_collisionType, l_collidableDestroyableDamageableLayer
        l_collisionTypeFactory := CollisionTypeFactory_jcls():getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface:getCollidableInferface_0():getCollisionTypeWith_1( l_ownerLayer )
        IF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_PICKUP ) )
            l_collidableDestroyableDamageableLayer := l_ownerLayer
            l_collidableDestroyableDamageableLayer:getPickupBehavior_0():doPickupLayer_1( l_collidableInterfaceCompositeInterface )
        ELSE
            ::CollidableDestroyableDamageableBehavior:collide_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ENDIF
    RETURN NIL

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableCharacterBehavior
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL



