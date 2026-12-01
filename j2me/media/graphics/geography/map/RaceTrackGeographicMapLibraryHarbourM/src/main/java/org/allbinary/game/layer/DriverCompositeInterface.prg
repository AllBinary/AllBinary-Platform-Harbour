// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS DriverCompositeInterface INHERIT JObject
   METHOD jinit_DriverCompositeInterface_0()
   METHOD getDriver_0()
ENDCLASS

CREATE CLASS DriverCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DriverCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DriverCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DriverCompositeInterface_jstatics
   RETURN Self

METHOD jinit_DriverCompositeInterface_0() CLASS DriverCompositeInterface
   RETURN Self

    
METHOD getDriver_0() CLASS DriverCompositeInterface
   Break( JR_AbstractMethod( "getDriver" ) )
   RETURN NIL



