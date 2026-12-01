// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageRotationUtil INHERIT JObject
   VAR f_imageSwtRotationUtil
   VAR f_features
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
    ::f_imageSwtRotationUtil := ImageSwtRotationUtil_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ImageRotationUtil_jstatics
        RETURN ImageRotationUtil_jcls():f_instance

    
METHOD jinit_ImageRotationUtil_0() CLASS ImageRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageRotationUtil()
   RETURN Self

    
METHOD rotateImage_3(l_originalImage, l_image, l_totalAngle) CLASS ImageRotationUtil
   LOCAL l_originalImage2, l_openGLESImage, l_originalSwtImage, l_gc, l_copySwtImage, l_swtImage
        l_originalImage2 := l_originalImage
        IF Self:f_features:isFeature_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            IF ( l_image:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_image )
                l_openGLESImage:f_openGLESImageProperties:f_angle := l_totalAngle
                RETURN NIL
            ELSE
                PreLogUtil_jcls():put_3( ( ( ( e"OpenGL but image is: " + JR_Str( l_image ) ) + e" type: " ) + JR_Str( l_image:getType_0() ) ), Self, e"rotateImage" )
            ENDIF
        ENDIF
        l_originalSwtImage := (l_originalImage2:getImage_0())
        l_gc := NIL
        l_copySwtImage := NIL
        IF l_image:isMutable_0()
            l_swtImage := l_image
            l_copySwtImage := l_swtImage:getImage_0()
            l_gc := l_swtImage:getGc_0()
            Self:f_imageSwtRotationUtil:rotateImage_4( l_originalSwtImage, l_copySwtImage, l_gc, l_totalAngle )
        ELSE
            PreLogUtil_jcls():put_3( ( e"No rotation for: " + l_image:toString_0() ), Self, e"rotateImage" )
        ENDIF
    RETURN NIL

    
METHOD createRotatedImage_2(l_originalImage, l_rotationInDegrees) CLASS ImageRotationUtil
        RETURN l_originalImage



