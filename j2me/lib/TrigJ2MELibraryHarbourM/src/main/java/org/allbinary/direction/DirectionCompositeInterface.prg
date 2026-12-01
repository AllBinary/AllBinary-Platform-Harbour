// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS DirectionCompositeInterface INHERIT JObject
   METHOD jinit_DirectionCompositeInterface_0()
   METHOD getDirection_0()
ENDCLASS

CREATE CLASS DirectionCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectionCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionCompositeInterface_jstatics
   RETURN Self

METHOD jinit_DirectionCompositeInterface_0() CLASS DirectionCompositeInterface
   RETURN Self

    
METHOD getDirection_0() CLASS DirectionCompositeInterface
   Break( JR_AbstractMethod( "getDirection" ) )
   RETURN NIL



