// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollisionProcessor INHERIT JObject
   METHOD initFields_CollisionProcessor()
   METHOD jinit_CollisionProcessor_0()
   METHOD isCollision_2(l_myLayer, l_myLayer2)
ENDCLASS

CREATE CLASS CollisionProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollisionProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollisionProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollisionProcessor_jstatics
   RETURN Self

METHOD initFields_CollisionProcessor() CLASS CollisionProcessor
   CollisionProcessor_jcls()
   RETURN Self

METHOD jinit_CollisionProcessor_0() CLASS CollisionProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_CollisionProcessor()
   RETURN Self

    
METHOD isCollision_2(l_myLayer, l_myLayer2) CLASS CollisionProcessor
        RETURN .F.



