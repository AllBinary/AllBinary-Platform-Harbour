// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableBaseBehaviorFactoryInterface INHERIT JObject
   MESSAGE jinit_CollidableBaseBehaviorFact_ea2c7ce18e METHOD jm1()
   METHOD createBehavior_0()
ENDCLASS

CREATE CLASS CollidableBaseBehaviorFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableBaseBehaviorFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableBaseBehaviorFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableBaseBehaviorFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableBaseBehaviorFactoryInterface
   RETURN Self

    
METHOD createBehavior_0() CLASS CollidableBaseBehaviorFactoryInterface
   Break( JR_AbstractMethod( "createBehavior" ) )
   RETURN NIL



