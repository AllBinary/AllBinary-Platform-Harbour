// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryJ2SEImageRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_angleIncrementP INIT 0
   VAR f_resizeCanvasForRotation INIT .F.
   MESSAGE initFields_AllBinaryJ2SEImageRot_d891f73854 METHOD jm1()
   MESSAGE jinit_AllBinaryJ2SEImageRotation_d503ae7444 METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
   METHOD getCanvasImage_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getAngleIncrement_0()
ENDCLASS

CREATE CLASS AllBinaryJ2SEImageRotationAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createDXY_8(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation)
ENDCLASS

FUNCTION AllBinaryJ2SEImageRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryJ2SEImageRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryJ2SEImageRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryJ2SEImageRotationAnimationFactory
   AllBinaryJ2SEImageRotationAnimationFactory_jcls()
   RETURN Self

    
METHOD createDXY_8(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) CLASS AllBinaryJ2SEImageRotationAnimationFactory_jstatics
   LOCAL l_imageRotationAnimationFactory
        l_imageRotationAnimationFactory := AllBinaryJ2SEImageRotationAnimationFactory():jinit_AllBinaryJ2SEImageRotation_d503ae7444( l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation )
        l_imageRotationAnimationFactory:f_animationFactoryInitializationVisitor:f_dx := l_dx
        l_imageRotationAnimationFactory:f_animationFactoryInitializationVisitor:f_dy := l_dy
        l_imageRotationAnimationFactory:f_animationFactoryInitializationVisitor:f_originalDx := l_dx
        l_imageRotationAnimationFactory:f_animationFactoryInitializationVisitor:f_originalDy := l_dy
        RETURN l_imageRotationAnimationFactory

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation) CLASS AllBinaryJ2SEImageRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_AllBinaryJ2SEImageRot_d891f73854()
        Self:f_angleIncrementP := l_angleIncrement
        Self:f_resizeCanvasForRotation := l_resizeCanvasForRotation
   RETURN Self

    
METHOD getCanvasImage_0() CLASS AllBinaryJ2SEImageRotationAnimationFactory
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF ( Self:f_resizeCanvasForRotation .AND. ( ! l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL ) ) )
            RETURN ImageCopyUtil_jcls():getInstance_0():createImageScale_3( ::getImage_0(), JR_F32( 1.44 ), .F. )
        ELSE
            RETURN ::getImage_0()
        ENDIF
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryJ2SEImageRotationAnimationFactory
   LOCAL l_imageCopyUtil, l_canvasImage, l_scaledImage, l_openGLUtil, l_copyOfScaledImage
        l_imageCopyUtil := ImageCopyUtil_jcls():getInstance_0()
        l_canvasImage := ::getCanvasImage_0()
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( l_canvasImage, Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_openGLUtil := OpenGLUtil_jcls():getInstance_0()
        l_scaledImage := l_openGLUtil:addImage_1( l_scaledImage )
        l_copyOfScaledImage := l_imageCopyUtil:createImageForRotation_1( l_scaledImage )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AllBinaryAdjustedJ2SEImageRotationAnimation():jinit_AllBinaryAdjustedJ2SEImage_812e3c1283( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( Self:f_angleIncrementP ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN AllBinaryJ2SEImageRotationAnimation():jinit_AllBinaryJ2SEImageRotationAnimation_5( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( Self:f_angleIncrementP ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getAngleIncrement_0() CLASS AllBinaryJ2SEImageRotationAnimationFactory
        RETURN Self:f_angleIncrementP



