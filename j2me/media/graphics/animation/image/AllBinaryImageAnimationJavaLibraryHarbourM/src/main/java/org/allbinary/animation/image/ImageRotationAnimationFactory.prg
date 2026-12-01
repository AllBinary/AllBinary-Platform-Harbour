// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_angleIncrement INIT 0
   MESSAGE initFields_ImageRotationAnimationFactory METHOD jm1()
   MESSAGE jinit_ImageRotationAnimationFactory_7 METHOD jm2(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD getAngleIncrementP_0()
ENDCLASS

CREATE CLASS ImageRotationAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ImageRotationAnimationFactory
   ImageRotationAnimationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) CLASS ImageRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_ImageRotationAnimationFactory()
        Self:f_angleIncrement := l_angleIncrement
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS ImageRotationAnimationFactory
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AdjustedImageBaseRotationAnimation():jinit_AdjustedImageBaseRotationAnimation_6( ::getImage_0(), AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN ImageBaseRotationAnimation():jinit_ImageBaseRotationAnimation_4( ::getImage_0(), AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getAngleIncrementP_0() CLASS ImageRotationAnimationFactory
        RETURN Self:f_angleIncrement



