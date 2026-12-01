// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS NoBasicConstantVelocityMovement INHERIT BasicConstantVelocityMovement
   MESSAGE initFields_NoBasicConstantVelocityMovement METHOD jm1()
   MESSAGE jinit_NoBasicConstantVelocityMovement_0 METHOD jm2()
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS NoBasicConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoBasicConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoBasicConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoBasicConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS NoBasicConstantVelocityMovement
   NoBasicConstantVelocityMovement_jcls()
   RETURN Self

    
METHOD jm2() CLASS NoBasicConstantVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( BasicDecimal_jcls():f_ZERO_BIGDECIMAL, BasicVelocityProperties():jinit_BasicVelocityProperties_0() )
        ::initFields_NoBasicConstantVelocityMovement()
   RETURN Self

    
METHOD process_1(l_layer) CLASS NoBasicConstantVelocityMovement
    RETURN NIL



