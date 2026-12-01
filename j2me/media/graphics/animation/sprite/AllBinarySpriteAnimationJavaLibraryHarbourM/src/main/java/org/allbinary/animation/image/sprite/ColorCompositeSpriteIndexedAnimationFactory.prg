// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS ColorCompositeSpriteIndexedAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_animationFactorySpriteScaleUtil
   VAR f_basicColorArray
   MESSAGE initFields_ColorCompositeSpriteI_28ad68ca1d METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ColorCompositeSpriteIndexe_fc3839747a METHOD jm2(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   MESSAGE getInstanceAnimation_1 METHOD jm3(l_animationInterface)
ENDCLASS

CREATE CLASS ColorCompositeSpriteIndexedAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorCompositeSpriteIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorCompositeSpriteIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorCompositeSpriteIndexedAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ColorCompositeSpriteIndexedAnimationFactory
   ColorCompositeSpriteIndexedAnimationFactory_jcls()
    ::f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ColorCompositeSpriteIndexedAnimationFactory
   RETURN " ProceduralAnimationInterfaceFactoryInterface " + ::BaseImageAnimationFactory:jifaces()

    
METHOD jm2(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory) CLASS ColorCompositeSpriteIndexedAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        ::initFields_ColorCompositeSpriteI_28ad68ca1d()
        Self:f_basicColorArray := l_basicColorArray
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS ColorCompositeSpriteIndexedAnimationFactory
   LOCAL l_sprite
        l_sprite := Self:f_animationFactorySpriteScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        RETURN SpriteIndexedAnimation():jinit_SpriteIndexedAnimation_4( l_sprite, ::getImage_0(), Self:f_basicColorArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD jm3(l_animationInterface) CLASS ColorCompositeSpriteIndexedAnimationFactory
        RETURN ::getInstance_1( 0 )



