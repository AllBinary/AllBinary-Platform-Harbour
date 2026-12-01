// Generated Code Do Not Modify
// package org.allbinary.direction
#include "hbclass.ch"

CREATE CLASS DirectionalInterface INHERIT JObject
   METHOD jinit_DirectionalInterface_0()
   METHOD setFrameByDirection_1(l_direction)
   METHOD setFrameToAngle_1(l_angle)
   METHOD adjustFrameToAngle_1(l_newAngle)
   METHOD adjustFrame_1(l_angle)
ENDCLASS

CREATE CLASS DirectionalInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DirectionalInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DirectionalInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DirectionalInterface_jstatics
   RETURN Self

METHOD jinit_DirectionalInterface_0() CLASS DirectionalInterface
   RETURN Self

    
METHOD setFrameByDirection_1(l_direction) CLASS DirectionalInterface
   Break( JR_AbstractMethod( "setFrameByDirection" ) )
   RETURN NIL

    
METHOD setFrameToAngle_1(l_angle) CLASS DirectionalInterface
   Break( JR_AbstractMethod( "setFrameToAngle" ) )
   RETURN NIL

    
METHOD adjustFrameToAngle_1(l_newAngle) CLASS DirectionalInterface
   Break( JR_AbstractMethod( "adjustFrameToAngle" ) )
   RETURN NIL

    
METHOD adjustFrame_1(l_angle) CLASS DirectionalInterface
   Break( JR_AbstractMethod( "adjustFrame" ) )
   RETURN NIL



