// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCopyUtil INHERIT JObject
   VAR f_logUtil
   VAR f_imageCreationUtil
   VAR f_anchor INIT 0
   METHOD initFields_ImageCopyUtil()
   METHOD jinit_ImageCopyUtil_0()
   METHOD createImageForRotation_1(l_originalImage)
   METHOD createImage_1(l_originalImage)
   METHOD createImageScale_3(l_originalImage, l_canvasScale, l_resize)
ENDCLASS

CREATE CLASS ImageCopyUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageCopyUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageCopyUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageCopyUtil_jstatics
    ::f_instance := ImageCopyUtil():jinit_ImageCopyUtil_0()
   RETURN Self

METHOD initFields_ImageCopyUtil() CLASS ImageCopyUtil
   ImageCopyUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_imageCreationUtil := ImageCreationUtil_jcls():getInstance_0()
    ::f_anchor := Anchor_jcls():f_TOP_LEFT
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCopyUtil_jstatics
        RETURN ImageCopyUtil_jcls():f_instance

    
METHOD jinit_ImageCopyUtil_0() CLASS ImageCopyUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCopyUtil()
   RETURN Self

    
METHOD createImageForRotation_1(l_originalImage) CLASS ImageCopyUtil
        RETURN ::createImage_1( l_originalImage )

    
METHOD createImage_1(l_originalImage) CLASS ImageCopyUtil
   LOCAL l_image
        l_image := Self:f_imageCreationUtil:createImageWH_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
        IF l_image:isMutable_0()
            l_image:getGraphics_0():drawImage_4( l_originalImage, 0, 0, Self:f_anchor )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL

    
METHOD createImageScale_3(l_originalImage, l_canvasScale, l_resize) CLASS ImageCopyUtil
   LOCAL l_newWidth, l_newHeight, l_image, l_halfWidthDelta, l_halfHeightDelta, l_graphics
        l_newWidth := JR_D2I( (JR_F32( JR_F32( l_originalImage:getWidth_0() ) * l_canvasScale )) )
        l_newHeight := JR_D2I( (JR_F32( JR_F32( l_originalImage:getHeight_0() ) * l_canvasScale )) )
        IF l_resize
            IF ( l_newWidth < l_newHeight )
                l_newWidth := l_newHeight
            ENDIF
            IF ( l_newHeight < l_newWidth )
                l_newHeight := l_newWidth
            ENDIF
        ENDIF
        l_image := Self:f_imageCreationUtil:createImageWH_2( l_newWidth, l_newHeight )
        IF l_image:isMutable_0()
            l_halfWidthDelta := JR_IDiv( (JR_I32( l_newWidth - l_originalImage:getWidth_0() )), 2 )
            l_halfHeightDelta := JR_IDiv( (JR_I32( l_newHeight - l_originalImage:getHeight_0() )), 2 )
            l_graphics := l_image:getGraphics_0()
            l_graphics:drawImage_4( l_originalImage, l_halfWidthDelta, l_halfHeightDelta, Self:f_anchor )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL



