// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS VelocityBehaviorBase INHERIT JObject
   METHOD initFields_VelocityBehaviorBase()
   METHOD jinit_VelocityBehaviorBase_0()
   METHOD reduce_3(l_velocityProperties, l_nominator, l_denominator)
   METHOD reduceX_3(l_velocityProperties, l_nominator, l_denominator)
   METHOD reduceY_3(l_velocityProperties, l_nominator, l_denominator)
ENDCLASS

CREATE CLASS VelocityBehaviorBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VelocityBehaviorBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VelocityBehaviorBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VelocityBehaviorBase_jstatics
   RETURN Self

METHOD initFields_VelocityBehaviorBase() CLASS VelocityBehaviorBase
   VelocityBehaviorBase_jcls()
   RETURN Self

METHOD jinit_VelocityBehaviorBase_0() CLASS VelocityBehaviorBase
   ::JObject:jinit_JObject_0()
   ::initFields_VelocityBehaviorBase()
   RETURN Self

    
METHOD reduce_3(l_velocityProperties, l_nominator, l_denominator) CLASS VelocityBehaviorBase
    RETURN NIL

    
METHOD reduceX_3(l_velocityProperties, l_nominator, l_denominator) CLASS VelocityBehaviorBase
    RETURN NIL

    
METHOD reduceY_3(l_velocityProperties, l_nominator, l_denominator) CLASS VelocityBehaviorBase
    RETURN NIL



