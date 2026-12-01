// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageRotationUtil INHERIT JObject
   METHOD initFields_ImageRotationUtil()
   METHOD jinit_ImageRotationUtil_0()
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
   RETURN Self

    
METHOD getInstance_0() CLASS ImageRotationUtil_jstatics
        RETURN ImageRotationUtil_jcls():f_instance

    
METHOD jinit_ImageRotationUtil_0() CLASS ImageRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageRotationUtil()
   RETURN Self

    
METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees) CLASS ImageRotationUtil
   LOCAL l_image, l_originalPlayNImage, l_originalHTMLImage, l_htmlImage, l_canvasImage, l_canvasSurface
        l_image := ImageCreationUtil_jcls():getInstance_0():getInstance_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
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
            l_canvasSurface := l_htmlImage:getCanvasSurface_1( l_canvasImage )
            l_canvasSurface:translate_2( JR_Div( l_originalPlayNImage:width_0(), 2 ), JR_Div( l_originalPlayNImage:height_0(), 2 ) )
            l_canvasSurface:rotate_1( JR_F32( Math_jcls():toRadians_1( l_rotationInDegrees ) ) )
            l_canvasSurface:drawImage_3( l_originalPlayNImage, JR_Div( ( - ( l_originalPlayNImage:width_0() ) ), 2 ), JR_Div( ( - ( l_originalPlayNImage:height_0() ) ), 2 ) )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL



