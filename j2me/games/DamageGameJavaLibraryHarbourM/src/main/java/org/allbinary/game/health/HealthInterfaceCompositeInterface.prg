// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_HealthInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getHealthInterface_0()
ENDCLASS

CREATE CLASS HealthInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS HealthInterfaceCompositeInterface
   RETURN Self

    
METHOD getHealthInterface_0() CLASS HealthInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getHealthInterface" ) )
   RETURN NIL



