// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS PooledImageArrayRotationAnimationFactory INHERIT JObject
   VAR f_allBinaryImageRotationAnimationInfo
   VAR f_animationBehaviorFactory
   MESSAGE initFields_PooledImageArrayRotat_cb5dc5af2e METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PooledImageArrayRotationAn_cf667896df METHOD jm2(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS PooledImageArrayRotationAnimationFactory_jstatics
   METHOD jclinit()
   MESSAGE createFactory_2 METHOD jm1(l_image, l_animationBehaviorFactory)
   METHOD createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
ENDCLASS

FUNCTION PooledImageArrayRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PooledImageArrayRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PooledImageArrayRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PooledImageArrayRotationAnimationFactory
   PooledImageArrayRotationAnimationFactory_jcls()
    ::f_allBinaryImageRotationAnimationInfo := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
   RETURN Self

METHOD jifaces() CLASS PooledImageArrayRotationAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm1(l_image, l_animationBehaviorFactory) CLASS PooledImageArrayRotationAnimationFactory_jstatics
   LOCAL l_totalAngle, l_angleIncrement
        l_totalAngle := AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE
        l_angleIncrement := (JR_IDiv( l_totalAngle, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() ))
        RETURN PooledImageArrayRotationAnimationFactory():jinit_PooledImageArrayRotationAn_cf667896df( l_image, l_image:getWidth_0(), l_image:getHeight_0(), JR_I32( - ( (hb_bitShift( l_image:getWidth_0(), - hb_bitAnd( 2, 31 ) )) ) ), JR_I32( - ( (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )) ) ), l_angleIncrement, l_animationBehaviorFactory )

    
METHOD createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS PooledImageArrayRotationAnimationFactory_jstatics
   LOCAL l_totalAngle, l_angleIncrement
        l_totalAngle := AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE
        l_angleIncrement := (JR_IDiv( l_totalAngle, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() ))
        RETURN PooledImageArrayRotationAnimationFactory():jinit_PooledImageArrayRotationAn_cf667896df( l_image, l_image:getWidth_0(), l_image:getHeight_0(), l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory )

    
METHOD jm2(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) CLASS PooledImageArrayRotationAnimationFactory
   LOCAL l_totalAngle, l_imageArray
   ::JObject:jinit_JObject_0()
   ::initFields_PooledImageArrayRotat_cb5dc5af2e()
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
        l_totalAngle := AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE
        l_imageArray := ImageToRotationImageArrayUtil_jcls():getInstance_0():generate_3( l_image, l_angleIncrement, l_totalAngle )
        Self:f_allBinaryImageRotationAnimationInfo := ImageArrayRotationAnimationInfo():jinit_ImageArrayRotationAnimationInfo_5( l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy )
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS PooledImageArrayRotationAnimationFactory
        RETURN AdjustedImageArrayRotationAnimation_jcls():createAdjustedImageArrayRotation_4f810c779a( Self:f_allBinaryImageRotationAnimationInfo, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD setInitialScale_1(l_scaleProperties) CLASS PooledImageArrayRotationAnimationFactory
    RETURN NIL



