// Generated Code Do Not Modify
// package org.allbinary.game.collision
#include "hbclass.ch"

CREATE CLASS CollidableInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_CollidableInterfaceComposi_ae00504a71 METHOD jm1()
   METHOD getCollidableInferface_0()
ENDCLASS

CREATE CLASS CollidableInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CollidableInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CollidableInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CollidableInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CollidableInterfaceCompositeInterface
   RETURN Self

    
METHOD getCollidableInferface_0() CLASS CollidableInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getCollidableInferface" ) )
   RETURN NIL



