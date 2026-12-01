// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS Collision2DProcessor INHERIT CollisionProcessor
   METHOD initFields_Collision2DProcessor()
   METHOD jinit_Collision2DProcessor_0()
   METHOD isCollision_2(l_myLayer, l_myLayer2)
ENDCLASS

CREATE CLASS Collision2DProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Collision2DProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Collision2DProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Collision2DProcessor_jstatics
   RETURN Self

METHOD initFields_Collision2DProcessor() CLASS Collision2DProcessor
   Collision2DProcessor_jcls()
   RETURN Self

METHOD jinit_Collision2DProcessor_0() CLASS Collision2DProcessor
   ::CollisionProcessor:jinit_CollisionProcessor_0()
   ::initFields_Collision2DProcessor()
   RETURN Self

    
METHOD isCollision_2(l_myLayer, l_myLayer2) CLASS Collision2DProcessor
        IF ( ( ( ( l_myLayer2:getXP_0() >= l_myLayer:getX2_0() ) .OR. ( l_myLayer2:getYP_0() >= l_myLayer:getY2_0() ) ) .OR. ( l_myLayer2:getX2_0() <= l_myLayer:getXP_0() ) ) .OR. ( l_myLayer2:getY2_0() <= l_myLayer:getYP_0() ) )
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



