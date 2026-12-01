// Generated Code Do Not Modify
// package org.allbinary.game.ag.life
#include "hbclass.ch"

CREATE CLASS LifeInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_LifeInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getLifeInterface_0()
ENDCLASS

CREATE CLASS LifeInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS LifeInterfaceCompositeInterface
   RETURN Self

    
METHOD getLifeInterface_0() CLASS LifeInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getLifeInterface" ) )
   RETURN NIL



