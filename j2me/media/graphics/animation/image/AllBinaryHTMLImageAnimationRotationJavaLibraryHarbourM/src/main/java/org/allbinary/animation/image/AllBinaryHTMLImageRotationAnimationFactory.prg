// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AllBinaryHTMLImageRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_angleIncrement INIT 0
   MESSAGE initFields_AllBinaryHTMLImageRot_f833f43bc3 METHOD jm1()
   MESSAGE jinit_AllBinaryHTMLImageRotation_941a7857f2 METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory)
   METHOD init_2(l_dx, l_dy)
   METHOD getInstance_1(l_instanceId)
   METHOD getAngleIncrement_0()
ENDCLASS

CREATE CLASS AllBinaryHTMLImageRotationAnimationFactory_jstatics
   METHOD jclinit()
   MESSAGE createFactoryADXY_7 METHOD jm1(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory)
ENDCLASS

FUNCTION AllBinaryHTMLImageRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryHTMLImageRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryHTMLImageRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryHTMLImageRotationAnimationFactory
   AllBinaryHTMLImageRotationAnimationFactory_jcls()
   RETURN Self

    
METHOD jm1(l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory) CLASS AllBinaryHTMLImageRotationAnimationFactory_jstatics
   LOCAL l_htmlImageRotationAnimationFactory
        l_htmlImageRotationAnimationFactory := AllBinaryHTMLImageRotationAnimationFactory():jinit_AllBinaryHTMLImageRotation_941a7857f2( l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory )
        l_htmlImageRotationAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_htmlImageRotationAnimationFactory

    
METHOD jm2(l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory) CLASS AllBinaryHTMLImageRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_AllBinaryHTMLImageRot_f833f43bc3()
        Self:f_angleIncrement := l_angleIncrement
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AllBinaryHTMLImageRotationAnimationFactory
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
        Self:f_animationFactoryInitializationVisitor:f_originalDx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_originalDy := l_dy
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS AllBinaryHTMLImageRotationAnimationFactory
   LOCAL l_scaledImage, l_copyOfScaledImage
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_copyOfScaledImage := ImageCopyUtil_jcls():getInstance_0():createImage_1( l_scaledImage )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AllBinaryAdjustedHTMLImageRotationAnimation():jinit_AllBinaryAdjustedHTMLImage_957b9865b4( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( ::getAngleIncrement_0() ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN AllBinaryHTMLImageRotationAnimation():jinit_AllBinaryHTMLImageRotationAnimation_5( l_scaledImage, l_copyOfScaledImage, AngleInfo_jcls():getInstance_1( Self:f_angleIncrement ), AngleFactory_jcls():getInstance_0():f_TOTAL_ANGLE, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getAngleIncrement_0() CLASS AllBinaryHTMLImageRotationAnimationFactory
        RETURN Self:f_angleIncrement



