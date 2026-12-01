// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS Movement INHERIT JObject
   METHOD initFields_Movement()
   METHOD jifaces()
   METHOD jinit_Movement_0()
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
   METHOD stop_0()
ENDCLASS

CREATE CLASS Movement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Movement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Movement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Movement_jstatics
   RETURN Self

METHOD initFields_Movement() CLASS Movement
   Movement_jcls()
   RETURN Self

METHOD jifaces() CLASS Movement
   RETURN " MovementInterface " + ::JObject:jifaces()

    
METHOD jinit_Movement_0() CLASS Movement
   ::JObject:jinit_JObject_0()
   ::initFields_Movement()
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS Movement
    RETURN NIL

    
METHOD process_1(l_layer) CLASS Movement
    RETURN NIL

    
METHOD stop_0() CLASS Movement
    RETURN NIL



