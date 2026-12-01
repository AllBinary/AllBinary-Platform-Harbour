// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageRotationUtil INHERIT JObject
   VAR f_imageJ2SERotationUtil
   METHOD initFields_ImageRotationUtil()
   METHOD jinit_ImageRotationUtil_0()
   METHOD rotateImage_3(l_originalImage, l_image, l_totalAngle)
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
    ::f_imageJ2SERotationUtil := ImageJ2SERotationUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageRotationUtil_jstatics
        RETURN ImageRotationUtil_jcls():f_instance

    
METHOD jinit_ImageRotationUtil_0() CLASS ImageRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageRotationUtil()
   RETURN Self

    
METHOD rotateImage_3(l_originalImage, l_image, l_totalAngle) CLASS ImageRotationUtil
   LOCAL l_j2seImage, l_newBufferedImage, l_originalAwtImage, l_originalJ2SEImage
        IF l_image:isMutable_0()
            l_j2seImage := l_image
            l_newBufferedImage := l_j2seImage:getImage_0()
            l_originalAwtImage := NIL
            IF l_originalImage:isMutable_0()
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage:getImage_0()
            ELSE
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage:getImage_0()
            ENDIF
            Self:f_imageJ2SERotationUtil:rotateImage_3( l_originalAwtImage, l_newBufferedImage, l_totalAngle )
        ELSE
            PreLogUtil_jcls():putOE_4( e"Not Mutable", Self, e"getRotatedImage", Exception():jinit_Exception_0() )
        ENDIF
    RETURN NIL

    
METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees) CLASS ImageRotationUtil
   LOCAL l_image, l_originalAwtImage, l_originalJ2SEImage, l_j2seImage, l_newBufferedImage, l_bufferedImage
        l_image := ImageCreationUtil_jcls():getInstance_0():createImageWH_2( l_originalImage:getWidth_0(), l_originalImage:getHeight_0() )
        IF l_image:isMutable_0()
            l_originalAwtImage := NIL
            IF l_originalImage:isMutable_0()
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage:getImage_0()
            ELSE
                l_originalJ2SEImage := l_originalImage
                l_originalAwtImage := l_originalJ2SEImage:getImage_0()
            ENDIF
            l_j2seImage := l_image
            l_newBufferedImage := l_j2seImage:getImage_0()
            l_bufferedImage := Self:f_imageJ2SERotationUtil:createRotatedImage_3( l_originalAwtImage, l_newBufferedImage, l_rotationInDegrees )
            RETURN l_image
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Mutable" ) ) )
        ENDIF
    RETURN NIL



