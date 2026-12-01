// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS BasicConstantVelocityMovement INHERIT Movement
   VAR f_velocityProperties
   VAR f_speedBasicDecimal
   VAR f_axisMathVectorUtil
   MESSAGE initFields_BasicConstantVelocityMovement METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicConstantVelocityMovement_2 METHOD jm2(l_basicDecimal, l_velocityProperties)
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
   METHOD toString_0()
   METHOD stop_0()
   METHOD getVelocityProperties_0()
   METHOD setVelocityProperties_1(l_velocityProperties)
   METHOD setSpeedBasicDecimal_1(l_speedBasicDecimal)
   METHOD getSpeedBasicDecimal_0()
ENDCLASS

CREATE CLASS BasicConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS BasicConstantVelocityMovement
   BasicConstantVelocityMovement_jcls()
    ::f_speedBasicDecimal := BasicDecimal_jcls():f_ZERO_BIGDECIMAL
    ::f_axisMathVectorUtil := AxisMathVectorUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicConstantVelocityMovement
   RETURN " VelocityInterfaceCompositeInterface " + ::Movement:jifaces()

    
METHOD jm2(l_basicDecimal, l_velocityProperties) CLASS BasicConstantVelocityMovement
   ::Movement:jinit_Movement_0()
   ::initFields_BasicConstantVelocityMovement()
        ::setSpeedBasicDecimal_1( l_basicDecimal )
        Self:f_velocityProperties := l_velocityProperties
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS BasicConstantVelocityMovement
   LOCAL l_angleFactory
        Self:f_speedBasicDecimal := l_speedBasicDecimal
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        Self:f_velocityProperties:setVelocityWithBigDecimal_3( l_speedBasicDecimal, l_angleFactory:getAt_1( l_angle ), l_angleFactory:getAt_1( l_otherAngle ) )
    RETURN NIL

    
METHOD moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle) CLASS BasicConstantVelocityMovement
   LOCAL l_scaleFactorValue, l_xVector, l_yVector, l_zVector
        l_scaleFactorValue := Self:f_speedBasicDecimal:getScaledFactorValue_0()
        l_xVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateX_2( l_radius, l_angle ), l_scaleFactorValue )) )
        l_yVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateY_2( l_radius, l_angle ), l_scaleFactorValue )) )
        l_zVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateZ_2( l_radius, l_otherAngle ), l_scaleFactorValue )) )
        l_layer:moveDXYZ_3( l_xVector, l_yVector, l_zVector )
    RETURN NIL

    
METHOD process_1(l_layer) CLASS BasicConstantVelocityMovement
        l_layer:moveDXYZ_3( Self:f_velocityProperties:getVelocityXBasicDecimalP_0():getScaled_0(), Self:f_velocityProperties:getVelocityYBasicDecimalP_0():getScaled_0(), Self:f_velocityProperties:getVelocityZBasicDecimalP_0():getScaled_0() )
    RETURN NIL

    
METHOD toString_0() CLASS BasicConstantVelocityMovement
        RETURN Self:f_velocityProperties:toString_0()

    
METHOD stop_0() CLASS BasicConstantVelocityMovement
        Self:f_velocityProperties:zero_0()
    RETURN NIL

    
METHOD getVelocityProperties_0() CLASS BasicConstantVelocityMovement
        RETURN Self:f_velocityProperties

    
METHOD setVelocityProperties_1(l_velocityProperties) CLASS BasicConstantVelocityMovement
        Self:f_velocityProperties := l_velocityProperties
    RETURN NIL

    
METHOD setSpeedBasicDecimal_1(l_speedBasicDecimal) CLASS BasicConstantVelocityMovement
        Self:f_speedBasicDecimal := l_speedBasicDecimal
    RETURN NIL

    
METHOD getSpeedBasicDecimal_0() CLASS BasicConstantVelocityMovement
        RETURN Self:f_speedBasicDecimal



