// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS CollidableRTSBehavior INHERIT CollidableDestroyableDamageableBehavior
   METHOD initFields_CollidableRTSBehavior()
   METHOD jinit_CollidableRTSBehavior_1(l_collidable)
   METHOD isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD collideNone_2(l_ownerLayer, l_collidableInterface)
ENDCLASS

CREATE CLASS CollidableRTSBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableRTSBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableRTSBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableRTSBehavior_jstatics
   RETURN Self

METHOD initFields_CollidableRTSBehavior() CLASS CollidableRTSBehavior
   CollidableRTSBehavior_jcls()
   RETURN Self

    
METHOD jinit_CollidableRTSBehavior_1(l_collidable) CLASS CollidableRTSBehavior
        ::CollidableDestroyableDamageableBehavior:jinit_CollidableDestroyableDamag_6af937ded6( l_collidable )
        ::initFields_CollidableRTSBehavior()
   RETURN Self

    
METHOD isCollision_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableRTSBehavior
   LOCAL l_collisionTypeFactory, l_collisionType
        l_collisionTypeFactory := CollisionTypeFactory_jcls():getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface:getCollidableInferface_0():getCollisionTypeWith_1( l_ownerLayer )
        IF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_PICKUP ) )
        ELSEIF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_COLLISION ) )
            RETURN ::CollidableDestroyableDamageableBehavior:isCollision_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ELSE
            IF ( ( ( ( l_collidableInterfaceCompositeInterface:getX2_0() <= l_ownerLayer:getXP_0() ) .OR. ( l_collidableInterfaceCompositeInterface:getY2_0() <= l_ownerLayer:getYP_0() ) ) .OR. ( l_collidableInterfaceCompositeInterface:getYP_0() >= l_ownerLayer:getY2_0() ) ) .OR. ( l_collidableInterfaceCompositeInterface:getXP_0() >= l_ownerLayer:getX2_0() ) )
                RETURN .F.
            ELSE
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableRTSBehavior
   LOCAL l_collisionTypeFactory, l_collisionType
        l_collisionTypeFactory := CollisionTypeFactory_jcls():getInstance_0()
        l_collisionType := l_collidableInterfaceCompositeInterface:getCollidableInferface_0():getCollisionTypeWith_1( l_ownerLayer )
        IF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_PICKUP ) )
        ELSEIF ( JR_Eq( l_collisionType, l_collisionTypeFactory:f_COLLISION ) )
            ::CollidableDestroyableDamageableBehavior:collide_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ELSE
            ::collideNone_2( l_ownerLayer, l_collidableInterfaceCompositeInterface )
        ENDIF
    RETURN NIL

    
METHOD collideNone_2(l_ownerLayer, l_collidableInterface) CLASS CollidableRTSBehavior
    RETURN NIL



