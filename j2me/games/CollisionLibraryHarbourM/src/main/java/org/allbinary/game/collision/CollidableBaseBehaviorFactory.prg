// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableBaseBehaviorFactory INHERIT JObject
   MESSAGE initFields_CollidableBaseBehaviorFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CollidableBaseBehaviorFactory_0 METHOD jm2()
   METHOD createBehavior_0()
ENDCLASS

CREATE CLASS CollidableBaseBehaviorFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableBaseBehaviorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableBaseBehaviorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableBaseBehaviorFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableBaseBehaviorFactory
   CollidableBaseBehaviorFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CollidableBaseBehaviorFactory
   RETURN " CollidableBaseBehaviorFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS CollidableBaseBehaviorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CollidableBaseBehaviorFactory()
   RETURN Self

    
METHOD createBehavior_0() CLASS CollidableBaseBehaviorFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



