// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollisionTypeFactory INHERIT JObject
   VAR f_NONE
   VAR f_DAMAGE
   VAR f_PICKUP
   VAR f_COLLISION
   METHOD initFields_CollisionTypeFactory()
   METHOD jinit_CollisionTypeFactory_0()
ENDCLASS

CREATE CLASS CollisionTypeFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CollisionTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollisionTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollisionTypeFactory_jstatics
    ::f_SINGLETON := CollisionTypeFactory():jinit_CollisionTypeFactory_0()
   RETURN Self

METHOD initFields_CollisionTypeFactory() CLASS CollisionTypeFactory
   CollisionTypeFactory_jcls()
    ::f_NONE := CollisionType():jinit_CollisionType_1( e"None" )
    ::f_DAMAGE := CollisionType():jinit_CollisionType_1( e"Damage" )
    ::f_PICKUP := CollisionType():jinit_CollisionType_1( e"Pickup" )
    ::f_COLLISION := CollisionType():jinit_CollisionType_1( e"Collision" )
   RETURN Self

METHOD jinit_CollisionTypeFactory_0() CLASS CollisionTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CollisionTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS CollisionTypeFactory_jstatics
        RETURN CollisionTypeFactory_jcls():f_SINGLETON



