// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS VectorToImageArrayRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_imageArray
   VAR f_angleIncrement INIT 0
   MESSAGE initFields_VectorToImageArrayRot_8df9a60791 METHOD jm1()
   MESSAGE jinit_VectorToImageArrayRotation_cf3ae6683e METHOD jm2(l_vectorInfo, l_basicColor, l_animationBehaviorFactory)
   METHOD init_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getAngleIncrement_0()
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS VectorToImageArrayRotationAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VectorToImageArrayRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VectorToImageArrayRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VectorToImageArrayRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS VectorToImageArrayRotationAnimationFactory
   VectorToImageArrayRotationAnimationFactory_jcls()
    ::f_imageArray := NullImage_jcls():f_NULL_IMAGE_ARRAY
   RETURN Self

    
METHOD jm2(l_vectorInfo, l_basicColor, l_animationBehaviorFactory) CLASS VectorToImageArrayRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( AnimationFrameToImageUtil_jcls():getInstance_0():getInstanceTranslate_3( l_vectorInfo:getWidth_0(), l_vectorInfo:getHeight_0(), VectorAnimation_jcls():createVectorAnimation_3( l_vectorInfo:getPoints_0(), l_basicColor, l_animationBehaviorFactory:getOrCreateInstance_0() ) ), PrimitiveIntUtil_jcls():getArrayInstance_0(), 0, 0, 0, 0, l_animationBehaviorFactory )
        ::initFields_VectorToImageArrayRot_8df9a60791()
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS VectorToImageArrayRotationAnimationFactory
   LOCAL l_angleFactory
        l_angleFactory := AngleFactory_jcls():getInstance_0()
        Self:f_angleIncrement := JR_IDiv( l_angleFactory:f_TOTAL_ANGLE, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() )
        Self:f_imageArray := ImageToRotationImageArrayUtil_jcls():getInstance_0():generate_3( ::getImage_0(), ::getAngleIncrement_0(), l_angleFactory:f_TOTAL_ANGLE )
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS VectorToImageArrayRotationAnimationFactory
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            RETURN AdjustedImageArrayRotationAnimation():jinit_AdjustedImageArrayRotationAnimation_6( Self:f_imageArray, AngleInfo_jcls():getInstance_1( JR_I16( ::getAngleIncrement_0() ) ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN AdjustedImageArrayRotationAnimation_jcls():createAnimation_4( Self:f_imageArray, AngleInfo_jcls():getInstance_1( JR_I16( Self:f_angleIncrement ) ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getAngleIncrement_0() CLASS VectorToImageArrayRotationAnimationFactory
        RETURN Self:f_angleIncrement

    
METHOD setInitialScale_1(l_scaleProperties) CLASS VectorToImageArrayRotationAnimationFactory
    RETURN NIL



