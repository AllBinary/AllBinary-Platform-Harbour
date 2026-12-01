// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS SimpleGravityVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_gravityUtil
   MESSAGE initFields_SimpleGravityVelocityMovement METHOD jm1()
   MESSAGE jinit_SimpleGravityVelocityMovement_1 METHOD jm2(l_speedBasicDecimal)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS SimpleGravityVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleGravityVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleGravityVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleGravityVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS SimpleGravityVelocityMovement
   SimpleGravityVelocityMovement_jcls()
    ::f_gravityUtil := GravityUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_speedBasicDecimal) CLASS SimpleGravityVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_speedBasicDecimal, VelocityProperties():jinit_VelocityProperties_2( JR_I32( l_speedBasicDecimal:getUnscaled_0() ), JR_I32( l_speedBasicDecimal:getUnscaled_0() ) ) )
        ::initFields_SimpleGravityVelocityMovement()
   RETURN Self

    
METHOD process_1(l_layer) CLASS SimpleGravityVelocityMovement
        Self:f_gravityUtil:process_2( ::getVelocityProperties_0(), Self:f_gravityUtil:f_GAME_GRAVITY_VELOCITY )
        ::BasicConstantVelocityMovement:process_1( l_layer )
    RETURN NIL



