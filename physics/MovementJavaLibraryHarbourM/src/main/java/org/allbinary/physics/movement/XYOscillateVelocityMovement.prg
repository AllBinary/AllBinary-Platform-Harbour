// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS XYOscillateVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_oscillateMin INIT 0
   VAR f_oscillateMax INIT 0
   VAR f_oscillate INIT 0
   VAR f_oscillatePositive INIT .F.
   MESSAGE initFields_XYOscillateVelocityMovement METHOD jm1()
   METHOD jinit_XYOscillateVelocityMovement_3(l_speedBasicDecimal, l_oscillateMin, l_oscillateMax)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS XYOscillateVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XYOscillateVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XYOscillateVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XYOscillateVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS XYOscillateVelocityMovement
   XYOscillateVelocityMovement_jcls()
   RETURN Self

    
METHOD jinit_XYOscillateVelocityMovement_3(l_speedBasicDecimal, l_oscillateMin, l_oscillateMax) CLASS XYOscillateVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_speedBasicDecimal, VelocityProperties():jinit_VelocityProperties_2( JR_I32( l_speedBasicDecimal:getUnscaled_0() ), JR_I32( l_speedBasicDecimal:getUnscaled_0() ) ) )
        ::initFields_XYOscillateVelocityMovement()
        Self:f_oscillateMin := l_oscillateMin
        Self:f_oscillateMax := l_oscillateMax
   RETURN Self

    
METHOD process_1(l_layer) CLASS XYOscillateVelocityMovement
        ::BasicConstantVelocityMovement:process_1( l_layer )
        IF ( Self:f_oscillate < Self:f_oscillateMin )
            Self:f_oscillatePositive := .T.
            ::getVelocityProperties_0():getVelocityYBasicDecimalP_0():addint_1( 3000 )
        ELSEIF ( Self:f_oscillate > Self:f_oscillateMax )
            Self:f_oscillatePositive := .F.
            ::getVelocityProperties_0():getVelocityYBasicDecimalP_0():subtractint_1( 3000 )
        ENDIF
        IF Self:f_oscillatePositive
            Self:f_oscillate++
            ::getVelocityProperties_0():getVelocityXBasicDecimalP_0():addint_1( 5000 )
        ELSE
            Self:f_oscillate--
            ::getVelocityProperties_0():getVelocityXBasicDecimalP_0():subtractint_1( 5000 )
        ENDIF
    RETURN NIL



