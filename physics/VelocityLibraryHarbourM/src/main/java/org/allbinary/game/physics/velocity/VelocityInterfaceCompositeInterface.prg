// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS VelocityInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_VelocityInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getVelocityProperties_0()
ENDCLASS

CREATE CLASS VelocityInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VelocityInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VelocityInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VelocityInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS VelocityInterfaceCompositeInterface
   RETURN Self

    
METHOD getVelocityProperties_0() CLASS VelocityInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getVelocityProperties" ) )
   RETURN NIL



