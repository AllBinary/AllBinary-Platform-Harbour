// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS SpriteIndexedAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_animationFactorySpriteScaleUtil
   VAR f_basicColorArray
   MESSAGE initFields_SpriteIndexedAnimationFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SpriteIndexedAnimationFactory_8 METHOD jm2(l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD initHWH_0()
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
ENDCLASS

CREATE CLASS SpriteIndexedAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createCWHDXY_7(l_image, l_basicColorArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD createCWH_5(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory)
   METHOD createWH_4(l_image, l_width, l_height, l_animationBehaviorFactory)
ENDCLASS

FUNCTION SpriteIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpriteIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpriteIndexedAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS SpriteIndexedAnimationFactory
   SpriteIndexedAnimationFactory_jcls()
    ::f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil_jcls():getInstance_0()
    ::f_basicColorArray := BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY
   RETURN Self

METHOD jifaces() CLASS SpriteIndexedAnimationFactory
   RETURN " ProceduralAnimationInterfaceFactoryInterface " + ::BaseImageAnimationFactory:jifaces()

    
METHOD createCWHDXY_7(l_image, l_basicColorArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS SpriteIndexedAnimationFactory_jstatics
        RETURN SpriteIndexedAnimationFactory():jinit_SpriteIndexedAnimationFactory_8( l_image, l_basicColorArray, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory )

    
METHOD createCWH_5(l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory) CLASS SpriteIndexedAnimationFactory_jstatics
   LOCAL l_spriteIndexedAnimationFactory
        l_spriteIndexedAnimationFactory := SpriteIndexedAnimationFactory():jinit_SpriteIndexedAnimationFactory_8( l_image, l_basicColorArray, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )
        l_spriteIndexedAnimationFactory:initHWH_0()
        RETURN l_spriteIndexedAnimationFactory

    
METHOD createWH_4(l_image, l_width, l_height, l_animationBehaviorFactory) CLASS SpriteIndexedAnimationFactory_jstatics
        RETURN SpriteIndexedAnimationFactory():jinit_SpriteIndexedAnimationFactory_8( l_image, BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )

    
METHOD jm2(l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS SpriteIndexedAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_SpriteIndexedAnimationFactory()
        Self:f_basicColorArray := l_basicColorArray
   RETURN Self

    
METHOD initHWH_0() CLASS SpriteIndexedAnimationFactory
        Self:f_animationFactoryInitializationVisitor:f_dx := JR_I32( - ( (hb_bitShift( Self:f_animationFactoryInitializationVisitor:f_width, - hb_bitAnd( 2, 31 ) )) ) )
        Self:f_animationFactoryInitializationVisitor:f_dy := JR_I32( - ( (hb_bitShift( Self:f_animationFactoryInitializationVisitor:f_height, - hb_bitAnd( 2, 31 ) )) ) )
        IF AndroidUtil_jcls():isAndroid_0()
            Self:f_animationFactoryInitializationVisitor:f_dx := JR_I32( Self:f_animationFactoryInitializationVisitor:f_dx + 3 )
        ENDIF
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS SpriteIndexedAnimationFactory
   LOCAL l_sprite
        l_sprite := Self:f_animationFactorySpriteScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            RETURN AdjustedSpriteIndexedAnimation():jinit_AdjustedSpriteIndexedAnimation_6( l_sprite, ::getImage_0(), Self:f_basicColorArray, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN SpriteIndexedAnimation():jinit_SpriteIndexedAnimation_4( l_sprite, ::getImage_0(), Self:f_basicColorArray, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS SpriteIndexedAnimationFactory
        RETURN ::getInstance_1( 0 )



