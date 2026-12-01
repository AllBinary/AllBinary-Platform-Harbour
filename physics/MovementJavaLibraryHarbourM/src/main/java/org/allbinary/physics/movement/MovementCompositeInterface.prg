// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS MovementCompositeInterface INHERIT JObject
   METHOD jinit_MovementCompositeInterface_0()
   METHOD getMovement_0()
ENDCLASS

CREATE CLASS MovementCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MovementCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MovementCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MovementCompositeInterface_jstatics
   RETURN Self

METHOD jinit_MovementCompositeInterface_0() CLASS MovementCompositeInterface
   RETURN Self

    
METHOD getMovement_0() CLASS MovementCompositeInterface
   Break( JR_AbstractMethod( "getMovement" ) )
   RETURN NIL



