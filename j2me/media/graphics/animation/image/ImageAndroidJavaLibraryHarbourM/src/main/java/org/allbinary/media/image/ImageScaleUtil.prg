// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageScaleUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_anchor INIT 0
   VAR f_imageBasicArrayList
   VAR f_scaledImageBasicArrayList
   VAR f_scaleXBasicArrayList
   VAR f_scaleYBasicArrayList
   METHOD initFields_ImageScaleUtil()
   METHOD jinit_ImageScaleUtil_0()
   METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached)
   METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable)
   METHOD createImage_5(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached)
   METHOD getScaledImage_7(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached)
   METHOD scale_4(l_image, l_matrix, l_scaleX, l_scaleY)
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
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
    ::f_imageBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_scaledImageBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_scaleXBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_scaleYBasicArrayList := BasicArrayListD():jinit_BasicArrayListD_0()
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
   LOCAL l_scaleX, l_scaleY
        l_scaleX := JR_F32( JR_FDiv( l_scaleNominatorX, l_scaleDenominatorX ) )
        l_scaleY := JR_F32( JR_FDiv( l_scaleNominatorY, l_scaleDenominatorY ) )
        RETURN ::createImage_5( l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached )

    
METHOD createImage_5(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached) CLASS ImageScaleUtil
   LOCAL l_originalAndroidImage, l_originalBitmap, l_width, l_height, l_index, l_alreadyAvailable, l_scaleX2Float, l_scaleX2, l_scaleY2Float, l_scaleY2, l_scaledImage
        l_originalAndroidImage := l_originalImage
        l_originalBitmap := l_originalAndroidImage:getBitmap_0()
        l_width := JR_D2I( (JR_F32( JR_F32( l_originalBitmap:getWidth_0() ) * l_scaleX )) )
        l_height := JR_D2I( (JR_F32( JR_F32( l_originalBitmap:getHeight_0() ) * l_scaleY )) )
        l_index := Self:f_imageBasicArrayList:indexOf_1( l_originalImage )
        l_alreadyAvailable := .F.
        IF ( l_index >= 0 )
            l_scaleX2Float := Self:f_scaleXBasicArrayList:get_1( l_index )
            l_scaleX2 := l_scaleX2Float:floatValue_0()
            l_scaleY2Float := Self:f_scaleYBasicArrayList:get_1( l_index )
            l_scaleY2 := l_scaleY2Float:floatValue_0()
            IF ( ( l_scaleX2 == l_scaleX ) .AND. ( l_scaleY2 == l_scaleY ) )
                l_alreadyAvailable := .T.
            ENDIF
        ENDIF
        IF l_alreadyAvailable
            RETURN Self:f_scaledImageBasicArrayList:get_1( l_index )
        ELSE
            l_scaledImage := ::getScaledImage_7( l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached )
            Self:f_imageBasicArrayList:add_1( l_originalImage )
            Self:f_scaledImageBasicArrayList:add_1( l_scaledImage )
            Self:f_scaleXBasicArrayList:add_1( l_scaleX )
            Self:f_scaleYBasicArrayList:add_1( l_scaleY )
            RETURN l_scaledImage
        ENDIF
    RETURN NIL

    
METHOD getScaledImage_7(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached) CLASS ImageScaleUtil
   LOCAL l_image, l_matrix
        l_image := NullImage_jcls():f_NULL_IMAGE
        IF l_cached
            l_image := l_imageCache:get_3( JR_GetClass( Self ):getName_0(), l_width, l_height )
        ELSE
            l_image := l_imageCache:get_3( Self:f_commonStrings:f_CREATE_IMAGE, l_width, l_height )
        ENDIF
        IF l_image:isMutable_0()
            l_matrix := Matrix():jinit_Matrix_0()
            ::scale_4( l_image, l_matrix, l_scaleX, l_scaleY )
            l_image:getGraphics_0():drawImage_4( l_originalImage, 0, 0, Self:f_anchor )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL

    
METHOD scale_4(l_image, l_matrix, l_scaleX, l_scaleY) CLASS ImageScaleUtil
   LOCAL l_canvas
        l_matrix:setScale_2( l_scaleX, l_scaleY )
        l_canvas := (l_image):getCanvas_0()
        l_canvas:concat_1( l_matrix )
    RETURN NIL



