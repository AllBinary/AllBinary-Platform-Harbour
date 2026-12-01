// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS RotationAnimationFactory INHERIT JObject
   VAR f_totalAngle INIT 0
   VAR f_angleIncrement INIT 0
   METHOD initFields_RotationAnimationFactory()
   METHOD jifaces()
   METHOD jinit_RotationAnimationFactory_2(l_totalAngle, l_angleIncrement)
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS RotationAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createFactory_0()
ENDCLASS

FUNCTION RotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RotationAnimationFactory_jstatics
   RETURN Self

METHOD initFields_RotationAnimationFactory() CLASS RotationAnimationFactory
   RotationAnimationFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS RotationAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD createFactory_0() CLASS RotationAnimationFactory_jstatics
   LOCAL l_totalAngle
        l_totalAngle := AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE
        RETURN RotationAnimationFactory():jinit_RotationAnimationFactory_2( l_totalAngle, JR_I16( (JR_IDiv( l_totalAngle, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() )) ) )

    
METHOD jinit_RotationAnimationFactory_2(l_totalAngle, l_angleIncrement) CLASS RotationAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RotationAnimationFactory()
        Self:f_totalAngle := l_totalAngle
        Self:f_angleIncrement := l_angleIncrement
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS RotationAnimationFactory
        RETURN NullRotationAnimation_jcls():createTotalAngle_3( AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), Self:f_totalAngle, AnimationBehavior_jcls():getInstance_0() )

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS RotationAnimationFactory
        RETURN NullRotationAnimation_jcls():createTotalAngle_3( AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), Self:f_totalAngle, AnimationBehavior_jcls():getInstance_0() )

    
METHOD setInitialScale_1(l_scaleProperties) CLASS RotationAnimationFactory
    RETURN NIL



