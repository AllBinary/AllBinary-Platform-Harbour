// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageScaleUtil INHERIT JObject
   VAR f_imageUtil
   VAR f_imageJ2SEUtil
   VAR f_imageCreationUtil
   METHOD initFields_ImageScaleUtil()
   METHOD jinit_ImageScaleUtil_0()
   METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached)
   METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable)
   METHOD scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY)
   METHOD scale_5(l_originalImage, l_newMaxSizeImage, l_scaleX, l_scaleY, l_clear)
ENDCLASS

CREATE CLASS ImageScaleUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageScaleUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageScaleUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageScaleUtil_jstatics
    ::f_instance := ImageScaleUtil():jinit_ImageScaleUtil_0()
   RETURN Self

METHOD initFields_ImageScaleUtil() CLASS ImageScaleUtil
   ImageScaleUtil_jcls()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
    ::f_imageJ2SEUtil := ImageJ2SEUtil_jcls():getInstance_0()
    ::f_imageCreationUtil := ImageCreationUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageScaleUtil_jstatics
        RETURN ImageScaleUtil_jcls():f_instance

    
METHOD jinit_ImageScaleUtil_0() CLASS ImageScaleUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageScaleUtil()
   RETURN Self

    
METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached) CLASS ImageScaleUtil
        RETURN ::createImage3_8( l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, .T. )

    
METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable) CLASS ImageScaleUtil
   LOCAL l_width, l_height, l_scaleX, l_scaleY, l_image
        l_width := l_originalImage:getWidth_0()
        l_height := l_originalImage:getHeight_0()
        l_scaleX := JR_F32( JR_FDiv( l_scaleNominatorX, l_scaleDenominatorX ) )
        l_scaleY := JR_F32( JR_FDiv( l_scaleNominatorY, l_scaleDenominatorY ) )
        l_image := NIL
        IF l_cached
            l_image := l_imageCache:get_3( JR_GetClass( Self ):getName_0(), JR_D2I( (JR_F32( JR_F32( l_width ) * l_scaleX )) ), JR_D2I( (JR_F32( JR_F32( l_height ) * l_scaleY )) ) )
        ELSE
            l_image := l_imageCache:get_3( e"createImage", JR_D2I( (JR_F32( JR_F32( l_width ) * l_scaleX )) ), JR_D2I( (JR_F32( JR_F32( l_height ) * l_scaleY )) ) )
        ENDIF
        ::scale_5( l_originalImage, l_image, l_scaleX, l_scaleY, .T. )
        RETURN l_image

    
METHOD scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) CLASS ImageScaleUtil
        IF ( ( JR_F32( l_maxScaleX * JR_F32( l_originalImage:getWidth_0() ) ) > JR_F32( l_originalImageArray[ 1 ]:getWidth_0() ) ) .OR. ( JR_F32( l_maxScaleY * JR_F32( l_originalImage:getHeight_0() ) ) > JR_F32( l_originalImageArray[ 1 ]:getHeight_0() ) ) )
            l_originalImageArray[ 1 ] := Self:f_imageCreationUtil:createImage_4( l_originalImage:getWidth_0(), l_originalImage:getHeight_0(), l_maxScaleX, l_maxScaleY )
        ENDIF
        ::scale_5( l_originalImage, l_originalImageArray[ 1 ], l_scaleX, l_scaleY, .F. )
    RETURN NIL

    
METHOD scale_5(l_originalImage, l_newMaxSizeImage, l_scaleX, l_scaleY, l_clear) CLASS ImageScaleUtil
   LOCAL l_bufferedImage, l_newBufferedImage, l_at, l_g
        l_bufferedImage := Self:f_imageUtil:getBufferedImage_1( l_originalImage )
        l_newBufferedImage := Self:f_imageUtil:getBufferedImage_1( l_newMaxSizeImage )
        l_at := AffineTransform_jcls():getScaleInstance_2( l_scaleX, l_scaleY )
        l_g := l_newBufferedImage:createGraphics_0()
        IF l_clear
            l_g:setBackground_1( Self:f_imageJ2SEUtil:f_TRANSPARENT_COLOR )
            l_g:clearRect_4( 0, 0, l_newBufferedImage:getWidth_0(), l_newBufferedImage:getHeight_0() )
        ENDIF
        l_g:drawRenderedImage_2( l_bufferedImage, l_at )
        l_g:dispose_0()
    RETURN NIL



