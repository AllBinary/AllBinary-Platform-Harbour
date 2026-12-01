// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS BasicVelocityProperties INHERIT JObject
   VAR f_logUtil
   VAR f_velocityXBasicDecimal
   VAR f_velocityYBasicDecimal
   VAR f_velocityZBasicDecimal
   VAR f_axisMathVectorUtil
   VAR f_directionUtil
   METHOD initFields_BasicVelocityProperties()
   METHOD jifaces()
   METHOD jinit_BasicVelocityProperties_0()
   METHOD zero_0()
   METHOD getVelocityXBasicDecimalP_0()
   METHOD getVelocityYBasicDecimalP_0()
   METHOD getVelocityZBasicDecimalP_0()
   METHOD setVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection)
   METHOD setVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection)
   METHOD addVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection)
   METHOD addVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection)
   METHOD setVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle)
   METHOD addVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle)
   METHOD setVelocity_3(l_magnitude, l_angle, l_otherAngle)
   METHOD addVelocity_3(l_magnitude, l_angle, l_otherAngle)
   METHOD setVelocityi_3(l_magnitude, l_angle, l_otherAngle)
   METHOD addVelocityi_3(l_magnitude, l_angle, l_otherAngle)
   METHOD toString_0()
ENDCLASS

CREATE CLASS BasicVelocityProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicVelocityProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicVelocityProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicVelocityProperties_jstatics
   RETURN Self

METHOD initFields_BasicVelocityProperties() CLASS BasicVelocityProperties
   BasicVelocityProperties_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_axisMathVectorUtil := AxisMathVectorUtil_jcls():getInstance_0()
    ::f_directionUtil := DirectionUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicVelocityProperties
   RETURN " BasicVelocityInterface " + ::JObject:jifaces()

    
METHOD jinit_BasicVelocityProperties_0() CLASS BasicVelocityProperties
   ::JObject:jinit_JObject_0()
   ::initFields_BasicVelocityProperties()
        Self:f_velocityXBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( 0 )
        Self:f_velocityYBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( 0 )
        Self:f_velocityZBasicDecimal := BasicDecimal():jinit_BasicDecimal_1( 0 )
   RETURN Self

    
METHOD zero_0() CLASS BasicVelocityProperties
        Self:f_velocityXBasicDecimal:setint_1( 0 )
        Self:f_velocityYBasicDecimal:setint_1( 0 )
        Self:f_velocityZBasicDecimal:setint_1( 0 )
    RETURN NIL

    
METHOD getVelocityXBasicDecimalP_0() CLASS BasicVelocityProperties
        RETURN Self:f_velocityXBasicDecimal

    
METHOD getVelocityYBasicDecimalP_0() CLASS BasicVelocityProperties
        RETURN Self:f_velocityYBasicDecimal

    
METHOD getVelocityZBasicDecimalP_0() CLASS BasicVelocityProperties
        RETURN Self:f_velocityZBasicDecimal

    
METHOD setVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection) CLASS BasicVelocityProperties
   LOCAL l_angle, l_otherAngle
        l_angle := Self:f_directionUtil:getAngle_1( l_direction )
        l_otherAngle := Self:f_directionUtil:getAngle_1( l_otherDirection )
        ::setVelocityWithBigDecimal_3( l_magnitudeBasicDecimal, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD setVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection) CLASS BasicVelocityProperties
   LOCAL l_angle, l_otherAngle
        l_angle := Self:f_directionUtil:getAngle_1( l_direction )
        l_otherAngle := Self:f_directionUtil:getAngle_1( l_otherDirection )
        ::setVelocity_3( l_magnitude, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD addVelocityWithBigDecimalAndDirection_3(l_magnitudeBasicDecimal, l_direction, l_otherDirection) CLASS BasicVelocityProperties
   LOCAL l_angle, l_otherAngle
        l_angle := Self:f_directionUtil:getAngle_1( l_direction )
        l_otherAngle := Self:f_directionUtil:getAngle_1( l_otherDirection )
        ::addVelocityWithBigDecimal_3( l_magnitudeBasicDecimal, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD addVelocityWithDirection_3(l_magnitude, l_direction, l_otherDirection) CLASS BasicVelocityProperties
   LOCAL l_angle, l_otherAngle
        l_angle := Self:f_directionUtil:getAngle_1( l_direction )
        l_otherAngle := Self:f_directionUtil:getAngle_1( l_otherDirection )
        ::addVelocity_3( l_magnitude, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD setVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle) CLASS BasicVelocityProperties
   LOCAL l_magnitude
        l_magnitude := l_magnitudeBasicDecimal:getUnscaled_0()
        ::setVelocity_3( l_magnitude, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD addVelocityWithBigDecimal_3(l_magnitudeBasicDecimal, l_angle, l_otherAngle) CLASS BasicVelocityProperties
   LOCAL l_magnitude
        l_magnitude := l_magnitudeBasicDecimal:getUnscaled_0()
        ::addVelocity_3( l_magnitude, l_angle, l_otherAngle )
    RETURN NIL

    
METHOD setVelocity_3(l_magnitude, l_angle, l_otherAngle) CLASS BasicVelocityProperties
        ::setVelocityi_3( l_magnitude, l_angle:getValue_0(), l_otherAngle:getValue_0() )
    RETURN NIL

    
METHOD addVelocity_3(l_magnitude, l_angle, l_otherAngle) CLASS BasicVelocityProperties
        ::addVelocityi_3( l_magnitude, l_angle:getValue_0(), l_otherAngle:getValue_0() )
    RETURN NIL

    
METHOD setVelocityi_3(l_magnitude, l_angle, l_otherAngle) CLASS BasicVelocityProperties
   LOCAL l_xVector, l_yVector, l_zVector
        l_xVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateX_2( l_magnitude, l_angle ), Self:f_velocityXBasicDecimal:getScaledFactorValue_0() ))
        l_yVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateY_2( l_magnitude, l_angle ), Self:f_velocityYBasicDecimal:getScaledFactorValue_0() ))
        l_zVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateZ_2( l_magnitude, l_otherAngle ), Self:f_velocityZBasicDecimal:getScaledFactorValue_0() ))
        Self:f_velocityXBasicDecimal:setlong_1( l_xVector )
        Self:f_velocityYBasicDecimal:setlong_1( l_yVector )
        Self:f_velocityZBasicDecimal:setlong_1( l_zVector )
    RETURN NIL

    
METHOD addVelocityi_3(l_magnitude, l_angle, l_otherAngle) CLASS BasicVelocityProperties
   LOCAL l_xVector, l_yVector, l_zVector
        l_xVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateX_2( l_magnitude, l_angle ), Self:f_velocityXBasicDecimal:getScaledFactorValue_0() ))
        l_yVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateY_2( l_magnitude, l_angle ), Self:f_velocityYBasicDecimal:getScaledFactorValue_0() ))
        l_zVector := (JR_LDiv( Self:f_axisMathVectorUtil:calculateZ_2( l_magnitude, l_otherAngle ), Self:f_velocityZBasicDecimal:getScaledFactorValue_0() ))
        Self:f_velocityXBasicDecimal:addlong_1( l_xVector )
        Self:f_velocityYBasicDecimal:addlong_1( l_yVector )
        Self:f_velocityZBasicDecimal:addlong_1( l_zVector )
    RETURN NIL

    
METHOD toString_0() CLASS BasicVelocityProperties
   LOCAL l_commonSeps, l_positionStrings, l_stringBuffer, l_stringUtil
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_positionStrings := PositionStrings_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_stringBuffer:append_1( e"Velocity " )
        l_stringBuffer:append_1( l_positionStrings:f_X_LABEL )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_velocityXBasicDecimal ) )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Y_LABEL )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_velocityYBasicDecimal ) )
        l_stringBuffer:append_1( l_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_positionStrings:f_Z_LABEL )
        l_stringBuffer:append_1( l_stringUtil:toString_1( Self:f_velocityZBasicDecimal ) )
        RETURN l_stringBuffer:toString_0()



