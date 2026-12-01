// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageRotationUtil INHERIT JObject
   VAR f_playnUtil
   METHOD initFields_ImageRotationUtil()
   METHOD jinit_ImageRotationUtil_0()
   METHOD rotateImage_3(l_originalImage, l_image, l_totalAngle)
   METHOD rotateImageCanvasSurfaceClear_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle)
   METHOD rotateImageCanvasSurface_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle)
   METHOD drawImage_3(l_originalImage, l_image, l_canvasSurface)
   METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees)
ENDCLASS

CREATE CLASS ImageRotationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageRotationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageRotationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageRotationUtil_jstatics
    ::f_instance := ImageRotationUtil():jinit_ImageRotationUtil_0()
   RETURN Self

METHOD initFields_ImageRotationUtil() CLASS ImageRotationUtil
   ImageRotationUtil_jcls()
    ::f_playnUtil := HTMLPlaynUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageRotationUtil_jstatics
        RETURN ImageRotationUtil_jcls():f_instance

    
METHOD jinit_ImageRotationUtil_0() CLASS ImageRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageRotationUtil()
   RETURN Self

    
METHOD rotateImage_3(l_originalImage, l_image, l_totalAngle) CLASS ImageRotationUtil
   LOCAL l_htmlImage, l_canvasImage, l_canvas, l_image2
        IF l_image:isMutable_0()
            l_htmlImage := l_image
            l_canvasImage := l_htmlImage:getImage_0()
            l_canvas := Self:f_playnUtil:getCanvas_1( l_canvasImage )
            l_canvas:save_0()
            l_canvas:clear_0()
            l_canvas:translate_2( JR_IDiv( l_originalImage:getWidth_0(), 2 ), JR_IDiv( l_originalImage:getHeight_0(), 2 ) )
            l_image2 := ::rotateImageCanvasSurface_4( l_originalImage, l_image, l_canvas, l_totalAngle )
            ::drawImage_3( l_originalImage, l_image, l_canvas )
            l_canvas:restore_0()
            RETURN l_image2
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD rotateImageCanvasSurfaceClear_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle) CLASS ImageRotationUtil
        IF l_image:isMutable_0()
            l_canvasSurface:translate_2( JR_IDiv( JR_I32( - ( l_originalImage:getWidth_0() ) ), 2 ), JR_IDiv( JR_I32( - ( l_originalImage:getHeight_0() ) ), 2 ) )
            l_canvasSurface:clear_0()
            l_canvasSurface:translate_2( JR_IDiv( l_originalImage:getWidth_0(), 2 ), JR_IDiv( l_originalImage:getHeight_0(), 2 ) )
            RETURN ::rotateImageCanvasSurface_4( l_originalImage, l_image, l_canvasSurface, l_totalAngle )
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD rotateImageCanvasSurface_4(l_originalImage, l_image, l_canvasSurface, l_totalAngle) CLASS ImageRotationUtil
        IF l_image:isMutable_0()
            l_canvasSurface:rotate_1( JR_F32( Math_jcls():toRadians_1( l_totalAngle ) ) )
            RETURN l_image
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD drawImage_3(l_originalImage, l_image, l_canvasSurface) CLASS ImageRotationUtil
   LOCAL l_originalPlayNImage, l_originalHTMLImage
        l_originalPlayNImage := NIL
        IF l_originalImage:isMutable_0()
            l_originalHTMLImage := l_originalImage
            l_originalPlayNImage := l_originalHTMLImage:getImage_0()
        ELSE
            l_originalHTMLImage := l_originalImage
            l_originalPlayNImage := l_originalHTMLImage:getImage_0()
        ENDIF
        l_canvasSurface:draw_3( l_originalPlayNImage, JR_IDiv( JR_I32( - ( l_originalImage:getWidth_0() ) ), 2 ), JR_IDiv( JR_I32( - ( l_originalImage:getHeight_0() ) ), 2 ) )
    RETURN NIL

    
METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees) CLASS ImageRotationUtil
   LOCAL l_image, l_rotatedImage
        l_image := ImageCreationUtil_jcls():getInstance_0():createImageWH_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
        l_rotatedImage := ::rotateImage_3( l_originalImage, l_image, l_rotationInDegrees )
        IF ( l_rotatedImage == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
        RETURN l_rotatedImage



