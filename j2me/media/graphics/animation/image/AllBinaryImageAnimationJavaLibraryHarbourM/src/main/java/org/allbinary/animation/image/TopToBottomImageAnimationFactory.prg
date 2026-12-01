// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS TopToBottomImageAnimationFactory INHERIT BaseImageAnimationFactory
   MESSAGE initFields_TopToBottomImageAnimationFactory METHOD jm1()
   MESSAGE jinit_TopToBottomImageAnimationFactory_3 METHOD jm2(l_image, l_sequenceArray, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS TopToBottomImageAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopToBottomImageAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopToBottomImageAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopToBottomImageAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TopToBottomImageAnimationFactory
   TopToBottomImageAnimationFactory_jcls()
   RETURN Self

    
METHOD jm2(l_image, l_sequenceArray, l_animationBehaviorFactory) CLASS TopToBottomImageAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_image:getWidth_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )
        ::initFields_TopToBottomImageAnimationFactory()
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS TopToBottomImageAnimationFactory
   LOCAL l_scaledImage
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        RETURN TopToBottomImageAnimation():jinit_TopToBottomImageAnimation_3( l_scaledImage, ::getSequenceArray_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )



