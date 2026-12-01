// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ImageAnimationFactory INHERIT BaseImageAnimationFactory
   METHOD initFields_ImageAnimationFactory()
   METHOD jinit_ImageAnimationFactory_6(l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS ImageAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createFactory_1(l_image)
ENDCLASS

FUNCTION ImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageAnimationFactory_jstatics
   RETURN Self

METHOD initFields_ImageAnimationFactory() CLASS ImageAnimationFactory
   ImageAnimationFactory_jcls()
   RETURN Self

    
METHOD createFactory_1(l_image) CLASS ImageAnimationFactory_jstatics
        RETURN ImageAnimationFactory():jinit_ImageAnimationFactory_6( l_image, l_image:getWidth_0(), l_image:getHeight_0(), 0, 0, AnimationBehaviorFactory_jcls():getInstance_0() )

    
METHOD jinit_ImageAnimationFactory_6(l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS ImageAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_ImageAnimationFactory()
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS ImageAnimationFactory
   LOCAL l_scaledImage, l_openGLUtil
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_openGLUtil := OpenGLUtil_jcls():getInstance_0()
        l_scaledImage := l_openGLUtil:addImage_1( l_scaledImage )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AdjustedImageAnimation():jinit_AdjustedImageAnimation_4( l_scaledImage, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN ImageAnimation():jinit_ImageAnimation_2( l_scaledImage, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL



