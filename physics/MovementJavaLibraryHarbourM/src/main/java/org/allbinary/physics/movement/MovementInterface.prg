// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS MovementInterface INHERIT JObject
   METHOD jinit_MovementInterface_0()
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
   METHOD stop_0()
ENDCLASS

CREATE CLASS MovementInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MovementInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MovementInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MovementInterface_jstatics
   RETURN Self

METHOD jinit_MovementInterface_0() CLASS MovementInterface
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS MovementInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL

    
METHOD process_1(l_layer) CLASS MovementInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL

    
METHOD stop_0() CLASS MovementInterface
   Break( JR_AbstractMethod( "stop" ) )
   RETURN NIL



