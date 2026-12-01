// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableAlwaysPickupNeverColli_55d02737f5 INHERIT CollidableBaseBehaviorFactory
   VAR f_instance
   MESSAGE initFields_CollidableAlwaysPicku_3634bf8cc9 METHOD jm1()
   MESSAGE jinit_CollidableAlwaysPickupNeve_e1e420f2e1 METHOD jm2()
   METHOD createBehavior_0()
ENDCLASS

CREATE CLASS CollidableAlwaysPickupNeverColli_55d02737f5_jstatics
   VAR f_instanceC
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION CollidableAlwaysPickupNeverColli_55d02737f5_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableAlwaysPickupNeverColli_55d02737f5_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableAlwaysPickupNeverColli_55d02737f5_jstatics
    ::f_instanceC := CollidableAlwaysPickupNeverColli_55d02737f5():jinit_CollidableAlwaysPickupNeve_e1e420f2e1()
   RETURN Self

METHOD jm1() CLASS CollidableAlwaysPickupNeverColli_55d02737f5
   CollidableAlwaysPickupNeverColli_55d02737f5_jcls()
    ::f_instance := CollidableAlwaysPickupNeverCollideBehavior():jinit_CollidableAlwaysPickupNeve_1005670dab()
   RETURN Self

METHOD jm2() CLASS CollidableAlwaysPickupNeverColli_55d02737f5
   ::CollidableBaseBehaviorFactory:jinit_CollidableBaseBehaviorFactory_0()
   ::initFields_CollidableAlwaysPicku_3634bf8cc9()
   RETURN Self

    
METHOD jm1() CLASS CollidableAlwaysPickupNeverColli_55d02737f5_jstatics
        RETURN CollidableAlwaysPickupNeverColli_55d02737f5_jcls():f_instanceC

    
METHOD createBehavior_0() CLASS CollidableAlwaysPickupNeverColli_55d02737f5
        RETURN Self:f_instance



