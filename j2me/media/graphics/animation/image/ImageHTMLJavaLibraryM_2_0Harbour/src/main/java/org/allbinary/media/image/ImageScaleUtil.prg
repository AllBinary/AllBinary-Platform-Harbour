// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageScaleUtil INHERIT JObject
   VAR f_playnUtil
   METHOD initFields_ImageScaleUtil()
   METHOD jinit_ImageScaleUtil_0()
   METHOD createImage2_7(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached)
   METHOD createImage3_8(l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable)
   METHOD createImage_5(l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached)
   METHOD createImageInternal_3(l_originalImage, l_scaleX, l_scaleY)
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
    ::f_playnUtil := HTMLPlaynUtil_jcls():getInstance_0()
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
        RETURN ::createImageInternal_3( l_originalImage, l_scaleX, l_scaleY )

    
METHOD createImageInternal_3(l_originalImage, l_scaleX, l_scaleY) CLASS ImageScaleUtil
   LOCAL l_image, l_originalPlayNImage, l_originalHTMLImage, l_htmlImage, l_canvasImage, l_canvas
        l_image := ImageCreationUtil_jcls():getInstance_0():createImageWH_2( JR_D2I( (JR_F32( JR_F32( l_originalImage:getWidth_0() ) * l_scaleX )) ), JR_D2I( (JR_F32( JR_F32( l_originalImage:getHeight_0() ) * l_scaleY )) ) )
        IF l_image:isMutable_0()
            l_originalPlayNImage := NIL
            IF l_originalImage:isMutable_0()
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage:getImage_0()
            ELSE
                l_originalHTMLImage := l_originalImage
                l_originalPlayNImage := l_originalHTMLImage:getImage_0()
            ENDIF
            l_htmlImage := l_image
            l_canvasImage := l_htmlImage:getImage_0()
            l_canvas := Self:f_playnUtil:getCanvas_1( l_canvasImage )
            l_canvas:drawScale_9( l_originalPlayNImage, 0, 0, l_image:getWidth_0(), l_image:getHeight_0(), 0, 0, l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL



