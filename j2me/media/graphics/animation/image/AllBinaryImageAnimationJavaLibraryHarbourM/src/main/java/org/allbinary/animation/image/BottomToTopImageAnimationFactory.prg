// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS BottomToTopImageAnimationFactory INHERIT BaseImageAnimationFactory
   MESSAGE initFields_BottomToTopImageAnimationFactory METHOD jm1()
   MESSAGE jinit_BottomToTopImageAnimationFactory_2 METHOD jm2(l_image, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS BottomToTopImageAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BottomToTopImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BottomToTopImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BottomToTopImageAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BottomToTopImageAnimationFactory
   BottomToTopImageAnimationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_animationBehaviorFactory) CLASS BottomToTopImageAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getWidth_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )
        ::initFields_BottomToTopImageAnimationFactory()
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS BottomToTopImageAnimationFactory
   LOCAL l_scaledImage
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        RETURN BottomToTopImageAnimation():jinit_BottomToTopImageAnimation_2( l_scaledImage, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



