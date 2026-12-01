// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS BasicGravityConstantVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_gravityUtil
   MESSAGE initFields_BasicGravityConstantV_8180000701 METHOD jm1()
   MESSAGE jinit_BasicGravityConstantVelocityMovement_1 METHOD jm2(l_speedBasicDecimal)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS BasicGravityConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGravityConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGravityConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGravityConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGravityConstantVelocityMovement
   BasicGravityConstantVelocityMovement_jcls()
    ::f_gravityUtil := GravityUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_speedBasicDecimal) CLASS BasicGravityConstantVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_speedBasicDecimal, VelocityProperties():jinit_VelocityProperties_2( JR_I32( l_speedBasicDecimal:getUnscaled_0() ), JR_I32( l_speedBasicDecimal:getUnscaled_0() ) ) )
        ::initFields_BasicGravityConstantV_8180000701()
   RETURN Self

    
METHOD process_1(l_layer) CLASS BasicGravityConstantVelocityMovement
        ::BasicConstantVelocityMovement:process_1( l_layer )
        Self:f_gravityUtil:process_2( ::getVelocityProperties_0(), Self:f_gravityUtil:f_GAME_GRAVITY_VELOCITY )
    RETURN NIL



