// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS VelocityProperties INHERIT BasicVelocityProperties
   VAR f_maxForwardVelocity INIT 0
   VAR f_maxReverseVelocity INIT 0
   METHOD initFields_VelocityProperties()
   METHOD jifaces()
   METHOD jinit_VelocityProperties_2(l_maxForwardVelocity, l_maxReverseVelocity)
   METHOD getMaxForwardVelocity_0()
   METHOD setMaxForwardVelocity_1(l_maxForwardVelocity)
   METHOD getMaxReverseVelocity_0()
   METHOD setMaxReverseVelocity_1(l_maxReverseVelocity)
   METHOD limitMaxXYForwardVelocity_0()
   METHOD limitMaxXYReverseVelocity_0()
   METHOD limitMaxYForwardVelocity_0()
   METHOD limitMaxYReverseVelocity_0()
   METHOD limitMaxXForwardVelocity_0()
   METHOD limitMaxXReverseVelocity_0()
   METHOD isOverXYMaxForwardVelocity_0()
   METHOD isOverXYMaxReverseVelocity_0()
   METHOD limitXYToForwardAndReverseMaxVelocity_0()
   METHOD limitMaxXYVelocity_1(l_maxVelocity)
   METHOD limitMaxPositiveYVelocity_1(l_maxVelocity)
   METHOD limitMaxNegativeYVelocity_1(l_maxVelocity)
   METHOD limitMaxYVelocity_1(l_maxVelocity)
   METHOD limitMaxXVelocity_1(l_maxVelocity)
   METHOD isOverXYMaxVelocity_1(l_maxVelocity)
   METHOD setVelocityi_3(l_magnitude, l_angle, l_otherAngle)
   METHOD addVelocityi_3(l_magnitude, l_angle, l_otherAngle)
ENDCLASS

CREATE CLASS VelocityProperties_jstatics
   VAR f_NULL_VELOCITY_PROPERTIES
   METHOD jclinit()
ENDCLASS

FUNCTION VelocityProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VelocityProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VelocityProperties_jstatics
    ::f_NULL_VELOCITY_PROPERTIES := VelocityProperties():jinit_VelocityProperties_2( 0, 0 )
   RETURN Self

METHOD initFields_VelocityProperties() CLASS VelocityProperties
   VelocityProperties_jcls()
   RETURN Self

METHOD jifaces() CLASS VelocityProperties
   RETURN " VelocityInterface " + ::BasicVelocityProperties:jifaces()

    
METHOD jinit_VelocityProperties_2(l_maxForwardVelocity, l_maxReverseVelocity) CLASS VelocityProperties
   ::BasicVelocityProperties:jinit_BasicVelocityProperties_0()
   ::initFields_VelocityProperties()
        ::setMaxForwardVelocity_1( l_maxForwardVelocity )
        ::setMaxReverseVelocity_1( l_maxReverseVelocity )
   RETURN Self

    
METHOD getMaxForwardVelocity_0() CLASS VelocityProperties
        RETURN Self:f_maxForwardVelocity

    
METHOD setMaxForwardVelocity_1(l_maxForwardVelocity) CLASS VelocityProperties
        Self:f_maxForwardVelocity := l_maxForwardVelocity
    RETURN NIL

    
METHOD getMaxReverseVelocity_0() CLASS VelocityProperties
        RETURN Self:f_maxReverseVelocity

    
METHOD setMaxReverseVelocity_1(l_maxReverseVelocity) CLASS VelocityProperties
        Self:f_maxReverseVelocity := l_maxReverseVelocity
    RETURN NIL

    
METHOD limitMaxXYForwardVelocity_0() CLASS VelocityProperties
        ::limitMaxXYVelocity_1( ::getMaxForwardVelocity_0() )
    RETURN NIL

    
METHOD limitMaxXYReverseVelocity_0() CLASS VelocityProperties
        ::limitMaxXYVelocity_1( ::getMaxReverseVelocity_0() )
    RETURN NIL

    
METHOD limitMaxYForwardVelocity_0() CLASS VelocityProperties
        ::limitMaxYVelocity_1( ::getMaxForwardVelocity_0() )
    RETURN NIL

    
METHOD limitMaxYReverseVelocity_0() CLASS VelocityProperties
        ::limitMaxYVelocity_1( ::getMaxReverseVelocity_0() )
    RETURN NIL

    
METHOD limitMaxXForwardVelocity_0() CLASS VelocityProperties
        ::limitMaxXVelocity_1( ::getMaxForwardVelocity_0() )
    RETURN NIL

    
METHOD limitMaxXReverseVelocity_0() CLASS VelocityProperties
        ::limitMaxXVelocity_1( ::getMaxReverseVelocity_0() )
    RETURN NIL

    
METHOD isOverXYMaxForwardVelocity_0() CLASS VelocityProperties
        RETURN ::isOverXYMaxVelocity_1( ::getMaxForwardVelocity_0() )

    
METHOD isOverXYMaxReverseVelocity_0() CLASS VelocityProperties
        RETURN ::isOverXYMaxVelocity_1( ::getMaxReverseVelocity_0() )

    
METHOD limitXYToForwardAndReverseMaxVelocity_0() CLASS VelocityProperties
        ::limitMaxXYForwardVelocity_0()
        ::limitMaxXYReverseVelocity_0()
    RETURN NIL

    
METHOD limitMaxXYVelocity_1(l_maxVelocity) CLASS VelocityProperties
        ::limitMaxXVelocity_1( l_maxVelocity )
        ::limitMaxYVelocity_1( l_maxVelocity )
    RETURN NIL

    
METHOD limitMaxPositiveYVelocity_1(l_maxVelocity) CLASS VelocityProperties
        IF ( Self:f_velocityYBasicDecimal:getUnscaled_0() > l_maxVelocity )
            Self:f_velocityYBasicDecimal:setint_1( l_maxVelocity )
        ENDIF
    RETURN NIL

    
METHOD limitMaxNegativeYVelocity_1(l_maxVelocity) CLASS VelocityProperties
        IF ( Self:f_velocityYBasicDecimal:getUnscaled_0() < JR_I32( - ( l_maxVelocity ) ) )
            Self:f_velocityYBasicDecimal:setint_1( JR_I32( - ( l_maxVelocity ) ) )
        ENDIF
    RETURN NIL

    
METHOD limitMaxYVelocity_1(l_maxVelocity) CLASS VelocityProperties
        ::limitMaxPositiveYVelocity_1( l_maxVelocity )
        ::limitMaxNegativeYVelocity_1( l_maxVelocity )
    RETURN NIL

    
METHOD limitMaxXVelocity_1(l_maxVelocity) CLASS VelocityProperties
        IF ( Self:f_velocityXBasicDecimal:getUnscaled_0() > l_maxVelocity )
            Self:f_velocityXBasicDecimal:setint_1( l_maxVelocity )
        ENDIF
        IF ( Self:f_velocityXBasicDecimal:getUnscaled_0() < JR_I32( - ( l_maxVelocity ) ) )
            Self:f_velocityXBasicDecimal:setint_1( JR_I32( - ( l_maxVelocity ) ) )
        ENDIF
    RETURN NIL

    
METHOD isOverXYMaxVelocity_1(l_maxVelocity) CLASS VelocityProperties
        IF ( Self:f_velocityXBasicDecimal:getUnscaled_0() > l_maxVelocity )
            RETURN .T.
        ENDIF
        IF ( Self:f_velocityXBasicDecimal:getUnscaled_0() < JR_I32( - ( l_maxVelocity ) ) )
            RETURN .T.
        ENDIF
        IF ( Self:f_velocityYBasicDecimal:getUnscaled_0() > l_maxVelocity )
            RETURN .T.
        ENDIF
        IF ( Self:f_velocityYBasicDecimal:getUnscaled_0() < JR_I32( - ( l_maxVelocity ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD setVelocityi_3(l_magnitude, l_angle, l_otherAngle) CLASS VelocityProperties
        ::BasicVelocityProperties:setVelocityi_3( l_magnitude, l_angle, l_otherAngle )
        ::limitXYToForwardAndReverseMaxVelocity_0()
    RETURN NIL

    
METHOD addVelocityi_3(l_magnitude, l_angle, l_otherAngle) CLASS VelocityProperties
        ::BasicVelocityProperties:addVelocityi_3( l_magnitude, l_angle, l_otherAngle )
        ::limitXYToForwardAndReverseMaxVelocity_0()
    RETURN NIL



