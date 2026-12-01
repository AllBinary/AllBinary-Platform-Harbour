// Generated Code Do Not Modify
// package org.allbinary.game.physics.acceleration
#include "hbclass.ch"

CREATE CLASS AccelerateableInterface INHERIT JObject
   METHOD jinit_AccelerateableInterface_0()
   METHOD accelerate_1(l_accelerate)
ENDCLASS

CREATE CLASS AccelerateableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AccelerateableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AccelerateableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AccelerateableInterface_jstatics
   RETURN Self

METHOD jinit_AccelerateableInterface_0() CLASS AccelerateableInterface
   RETURN Self

    
METHOD accelerate_1(l_accelerate) CLASS AccelerateableInterface
   Break( JR_AbstractMethod( "accelerate" ) )
   RETURN NIL



