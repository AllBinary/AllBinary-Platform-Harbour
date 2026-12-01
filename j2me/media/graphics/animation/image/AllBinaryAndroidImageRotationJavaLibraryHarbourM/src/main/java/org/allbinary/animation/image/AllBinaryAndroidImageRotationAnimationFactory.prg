// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryAndroidImageRotationAni_1970e7690d INHERIT BaseImageAnimationFactory
   VAR f_angleIncrement INIT 0
   VAR f_resizeCanvasForRotation INIT .F.
   MESSAGE initFields_AllBinaryAndroidImage_918ef347e1 METHOD jm1()
   METHOD init_2(l_dx, l_dy)
   MESSAGE jinit_AllBinaryAndroidImageRotat_69d536b37f METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
   METHOD getCanvasImage_0()
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
   METHOD jclinit()
   MESSAGE createFactory_4 METHOD jm1(l_image, l_width, l_height, l_animationBehaviorFactory)
   MESSAGE createFactoryA_5 METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory)
   MESSAGE createFactoryU_2 METHOD jm3(l_image, l_animationBehaviorFactory)
   MESSAGE createFactoryDXYU_4 METHOD jm4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   MESSAGE createFactoryADXY_8 METHOD jm5(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
ENDCLASS

FUNCTION AllBinaryAndroidImageRotationAni_1970e7690d_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryAndroidImageRotationAni_1970e7690d_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryAndroidImageRotationAni_1970e7690d
   AllBinaryAndroidImageRotationAni_1970e7690d_jcls()
   RETURN Self

    
METHOD jm1(l_image, l_width, l_height, l_animationBehaviorFactory) CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
        RETURN AllBinaryAndroidImageRotationAni_1970e7690d():jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_width, l_height, JR_I16( (JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() )) ), l_animationBehaviorFactory, .F. )

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
        RETURN AllBinaryAndroidImageRotationAni_1970e7690d():jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, .F. )

    
METHOD jm3(l_image, l_animationBehaviorFactory) CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
   LOCAL l_androidImageRotationAnimationFactory
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAni_1970e7690d():jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_image:getWidth_0(), l_image:getHeight_0(), JR_I16( (JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() )) ), l_animationBehaviorFactory, .F. )
        l_androidImageRotationAnimationFactory:init_2( JR_I32( - ( (hb_bitShift( l_image:getWidth_0(), - hb_bitAnd( 2, 31 ) )) ) ), JR_I32( - ( (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )) ) ) )
        RETURN l_androidImageRotationAnimationFactory

    
METHOD jm4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
   LOCAL l_androidImageRotationAnimationFactory
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAni_1970e7690d():jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_image:getWidth_0(), l_image:getHeight_0(), JR_I16( (JR_IDiv( AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, GameConfigurationCentral_jcls():getInstance_0():getGameControlFidelity_0() )) ), l_animationBehaviorFactory, .F. )
        l_androidImageRotationAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_androidImageRotationAnimationFactory

    
METHOD jm5(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) CLASS AllBinaryAndroidImageRotationAni_1970e7690d_jstatics
   LOCAL l_androidImageRotationAnimationFactory
        l_androidImageRotationAnimationFactory := AllBinaryAndroidImageRotationAni_1970e7690d():jinit_AllBinaryAndroidImageRotat_69d536b37f( l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation )
        l_androidImageRotationAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_androidImageRotationAnimationFactory

    
METHOD init_2(l_dx, l_dy) CLASS AllBinaryAndroidImageRotationAni_1970e7690d
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
        Self:f_animationFactoryInitializationVisitor:f_originalDx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_originalDy := l_dy
    RETURN NIL

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) CLASS AllBinaryAndroidImageRotationAni_1970e7690d
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_AllBinaryAndroidImage_918ef347e1()
        Self:f_angleIncrement := l_angleIncrement
        Self:f_resizeCanvasForRotation := l_resizeCanvasForRotation
   RETURN Self

    
METHOD getCanvasImage_0() CLASS AllBinaryAndroidImageRotationAni_1970e7690d
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF ( Self:f_resizeCanvasForRotation .AND. ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) ) )
            RETURN ImageCopyUtil_jcls():getInstance_0():createImageScale_3( ::getImage_0(), JR_F32( 1.44 ), .F. )
        ELSE
            RETURN ::getImage_0()
        ENDIF
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryAndroidImageRotationAni_1970e7690d
   LOCAL l_canvasImage, l_scaledImage, l_copyOfScaledImage
        l_canvasImage := ::getCanvasImage_0()
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( l_canvasImage, Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_copyOfScaledImage := ImageCopyUtil_jcls():getInstance_0():createImage_1( l_scaledImage )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AllBinaryAdjustedAndroidImageRot_5afb10f06f():jinit_AllBinaryAdjustedAndroidIm_bf8abb0dcc( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, ::f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN AllBinaryFlickerAndroidImageRota_55e62387ff():jinit_AllBinaryFlickerAndroidIma_5debe6ddf0( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL



