// Generated Code Do Not Modify
// package org.allbinary.game.identification
#include "hbclass.ch"

CREATE CLASS GroupInterfaceCompositeInterface INHERIT JObject
   MESSAGE jinit_GroupInterfaceCompositeInterface_0 METHOD jm1()
   METHOD getGroupInterface_0()
ENDCLASS

CREATE CLASS GroupInterfaceCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GroupInterfaceCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupInterfaceCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupInterfaceCompositeInterface_jstatics
   RETURN Self

METHOD jm1() CLASS GroupInterfaceCompositeInterface
   RETURN Self

    
METHOD getGroupInterface_0() CLASS GroupInterfaceCompositeInterface
   Break( JR_AbstractMethod( "getGroupInterface" ) )
   RETURN NIL



