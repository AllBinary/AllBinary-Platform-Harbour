// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS PreciseConstantVelocityMovement INHERIT BasicConstantVelocityMovement
   VAR f_accumulatedX INIT 0
   VAR f_accumulatedY INIT 0
   VAR f_accumulatedZ INIT 0
   VAR f_factorValue INIT 0
   MESSAGE initFields_PreciseConstantVelocityMovement METHOD jm1()
   MESSAGE jinit_PreciseConstantVelocityMovement_2 METHOD jm2(l_basicDecimal, l_velocityProperties)
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
ENDCLASS

CREATE CLASS PreciseConstantVelocityMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PreciseConstantVelocityMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PreciseConstantVelocityMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PreciseConstantVelocityMovement_jstatics
   RETURN Self

METHOD jm1() CLASS PreciseConstantVelocityMovement
   PreciseConstantVelocityMovement_jcls()
    ::f_factorValue := ScaleFactorFactory_jcls():getInstance_0():f_DEFAULT_SCALE_VALUE
   RETURN Self

    
METHOD jm2(l_basicDecimal, l_velocityProperties) CLASS PreciseConstantVelocityMovement
        ::BasicConstantVelocityMovement:jinit_BasicConstantVelocityMovement_2( l_basicDecimal, l_velocityProperties )
        ::initFields_PreciseConstantVelocityMovement()
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS PreciseConstantVelocityMovement
    RETURN NIL

    
METHOD process_1(l_layer) CLASS PreciseConstantVelocityMovement
   LOCAL l_mathUtil, l_velocityProperties
        l_mathUtil := MathUtil_jcls():getInstance_0()
        l_velocityProperties := ::getVelocityProperties_0()
        Self:f_accumulatedX := JR_I32( (JR_I64( Self:f_accumulatedX + l_velocityProperties:getVelocityXBasicDecimalP_0():getUnscaled_0() )) )
        Self:f_accumulatedY := JR_I32( (JR_I64( Self:f_accumulatedY + l_velocityProperties:getVelocityYBasicDecimalP_0():getUnscaled_0() )) )
        Self:f_accumulatedZ := JR_I32( (JR_I64( Self:f_accumulatedZ + l_velocityProperties:getVelocityZBasicDecimalP_0():getUnscaled_0() )) )
        l_layer:moveDXYZ_3( JR_IDiv( Self:f_accumulatedX, Self:f_factorValue ), JR_IDiv( Self:f_accumulatedY, Self:f_factorValue ), JR_IDiv( Self:f_accumulatedZ, Self:f_factorValue ) )
        IF ( l_mathUtil:abs_1( Self:f_accumulatedX ) > Self:f_factorValue )
            Self:f_accumulatedX := 0
        ENDIF
        IF ( l_mathUtil:abs_1( Self:f_accumulatedY ) > Self:f_factorValue )
            Self:f_accumulatedY := 0
        ENDIF
        IF ( l_mathUtil:abs_1( Self:f_accumulatedZ ) > Self:f_factorValue )
            Self:f_accumulatedZ := 0
        ENDIF
    RETURN NIL



