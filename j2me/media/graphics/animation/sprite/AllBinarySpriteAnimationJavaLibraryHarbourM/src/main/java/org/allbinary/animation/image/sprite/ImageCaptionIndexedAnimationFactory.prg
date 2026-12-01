// Generated Code Do Not Modify
// package org.allbinary.animation.image.sprite
#include "hbclass.ch"

CREATE CLASS ImageCaptionIndexedAnimationFactory INHERIT JObject
   VAR f_animationFactoryImageScaleUtil
   VAR f_animationFactorySpriteScaleUtil
   VAR f_captionImage
   VAR f_spriteMovieImage
   VAR f_frameWidth INIT 0
   VAR f_frameHeight INIT 0
   VAR f_captionDx INIT 0
   VAR f_captionDy INIT 0
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   VAR f_time INIT 0
   VAR f_soundInterface
   VAR f_scaleProperties
   VAR f_animationBehaviorFactory
   MESSAGE initFields_ImageCaptionIndexedAn_36d9f5c91b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ImageCaptionIndexedAnimationFactory_11 METHOD jm2(l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory)
   METHOD getInstance_1(l_instanceId)
   METHOD setInitialScale_1(l_scaleProperties)
ENDCLASS

CREATE CLASS ImageCaptionIndexedAnimationFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ImageCaptionIndexedAnimationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCaptionIndexedAnimationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCaptionIndexedAnimationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ImageCaptionIndexedAnimationFactory
   ImageCaptionIndexedAnimationFactory_jcls()
    ::f_animationFactoryImageScaleUtil := AnimationFactoryImageScaleUtil_jcls():getInstance_0()
    ::f_animationFactorySpriteScaleUtil := AnimationFactorySpriteScaleUtil_jcls():getInstance_0()
    ::f_scaleProperties := ScaleProperties_jcls():f_instance
   RETURN Self

METHOD jifaces() CLASS ImageCaptionIndexedAnimationFactory
   RETURN " AnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory) CLASS ImageCaptionIndexedAnimationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCaptionIndexedAn_36d9f5c91b()
        IF ( JR_Eq( l_animationBehaviorFactory, AnimationBehaviorFactory_jcls():getInstance_0() ) )
            ForcedLogUtil_jcls():log_2( e"Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self )
        ENDIF
        Self:f_captionImage := l_captionImage
        Self:f_spriteMovieImage := l_spriteMovieImage
        Self:f_frameWidth := l_frameWidth
        Self:f_frameHeight := l_frameHeight
        Self:f_captionDx := l_captionDx
        Self:f_captionDy := l_captionDy
        Self:f_dx := l_dx
        Self:f_dy := l_dy
        Self:f_time := l_time
        Self:f_soundInterface := l_soundInterface
        Self:f_animationBehaviorFactory := l_animationBehaviorFactory
   RETURN Self

    
METHOD getInstance_1(l_instanceId) CLASS ImageCaptionIndexedAnimationFactory
   LOCAL l_scaledImage, l_animationInterface, l_sprite, l_movieIndexedAnimationInterface, l_player
        l_scaledImage := Self:f_animationFactoryImageScaleUtil:createImage_5( Self:f_captionImage, Self:f_captionImage:getWidth_0(), Self:f_captionImage:getHeight_0(), Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_animationInterface := ImageAnimation():jinit_ImageAnimation_2( l_scaledImage, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        l_sprite := Self:f_animationFactorySpriteScaleUtil:createImage_5( Self:f_spriteMovieImage, Self:f_frameWidth, Self:f_frameHeight, Self:f_scaleProperties:f_scaleWidth, Self:f_scaleProperties:f_scaleHeight )
        l_movieIndexedAnimationInterface := SpriteIndexedAnimation():jinit_SpriteIndexedAnimation_4( l_sprite, Self:f_spriteMovieImage, BasicColorUtil_jcls():getInstance_0():f_ZERO_ARRAY, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )
        l_player := Self:f_soundInterface:getPlayerP_0()
        IF ( l_player == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Sound Was not Initialized" ) ) )
        ENDIF
        RETURN CaptionIndexedAnimation():jinit_CaptionIndexedAnimation_9( l_animationInterface, l_movieIndexedAnimationInterface, l_player, Self:f_captionDx, Self:f_captionDy, Self:f_dx, Self:f_dy, Self:f_time, Self:f_animationBehaviorFactory:getOrCreateInstance_0() )

    
METHOD setInitialScale_1(l_scaleProperties) CLASS ImageCaptionIndexedAnimationFactory
        Self:f_scaleProperties := l_scaleProperties
    RETURN NIL



