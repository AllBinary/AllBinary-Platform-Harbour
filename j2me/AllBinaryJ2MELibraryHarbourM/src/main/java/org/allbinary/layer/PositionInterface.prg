// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS PositionInterface INHERIT JObject
   METHOD jinit_PositionInterface_0()
   METHOD setPosition_3(l_x, l_y, l_z)
ENDCLASS

CREATE CLASS PositionInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PositionInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PositionInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PositionInterface_jstatics
   RETURN Self

METHOD jinit_PositionInterface_0() CLASS PositionInterface
   RETURN Self

    
METHOD setPosition_3(l_x, l_y, l_z) CLASS PositionInterface
   Break( JR_AbstractMethod( "setPosition" ) )
   RETURN NIL



