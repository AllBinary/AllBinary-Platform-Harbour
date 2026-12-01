// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageScaleUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageCopyUtil
   VAR f_gameFeatureFactory
   VAR f_features
   VAR f_NO_COPY
   METHOD initFields_ImageScaleUtil()
   METHOD jinit_ImageScaleUtil_0()
   METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached)
   METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable)
   METHOD scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY)
   METHOD scale_9(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, l_mutable)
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
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageCopyUtil := ImageCopyUtil_jcls():getInstance_0()
    ::f_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
    ::f_NO_COPY := e"SWT should not copy images after initial loading as the alpha is not honored"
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
   LOCAL l_width, l_height, l_scaleX, l_scaleY, l_scaledImage
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_originalImage
        ENDIF
        l_width := l_originalImage:getWidth_0()
        l_height := l_originalImage:getHeight_0()
        l_scaleX := JR_F32( JR_FDiv( l_scaleNominatorX, l_scaleDenominatorX ) )
        l_scaleY := JR_F32( JR_FDiv( l_scaleNominatorY, l_scaleDenominatorY ) )
        l_scaledImage := Self:f_imageCopyUtil:createImageWH_4( l_originalImage, JR_D2I( (JR_F32( l_scaleX * JR_F32( l_width ) )) ), JR_D2I( (JR_F32( l_scaleY * JR_F32( l_height ) )) ), l_mutable )
        RETURN l_scaledImage

    
METHOD scale2_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) CLASS ImageScaleUtil
        ::scale_9( l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, .T. )
    RETURN NIL

    
METHOD scale_9(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, l_mutable) CLASS ImageScaleUtil
   LOCAL l_width, l_height, l_scaledImage
        l_width := l_originalImage:getWidth_0()
        l_height := l_originalImage:getHeight_0()
        l_scaledImage := Self:f_imageCopyUtil:createImageWH_4( l_originalImage, JR_D2I( (JR_F32( l_scaleX * JR_F32( l_width ) )) ), JR_D2I( (JR_F32( l_scaleY * JR_F32( l_height ) )) ), l_mutable )
        l_originalImageArray[ 1 ] := l_scaledImage
    RETURN NIL



