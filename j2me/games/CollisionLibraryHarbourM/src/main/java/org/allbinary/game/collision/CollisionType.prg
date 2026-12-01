// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollisionType INHERIT JObject
   VAR f_name
   METHOD initFields_CollisionType()
   METHOD jinit_CollisionType_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS CollisionType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollisionType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollisionType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollisionType_jstatics
   RETURN Self

METHOD initFields_CollisionType() CLASS CollisionType
   CollisionType_jcls()
   RETURN Self

    
METHOD jinit_CollisionType_1(l_name) CLASS CollisionType
   ::JObject:jinit_JObject_0()
   ::initFields_CollisionType()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS CollisionType
        RETURN Self:f_name



