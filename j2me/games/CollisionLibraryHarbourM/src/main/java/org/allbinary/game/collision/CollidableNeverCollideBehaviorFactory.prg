// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableNeverCollideBehaviorFactory INHERIT CollidableBaseBehaviorFactory
   VAR f_instance
   MESSAGE initFields_CollidableNeverCollid_550092b634 METHOD jm1()
   MESSAGE jinit_CollidableNeverCollideBeha_494761f00c METHOD jm2()
   METHOD createBehavior_0()
ENDCLASS

CREATE CLASS CollidableNeverCollideBehaviorFactory_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CollidableNeverCollideBehaviorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableNeverCollideBehaviorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableNeverCollideBehaviorFactory_jstatics
    ::f_instanceC := CollidableNeverCollideBehaviorFactory():jinit_CollidableNeverCollideBeha_494761f00c()
   RETURN Self

METHOD jm1() CLASS CollidableNeverCollideBehaviorFactory
   CollidableNeverCollideBehaviorFactory_jcls()
    ::f_instance := CollidableNeverCollideBehavior():jinit_CollidableNeverCollideBehavior_1( .F. )
   RETURN Self

METHOD jm2() CLASS CollidableNeverCollideBehaviorFactory
   ::CollidableBaseBehaviorFactory:jinit_CollidableBaseBehaviorFactory_0()
   ::initFields_CollidableNeverCollid_550092b634()
   RETURN Self

    
METHOD getInstance_0() CLASS CollidableNeverCollideBehaviorFactory_jstatics
        RETURN CollidableNeverCollideBehaviorFactory_jcls():f_instanceC

    
METHOD createBehavior_0() CLASS CollidableNeverCollideBehaviorFactory
        RETURN Self:f_instance



