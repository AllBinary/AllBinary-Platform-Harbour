// Generated Code Do Not Modify
// package org.allbinary.physics.movement
#include "hbclass.ch"

CREATE CLASS ConstantVelocityNotifyViewChangeMovement INHERIT Movement
   VAR f_basicVelocityProperties
   VAR f_speedBasicDecimal
   VAR f_axisMathVectorUtil
   MESSAGE initFields_ConstantVelocityNotif_b7044bf71f METHOD jm1()
   MESSAGE jinit_ConstantVelocityNotifyView_6b848ca689 METHOD jm2()
   METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle)
   METHOD moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle)
   METHOD process_1(l_layer)
   METHOD stop_0()
ENDCLASS

CREATE CLASS ConstantVelocityNotifyViewChangeMovement_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ConstantVelocityNotifyViewChangeMovement_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ConstantVelocityNotifyViewChangeMovement_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ConstantVelocityNotifyViewChangeMovement_jstatics
   RETURN Self

METHOD jm1() CLASS ConstantVelocityNotifyViewChangeMovement
   ConstantVelocityNotifyViewChangeMovement_jcls()
    ::f_axisMathVectorUtil := AxisMathVectorUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS ConstantVelocityNotifyViewChangeMovement
   ::Movement:jinit_Movement_0()
   ::initFields_ConstantVelocityNotif_b7044bf71f()
        Self:f_speedBasicDecimal := BasicDecimal_jcls():f_ZERO_BIGDECIMAL
        Self:f_basicVelocityProperties := BasicVelocityProperties():jinit_BasicVelocityProperties_0()
   RETURN Self

    
METHOD init_3(l_speedBasicDecimal, l_angle, l_otherAngle) CLASS ConstantVelocityNotifyViewChangeMovement
   LOCAL l_angleFactory
        Self:f_speedBasicDecimal := l_speedBasicDecimal
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        Self:f_basicVelocityProperties:setVelocityWithBigDecimal_3( l_speedBasicDecimal, l_angleFactory:getAt_1( l_angle ), l_angleFactory:getAt_1( l_otherAngle ) )
    RETURN NIL

    
METHOD moveOutsideRadius_4(l_layer, l_radius, l_angle, l_otherAngle) CLASS ConstantVelocityNotifyViewChangeMovement
   LOCAL l_scaleFactorValue, l_xVector, l_yVector, l_zVector
        l_scaleFactorValue := Self:f_speedBasicDecimal:getScaledFactorValue_0()
        l_xVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateX_2( l_radius, l_angle ), l_scaleFactorValue )) )
        l_yVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateY_2( l_radius, l_angle ), l_scaleFactorValue )) )
        l_zVector := JR_I32( (JR_LDiv( Self:f_axisMathVectorUtil:calculateZ_2( l_radius, l_otherAngle ), l_scaleFactorValue )) )
        l_layer:moveDXYZ_3( l_xVector, l_yVector, l_zVector )
    RETURN NIL

    
METHOD process_1(l_layer) CLASS ConstantVelocityNotifyViewChangeMovement
   LOCAL l_x, l_y, l_z
        l_x := Self:f_basicVelocityProperties:getVelocityXBasicDecimalP_0():getScaled_0()
        l_y := Self:f_basicVelocityProperties:getVelocityYBasicDecimalP_0():getScaled_0()
        l_z := Self:f_basicVelocityProperties:getVelocityZBasicDecimalP_0():getScaled_0()
        l_layer:moveDXYZ_3( l_x, l_y, l_z )
        IF ( ( ( l_x != 0 ) .OR. ( l_y != 0 ) ) .OR. ( l_z != 0 ) )
            l_layer:onViewPositionChangeEvent_0()
        ENDIF
    RETURN NIL

    
METHOD stop_0() CLASS ConstantVelocityNotifyViewChangeMovement
        Self:f_basicVelocityProperties:zero_0()
    RETURN NIL



