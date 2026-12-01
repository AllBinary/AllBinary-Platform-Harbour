// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS CustomGravityConstantVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_customGravity INIT 0
   VAR f_gravityUtil
   MESSAGE initFields_CustomGravityConstant_ffe9671d1c METHOD jm1()
   MESSAGE jinit_CustomGravityConstantVeloc_dd4cb83cf6 METHOD jm2(l_speedBasicDecimal, l_customGravity)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS CustomGravityConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomGravityConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomGravityConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomGravityConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS CustomGravityConstantVelocityMovement
   CustomGravityConstantVelocityMovement_jcls()
    ::f_gravityUtil := GravityUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_speedBasicDecimal, l_customGravity) CLASS CustomGravityConstantVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_speedBasicDecimal, VelocityProperties():jinit_VelocityProperties_2( JR_I32( l_speedBasicDecimal:getUnscaled_0() ), JR_I32( l_speedBasicDecimal:getUnscaled_0() ) ) )
        ::initFields_CustomGravityConstant_ffe9671d1c()
        Self:f_customGravity := l_customGravity
   RETURN Self

    
METHOD process_1(l_layer) CLASS CustomGravityConstantVelocityMovement
   LOCAL l_velocityProperties
        ::BasicConstantVelocityMovement:process_1( l_layer )
        Self:f_gravityUtil:process_2( ::getVelocityProperties_0(), Self:f_customGravity )
        l_velocityProperties := ::getVelocityProperties_0()
        l_velocityProperties:limitMaxYForwardVelocity_0()
    RETURN NIL



