// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS OneRowSpriteIndexedAnimationFactory INHERIT BaseImageAnimationFactory
   VAR f_animationFactorySpriteScaleUtil
   MESSAGE initFields_OneRowSpriteIndexedAn_7143a147ed METHOD jm1()
   MESSAGE jinit_OneRowSpriteIndexedAnimationFactory_7 METHOD jm2(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD init_2(l_dx, l_dy)
   METHOD initW_1(l_dx)
   METHOD getInstance_1(l_instanceId)
ENDCLASS

CREATE CLASS OneRowSpriteIndexedAnimationFactory_jstatics
   METHOD jclinit()
   METHOD createFactoryDX_3(l_image, l_dx, l_animationBehaviorFactory)
   METHOD createFactoryDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory)
   METHOD createFactoryWH_4(l_image, l_width, l_height, l_animationBehaviorFactory)
   METHOD createFactory_2(l_image, l_animationBehaviorFactory)
ENDCLASS

FUNCTION OneRowSpriteIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OneRowSpriteIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OneRowSpriteIndexedAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS OneRowSpriteIndexedAnimationFactory
   OneRowSpriteIndexedAnimationFactory_jcls()
    ::f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD createFactoryDX_3(l_image, l_dx, l_animationBehaviorFactory) CLASS OneRowSpriteIndexedAnimationFactory_jstatics
   LOCAL l_oneRowSpriteIndexedAnimationFactory
        l_oneRowSpriteIndexedAnimationFactory := OneRowSpriteIndexedAnimationFactory():jinit_OneRowSpriteIndexedAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getHeight_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )
        l_oneRowSpriteIndexedAnimationFactory:initW_1( l_dx )
        RETURN l_oneRowSpriteIndexedAnimationFactory

    
METHOD createFactoryDXY_4(l_image, l_dx, l_dy, l_animationBehaviorFactory) CLASS OneRowSpriteIndexedAnimationFactory_jstatics
   LOCAL l_oneRowSpriteIndexedAnimationFactory
        l_oneRowSpriteIndexedAnimationFactory := OneRowSpriteIndexedAnimationFactory():jinit_OneRowSpriteIndexedAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getHeight_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )
        l_oneRowSpriteIndexedAnimationFactory:init_2( l_dx, l_dy )
        RETURN l_oneRowSpriteIndexedAnimationFactory

    
METHOD createFactoryWH_4(l_image, l_width, l_height, l_animationBehaviorFactory) CLASS OneRowSpriteIndexedAnimationFactory_jstatics
        RETURN OneRowSpriteIndexedAnimationFactory():jinit_OneRowSpriteIndexedAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_width, l_height, 0, 0, l_animationBehaviorFactory )

    
METHOD createFactory_2(l_image, l_animationBehaviorFactory) CLASS OneRowSpriteIndexedAnimationFactory_jstatics
        RETURN OneRowSpriteIndexedAnimationFactory():jinit_OneRowSpriteIndexedAnimationFactory_7( l_image, PrimitiveIntUtil_jcls():getArrayInstance_0(), l_image:getHeight_0(), l_image:getHeight_0(), 0, 0, l_animationBehaviorFactory )

    
METHOD jm2(l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory) CLASS OneRowSpriteIndexedAnimationFactory
        ::BaseImageAnimationFactory:jinit_BaseImageAnimationFactory_7( l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory )
        ::initFields_OneRowSpriteIndexedAn_7143a147ed()
   RETURN Self

    
METHOD init_2(l_dx, l_dy) CLASS OneRowSpriteIndexedAnimationFactory
        Self:f_animationFactoryInitializationVisitor:f_dx := l_dx
        Self:f_animationFactoryInitializationVisitor:f_dy := l_dy
    RETURN NIL

    
METHOD initW_1(l_dx) CLASS OneRowSpriteIndexedAnimationFactory
        ::init_2( l_dx, 0 )
        Self:f_animationFactoryInitializationVisitor:f_dx := JR_I32( Self:f_animationFactoryInitializationVisitor:f_dx + JR_I32( - ( (hb_bitShift( Self:f_animationFactoryInitializationVisitor:f_width, - hb_bitAnd( 2, 31 ) )) ) ) )
    RETURN NIL

    
METHOD getInstance_1(l_instanceId) CLASS OneRowSpriteIndexedAnimationFactory
   LOCAL l_sprite
        l_sprite := Self:f_animationFactorySpriteScaleUtil:createImage_5( ::getImage_0(), Self:f_animationFactoryInitializationVisitor:f_width, Self:f_animationFactoryInitializationVisitor:f_height, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        IF ( ( Self:f_animationFactoryInitializationVisitor:f_dx != 0 ) .OR. ( Self:f_animationFactoryInitializationVisitor:f_dy != 0 ) )
            RETURN AdjustedSpriteIndexedAnimation():jinit_AdjustedSpriteIndexedAnimation_6( l_sprite, ::getImage_0(), BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY, Self:f_animationFactoryInitializationVisitor:f_dx, Self:f_animationFactoryInitializationVisitor:f_dy, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ELSE
            RETURN SpriteIndexedAnimation():jinit_SpriteIndexedAnimation_4( l_sprite, ::getImage_0(), BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        ENDIF
    RETURN NIL



