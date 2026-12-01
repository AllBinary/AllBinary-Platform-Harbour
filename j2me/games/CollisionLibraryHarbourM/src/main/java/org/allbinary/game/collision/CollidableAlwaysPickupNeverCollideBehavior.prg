// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableAlwaysPickupNeverCollideBehavior INHERIT CollidableNeverCollideBehavior
   MESSAGE initFields_CollidableAlwaysPicku_f9a9f14901 METHOD jm1()
   MESSAGE jinit_CollidableAlwaysPickupNeve_1005670dab METHOD jm2()
   MESSAGE getCollisionTypeWith_1 METHOD jm3(l_layerInterface)
ENDCLASS

CREATE CLASS CollidableAlwaysPickupNeverCollideBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableAlwaysPickupNeverCollideBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableAlwaysPickupNeverCollideBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableAlwaysPickupNeverCollideBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableAlwaysPickupNeverCollideBehavior
   CollidableAlwaysPickupNeverCollideBehavior_jcls()
   RETURN Self

    
METHOD jm2() CLASS CollidableAlwaysPickupNeverCollideBehavior
        ::CollidableNeverCollideBehavior:jinit_CollidableNeverCollideBehavior_1( .T. )
        ::initFields_CollidableAlwaysPicku_f9a9f14901()
   RETURN Self

    
METHOD jm3(l_layerInterface) CLASS CollidableAlwaysPickupNeverCollideBehavior
        RETURN CollisionTypeFactory_jcls():getInstance_0():f_PICKUP



