// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS AllBinarySpriteRotationAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_animationFactorySpriteScaleUtil
   MESSAGE initFields_AllBinarySpriteRotati_fd761e003a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AllBinarySpriteRotationAni_a4edf4a2d9 METHOD jm2(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD init_2(l_dx, l_dy)
   METHOD initWH_2(l_dx, l_dy)
   METHOD getInstance_1(l_instanceId)
   METHOD getInstanceAnimation_1(l_animationInterface)
ENDCLASS

CREATE CLASS AllBinarySpriteRotationAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createWHDY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD createWH_2(l_image, l_animationBehaviorFactory)
   METHOD createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD createDXYQ_4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD createQ_2(l_image, l_animationBehaviorFactory)
   METHOD createWHF_2(l_image, l_animationBehaviorFactory)
ENDCLASS

FUNCTION AllBinarySpriteRotationAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinarySpriteRotationAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinarySpriteRotationAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinarySpriteRotationAnimationFactory
   AllBinarySpriteRotationAnimationFactory_jcls()
    ::f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AllBinarySpriteRotationAnimationFactory
   RETURN " ProceduralAnimationInterfaceFactoryInterface " + ::BaseImageAnimationFactory:jifaces()

    
METHOD createWHDY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
   LOCAL l_spriteRotationAnimationFactory
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory():jinit_AllBinarySpriteRotationAni_a4edf4a2d9( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), 0, 0, l_animationBehaviorFactory )
        l_spriteRotationAnimationFactory:initWH_2( l_dx, l_dy )
        RETURN l_spriteRotationAnimationFactory

    
METHOD createWH_2(l_image, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
        RETURN AllBinarySpriteRotationAnimationFactory_jcls():createWHDY_4( l_image, 0, 0, l_animationBehaviorFactory )

    
METHOD createDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
   LOCAL l_spriteRotationAnimationFactory
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory():jinit_AllBinarySpriteRotationAni_a4edf4a2d9( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getHeight_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )
        l_spriteRotationAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_spriteRotationAnimationFactory

    
METHOD createDXYQ_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
   LOCAL l_spriteRotationAnimationFactory
        l_spriteRotationAnimationFactory := AllBinarySpriteRotationAnimationFactory():jinit_AllBinarySpriteRotationAni_a4edf4a2d9( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), 0, 0, l_animationBehaviorFactory )
        l_spriteRotationAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_spriteRotationAnimationFactory

    
METHOD createQ_2(l_image, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
        RETURN AllBinarySpriteRotationAnimationFactory():jinit_AllBinarySpriteRotationAni_a4edf4a2d9( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), (hb_bitShift( l_image:getHeight_0(), - hb_bitAnd( 2, 31 ) )), 0, 0, l_animationBehaviorFactory )

    
METHOD createWHF_2(l_image, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory_jstatics
        RETURN AllBinarySpriteRotationAnimationFactory():jinit_AllBinarySpriteRotationAni_a4edf4a2d9( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getHeight_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )

    
METHOD jm2(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS AllBinarySpriteRotationAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_AllBinarySpriteRotati_fd761e003a()
        IF ( JR_Eq( l_animationBehaviorFactory, AnimationBehaviorFactory_jcls():getInstance_0() ) )
            ForcedLogUtil_jcls():log_2( e"Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self )
        ENDIF
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS AllBinarySpriteRotationAnimationFactory
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
    RETURN NIL

    
METHOD initWH_2(l_dx, l_dy) CLASS AllBinarySpriteRotationAnimationFactory
        ::init_2( l_dx, l_dy )
        Self:f_animationFactoryInitializationVisitor:f_dx := JR_I32( Self:f_animationFactoryInitializationVisitor:f_dx + JR_IDiv( JR_I32( - ( Self:f_animationFactoryInitializationVisitor:f_width ) ), 5 ) )
        Self:f_animationFactoryInitializationVisitor:f_dy := JR_I32( Self:f_animationFactoryInitializationVisitor:f_dy + JR_IDiv( JR_I32( - ( Self:f_animationFactoryInitializationVisitor:f_height ) ), 5 ) )
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS AllBinarySpriteRotationAnimationFactory
   LOCAL l_sprite
        l_sprite := Self:f_animationFactorySpriteScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            RETURN AllBinaryAdjustedSpriteRotationAnimation():jinit_AllBinaryAdjustedSpriteRot_f7f8056e11( l_sprite, ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN AllBinarySpriteRotationAnimation():jinit_AllBinarySpriteRotationAnimation_3( l_sprite, ::getImage_0(), Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL

    
METHOD getInstanceAnimation_1(l_animationInterface) CLASS AllBinarySpriteRotationAnimationFactory
        RETURN ::getInstance_1( 0 )



