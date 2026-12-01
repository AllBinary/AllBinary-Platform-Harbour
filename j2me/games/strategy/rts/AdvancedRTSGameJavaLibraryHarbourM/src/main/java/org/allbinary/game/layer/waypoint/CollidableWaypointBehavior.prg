// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS CollidableWaypointBehavior INHERIT CollidableRTSBehavior
   MESSAGE initFields_CollidableWaypointBehavior METHOD jm1()
   METHOD jinit_CollidableWaypointBehavior_1(l_collidable)
   METHOD isCollision_2(l_ownerLayer, l_collisionLayer)
   METHOD collide_2(l_ownerLayer, l_collisionLayer)
   METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterface)
   METHOD collideInterface_2(l_ownerLayer, l_collidableInterface)
ENDCLASS

CREATE CLASS CollidableWaypointBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableWaypointBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableWaypointBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableWaypointBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableWaypointBehavior
   CollidableWaypointBehavior_jcls()
   RETURN Self

    
METHOD jinit_CollidableWaypointBehavior_1(l_collidable) CLASS CollidableWaypointBehavior
        ::CollidableRTSBehavior:jinit_CollidableRTSBehavior_1( l_collidable )
        ::initFields_CollidableWaypointBehavior()
   RETURN Self

    
METHOD isCollision_2(l_ownerLayer, l_collisionLayer) CLASS CollidableWaypointBehavior
        RETURN .F.

    
METHOD collide_2(l_ownerLayer, l_collisionLayer) CLASS CollidableWaypointBehavior
    RETURN NIL

    
METHOD isCollisionInterface_2(l_ownerLayer, l_collidableInterface) CLASS CollidableWaypointBehavior
        RETURN .F.

    
METHOD collideInterface_2(l_ownerLayer, l_collidableInterface) CLASS CollidableWaypointBehavior
    RETURN NIL



