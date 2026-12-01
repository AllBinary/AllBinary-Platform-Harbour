// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS LeftToRightImageAnimationFactory INHERIT BaseImageAnimationFactory
   MESSAGE initFields_LeftToRightImageAnimationFactory METHOD jm1()
   MESSAGE jinit_LeftToRightImageAnimationFactory_5 METHOD jm2(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS LeftToRightImageAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LeftToRightImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LeftToRightImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LeftToRightImageAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS LeftToRightImageAnimationFactory
   LeftToRightImageAnimationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory) CLASS LeftToRightImageAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_image:getWidth_0(), l_image:getHeight_0(), l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_LeftToRightImageAnimationFactory()
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS LeftToRightImageAnimationFactory
   LOCAL l_scaledImage
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            Self:f_animationFactoryImageScaleUtil:processAdjust_1( Self )
            RETURN AdjustedLeftToRightImageAnimation():jinit_AdjustedLeftToRightImageAnimation_5( l_scaledImage, ::getSequenceArray_0(), Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN LeftToRightImageAnimation():jinit_LeftToRightImageAnimation_3( l_scaledImage, ::getSequenceArray_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL



