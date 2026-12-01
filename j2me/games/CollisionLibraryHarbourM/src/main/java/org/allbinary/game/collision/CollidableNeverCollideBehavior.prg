// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableNeverCollideBehavior INHERIT CollidableBaseBehavior
   MESSAGE initFields_CollidableNeverCollideBehavior METHOD jm1()
   MESSAGE jinit_CollidableNeverCollideBehavior_1 METHOD jm2(l_isCollidable)
   METHOD isCollision_2(l_ownerLayer, l_allbinaryCollidableLayer)
   METHOD collide_2(l_ownerLayer, l_allbinaryCollidableLayer)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface)
ENDCLASS

CREATE CLASS CollidableNeverCollideBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableNeverCollideBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableNeverCollideBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableNeverCollideBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableNeverCollideBehavior
   CollidableNeverCollideBehavior_jcls()
   RETURN Self

    
METHOD jm2(l_isCollidable) CLASS CollidableNeverCollideBehavior
        ::CollidableBaseBehavior:jinit_CollidableBaseBehavior_1( l_isCollidable )
        ::initFields_CollidableNeverCollideBehavior()
   RETURN Self

    
METHOD isCollision_2(l_ownerLayer, l_allbinaryCollidableLayer) CLASS CollidableNeverCollideBehavior
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_allbinaryCollidableLayer) CLASS CollidableNeverCollideBehavior
    RETURN NIL

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableNeverCollideBehavior
    RETURN NIL

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterfaceCompositeInterface) CLASS CollidableNeverCollideBehavior
        RETURN .F.



