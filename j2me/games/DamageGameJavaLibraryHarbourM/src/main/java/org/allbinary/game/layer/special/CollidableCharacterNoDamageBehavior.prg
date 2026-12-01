// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS CollidableCharacterNoDamageBehavior INHERIT CollidableDestroyableDamageableBehavior
   MESSAGE initFields_CollidableCharacterNo_6f45097619 METHOD jm1()
   MESSAGE jinit_CollidableCharacterNoDamageBehavior_1 METHOD jm2(l_collidable)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
ENDCLASS

CREATE CLASS CollidableCharacterNoDamageBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableCharacterNoDamageBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableCharacterNoDamageBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableCharacterNoDamageBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableCharacterNoDamageBehavior
   CollidableCharacterNoDamageBehavior_jcls()
   RETURN Self

    
METHOD jm2(l_collidable) CLASS CollidableCharacterNoDamageBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableCharacterNo_6f45097619()
   RETURN Self

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableCharacterNoDamageBehavior
   LOCAL l_collisionTypeFactory, l_collisionType, l_collidableDestroyableDamageableLayer
        l_collisionTypeFactory := CollisionTypeFactory_jcls():getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface:getCollidableInferface_0():getCollisionTypeWith_1( l_ownerLayer )
        IF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_PICKUP ) )
            l_collidableDestroyableDamageableLayer := l_ownerLayer
            l_collidableDestroyableDamageableLayer:getPickupBehavior_0():doPickupLayer_1( l_collidableInterfaceCompositeInterface )
        ELSE
        ENDIF
    RETURN NIL

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableCharacterNoDamageBehavior
        ForcedLogUtil_jcls():log_2( Self:f_commonStrings:f_NOT_IMPLEMENTED, Self )
    RETURN NIL



