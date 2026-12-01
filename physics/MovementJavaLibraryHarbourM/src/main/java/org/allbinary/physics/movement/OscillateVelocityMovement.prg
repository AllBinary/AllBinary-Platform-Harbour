// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS OscillateVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_oscillateMin INIT 0
   VAR f_oscillateMax INIT 0
   VAR f_oscillate INIT 0
   VAR f_oscillatePositive INIT .F.
   METHOD initFields_OscillateVelocityMovement()
   METHOD jinit_OscillateVelocityMovement_3(l_speedBasicDecimal, l_oscillateMin, l_oscillateMax)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS OscillateVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OscillateVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OscillateVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OscillateVelocityMovement_jstatics
   RETURN Self

METHOD initFields_OscillateVelocityMovement() CLASS OscillateVelocityMovement
   OscillateVelocityMovement_jcls()
   RETURN Self

    
METHOD jinit_OscillateVelocityMovement_3(l_speedBasicDecimal, l_oscillateMin, l_oscillateMax) CLASS OscillateVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_speedBasicDecimal, VelocityProperties():jinit_VelocityProperties_2( JR_I32( l_speedBasicDecimal:getUnscaled_0() ), JR_I32( l_speedBasicDecimal:getUnscaled_0() ) ) )
        ::initFields_OscillateVelocityMovement()
        Self:f_oscillateMin := l_oscillateMin
        Self:f_oscillateMax := l_oscillateMax
   RETURN Self

    
METHOD process_1(l_layer) CLASS OscillateVelocityMovement
        ::BasicConstantVelocityMovement:process_1( l_layer )
        IF ( Self:f_oscillate < Self:f_oscillateMin )
            Self:f_oscillatePositive := .T.
        ELSEIF ( Self:f_oscillate > Self:f_oscillateMax )
            Self:f_oscillatePositive := .F.
        ENDIF
        IF Self:f_oscillatePositive
            Self:f_oscillate++
            ::getVelocityProperties_0():getVelocityXBasicDecimalP_0():addint_1( 2000 )
        ELSE
            Self:f_oscillate--
            ::getVelocityProperties_0():getVelocityXBasicDecimalP_0():subtractint_1( 2000 )
        ENDIF
    RETURN NIL



