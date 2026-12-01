// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollisionThreedProcessor INHERIT CollisionProcessor
   METHOD initFields_CollisionThreedProcessor()
   METHOD jinit_CollisionThreedProcessor_0()
   METHOD isCollision_2(l_myLayer, l_myLayer2)
ENDCLASS

CREATE CLASS CollisionThreedProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollisionThreedProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollisionThreedProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollisionThreedProcessor_jstatics
   RETURN Self

METHOD initFields_CollisionThreedProcessor() CLASS CollisionThreedProcessor
   CollisionThreedProcessor_jcls()
   RETURN Self

METHOD jinit_CollisionThreedProcessor_0() CLASS CollisionThreedProcessor
   ::CollisionProcessor:jinit_CollisionProcessor_0()
   ::initFields_CollisionThreedProcessor()
   RETURN Self

    
METHOD isCollision_2(l_myLayer, l_myLayer2) CLASS CollisionThreedProcessor
        IF ( ( ( ( ( ( l_myLayer2:getXP_0() >= l_myLayer:getX2_0() ) .OR. ( l_myLayer2:getYP_0() >= l_myLayer:getY2_0() ) ) .OR. ( l_myLayer2:getX2_0() <= l_myLayer:getXP_0() ) ) .OR. ( l_myLayer2:getY2_0() <= l_myLayer:getYP_0() ) ) .OR. ( l_myLayer2:getZP_0() < l_myLayer:getZ2_0() ) ) .OR. ( l_myLayer2:getZ2_0() > l_myLayer:getZP_0() ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



