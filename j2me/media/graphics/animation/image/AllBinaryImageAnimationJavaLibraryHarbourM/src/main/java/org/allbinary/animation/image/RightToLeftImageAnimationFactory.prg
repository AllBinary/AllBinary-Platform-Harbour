// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS RightToLeftImageAnimationFactory INHERIT BaseImageAnimationFactory
   MESSAGE initFields_RightToLeftImageAnimationFactory METHOD jm1()
   MESSAGE jinit_RightToLeftImageAnimationFactory_4 METHOD jm2(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS RightToLeftImageAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RightToLeftImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RightToLeftImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RightToLeftImageAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RightToLeftImageAnimationFactory
   RightToLeftImageAnimationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS RightToLeftImageAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getWidth_0(), l_image:getHeight_0(), l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_RightToLeftImageAnimationFactory()
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS RightToLeftImageAnimationFactory
   LOCAL l_scaledImage
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AdjustedRightToLeftImageAnimation():jinit_AdjustedRightToLeftImageAnimation_4( l_scaledImage, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN RightToLeftImageAnimation():jinit_RightToLeftImageAnimation_2( l_scaledImage, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL



