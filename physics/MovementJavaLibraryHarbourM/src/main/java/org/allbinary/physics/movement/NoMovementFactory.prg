// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS NoMovementFactory INHERIT JObject
   VAR f_movement
   METHOD initFields_NoMovementFactory()
   METHOD jinit_NoMovementFactory_0()
   METHOD getMovmentInstance_0()
ENDCLASS

CREATE CLASS NoMovementFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoMovementFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoMovementFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoMovementFactory_jstatics
    ::f_instance := NoMovementFactory():jinit_NoMovementFactory_0()
   RETURN Self

METHOD initFields_NoMovementFactory() CLASS NoMovementFactory
   NoMovementFactory_jcls()
    ::f_movement := Movement():jinit_Movement_0()
   RETURN Self

METHOD jinit_NoMovementFactory_0() CLASS NoMovementFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NoMovementFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS NoMovementFactory_jstatics
        RETURN NoMovementFactory_jcls():f_instance

    
METHOD getMovmentInstance_0() CLASS NoMovementFactory
        RETURN Self:f_movement



