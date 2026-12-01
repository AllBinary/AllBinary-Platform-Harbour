// Generated Code Do Not Modify
// package org.allbinary.image.sprite
#include "hbclass.ch"

CREATE CLASS AnimationFactorySpriteScaleUtil INHERIT JObject
   VAR f_imageCache
   VAR f_imageScaleUtil
   VAR f_openGLUtil
   VAR f_j2seMath
   VAR f_openGLESImageExclusionUtil
   MESSAGE initFields_AnimationFactorySpriteScaleUtil METHOD jm1()
   MESSAGE jinit_AnimationFactorySpriteScaleUtil_0 METHOD jm2()
   METHOD createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight)
ENDCLASS

CREATE CLASS AnimationFactorySpriteScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AnimationFactorySpriteScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationFactorySpriteScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationFactorySpriteScaleUtil_jstatics
    ::f_instance := AnimationFactorySpriteScaleUtil():jinit_AnimationFactorySpriteScaleUtil_0()
   RETURN Self

METHOD jm1() CLASS AnimationFactorySpriteScaleUtil
   AnimationFactorySpriteScaleUtil_jcls()
    ::f_imageCache := ImageCacheFactory_jcls():getInstance_0()
    ::f_imageScaleUtil := ImageScaleUtil_jcls():getInstance_0()
    ::f_openGLUtil := OpenGLUtil_jcls():getInstance_0()
    ::f_j2seMath := J2SEMath_jcls():getInstance_0()
    ::f_openGLESImageExclusionUtil := OpenGLESImageExclusionUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS AnimationFactorySpriteScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AnimationFactorySpriteScaleUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AnimationFactorySpriteScaleUtil_jstatics
        RETURN AnimationFactorySpriteScaleUtil_jcls():f_instance

    
METHOD createImage_5(l_image, l_width, l_height, l_scaleWidth, l_scaleHeight) CLASS AnimationFactorySpriteScaleUtil
   LOCAL l_spriteFactory, l_sprite, l_scaledImage, l_scaleX, l_scaleY, l_width2, l_height2, l_multiplesOf16Width, l_by16Width, l_multiplesOf16Height, l_by16Height
        l_spriteFactory := SpriteFactory_jcls():getInstance_0()
        l_sprite := NIL
        l_scaledImage := NIL
        IF ( ( l_scaleWidth != 0 ) .AND. ( l_scaleHeight != 0 ) )
            l_scaleX := JR_F32( JR_FDiv( (JR_F32( l_scaleWidth )), (JR_F32( l_width )) ) )
            l_scaleY := JR_F32( JR_FDiv( (JR_F32( l_scaleHeight )), (JR_F32( l_height )) ) )
            IF ( (( ( l_scaleX == JR_F32( 1.0 ) ) .AND. ( l_scaleY == JR_F32( 1.0 ) ) )) .OR. (( ( l_scaleX == JR_F32( 0.0 ) ) .OR. ( l_scaleY == JR_F32( 0.0 ) ) )) )
                l_scaledImage := Self:f_openGLUtil:addImage_1( l_image )
                l_sprite := l_spriteFactory:createSprite_3( l_scaledImage, l_width, l_height )
            ELSE
                IF Self:f_openGLESImageExclusionUtil:isCustomScaling_1( l_image )
                    l_width2 := Self:f_j2seMath:round_1( JR_F32( JR_F32( (l_scaleWidth) ) - JR_F32( 0.5 ) ) )
                    l_height2 := Self:f_j2seMath:round_1( JR_F32( JR_F32( (l_scaleHeight) ) - JR_F32( 0.5 ) ) )
                    l_multiplesOf16Width := JR_IDiv( l_width2, 16 )
                    l_by16Width := JR_I32( l_multiplesOf16Width * 16 )
                    l_scaleX := JR_F32( JR_FDiv( (JR_F32( l_by16Width )), JR_F32( l_width ) ) )
                    l_multiplesOf16Height := JR_IDiv( l_height2, 16 )
                    l_by16Height := JR_I32( l_multiplesOf16Height * 16 )
                    l_scaleY := JR_F32( JR_FDiv( (JR_F32( l_by16Height )), JR_F32( l_height ) ) )
                    IF ( l_scaleWidth < l_width )
                        l_scaleX := JR_F32( l_scaleX * JR_F32( 2.35 ) )
                    ENDIF
                    IF ( l_scaleHeight < l_height )
                        l_scaleY := JR_F32( l_scaleY * JR_F32( 2.35 ) )
                    ENDIF
                ENDIF
                l_scaledImage := Self:f_imageScaleUtil:createImage2_7( Self:f_imageCache, l_image, l_scaleX, JR_F32( 1.0 ), l_scaleY, JR_F32( 1.0 ), .T. )
                l_sprite := l_spriteFactory:createSprite_3( l_scaledImage, JR_D2I( (JR_F32( JR_F32( l_width ) * l_scaleX )) ), JR_D2I( (JR_F32( JR_F32( l_height ) * l_scaleY )) ) )
            ENDIF
        ELSE
            l_scaledImage := Self:f_openGLUtil:addImage_1( l_image )
            l_sprite := l_spriteFactory:createSprite_3( l_scaledImage, l_width, l_height )
        ENDIF
        RETURN l_sprite



