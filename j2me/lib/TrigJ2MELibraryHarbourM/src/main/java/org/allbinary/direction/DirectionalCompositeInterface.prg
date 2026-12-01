// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS DirectionalCompositeInterface INHERIT JObject
   MESSAGE jinit_DirectionalCompositeInterface_0 METHOD jm1()
   METHOD getDirectionalInterface_0()
ENDCLASS

CREATE CLASS DirectionalCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectionalCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionalCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionalCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS DirectionalCompositeInterface
   RETURN Self

    
METHOD getDirectionalInterface_0() CLASS DirectionalCompositeInterface
   Break( JR_AbstractMethod( "getDirectionalInterface" ) )
   RETURN NIL



