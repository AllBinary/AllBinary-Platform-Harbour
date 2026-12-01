// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageCopyUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_gameFeatureFactory
   VAR f_features
   VAR f_openGLFeatureFactory
   VAR f_openGLUtil
   VAR f_openGLESImageExclusionUtil
   VAR f_NO_COPY
   VAR f_UNABLE
   VAR f_INFORMATION
   VAR f_LEADERBOARD
   METHOD initFields_ImageCopyUtil()
   METHOD jinit_ImageCopyUtil_0()
   METHOD createImageForRotation_1(l_originalImage)
   METHOD createImage_1(l_originalImage)
   METHOD createImageWH_4(l_originalImage, l_width, l_height, l_mutable)
   METHOD createImage2_4(l_originalImage, l_width, l_height, l_mutable)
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
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
    ::f_openGLFeatureFactory := OpenGLFeatureFactory_jcls():getInstance_0()
    ::f_openGLUtil := OpenGLUtil_jcls():getInstance_0()
    ::f_openGLESImageExclusionUtil := OpenGLESImageExclusionUtil_jcls():getInstance_0()
    ::f_NO_COPY := e"SWT should not copy images after initial loading as the alpha is not honored"
    ::f_UNABLE := e"Unable to scale image without dimensions"
    ::f_INFORMATION := e"about_"
    ::f_LEADERBOARD := e"leaderboard"
   RETURN Self

    
METHOD getInstance_0() CLASS ImageCopyUtil_jstatics
        RETURN ImageCopyUtil_jcls():f_instance

    
METHOD jinit_ImageCopyUtil_0() CLASS ImageCopyUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageCopyUtil()
   RETURN Self

    
METHOD createImageForRotation_1(l_originalImage) CLASS ImageCopyUtil
   LOCAL l_image
        IF Self:f_features:isFeature_1( Self:f_openGLFeatureFactory:f_OPENGL )
            l_image := l_originalImage
            l_image := SwtOpenGLESImageBridge_jcls():addImage_2( Self:f_openGLUtil, l_image )
            RETURN l_image
        ELSE
            RETURN ::createImage_1( l_originalImage )
        ENDIF
    RETURN NIL

    
METHOD createImage_1(l_originalImage) CLASS ImageCopyUtil
   LOCAL l_originalImage2, l_openGLESImage, l_image, l_originalMutableImage, l_originalImmutableImage
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_originalImage
        ENDIF
        l_originalImage2 := l_originalImage
        IF Self:f_features:isFeature_1( Self:f_openGLFeatureFactory:f_OPENGL )
            IF ( l_originalImage:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_originalImage )
                l_originalImage2 := SwtOpenGLESImageBridge_jcls():getBitmapImage_1( l_openGLESImage )
            ENDIF
        ENDIF
        l_image := NIL
        IF l_originalImage2:isMutable_0()
            l_originalMutableImage := l_originalImage2
            l_image := SwtMutableImage():jinit_SwtMutableImage_1( SwtDeviceComponent_jcls():createImage_1( l_originalMutableImage:f_image:getImageData_0() ) )
        ELSE
            l_originalImmutableImage := l_originalImage2
            l_image := SwtMutableImage():jinit_SwtMutableImage_1( SwtDeviceComponent_jcls():createImage_1( l_originalImmutableImage:f_image:getImageData_0() ) )
        ENDIF
        l_image := SwtOpenGLESImageBridge_jcls():addImage_2( Self:f_openGLUtil, l_image )
        RETURN l_image

    
METHOD createImageWH_4(l_originalImage, l_width, l_height, l_mutable) CLASS ImageCopyUtil
   LOCAL l_originalImage2, l_openGLESImage, l_image, l_originalMutableImage, l_imageData2, l_imageData, l_originalImmutableImage
        l_originalImage2 := l_originalImage
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_originalImage
        ENDIF
        IF Self:f_features:isFeature_1( Self:f_openGLFeatureFactory:f_OPENGL )
            IF SwtOpenGLESImageBridge_jcls():isCustomScaling_2( Self:f_openGLESImageExclusionUtil, l_originalImage )
                RETURN ::createImage2_4( l_originalImage, l_width, l_height, l_mutable )
            ENDIF
            IF ( l_originalImage:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_originalImage )
                l_originalImage2 := SwtOpenGLESImageBridge_jcls():getBitmapImage_1( l_openGLESImage )
            ENDIF
        ENDIF
        l_image := NIL
        IF ( l_originalImage2:isMutable_0() .AND. l_mutable )
            l_originalMutableImage := l_originalImage2
            IF ( l_originalMutableImage:getImage_0() != NIL )
                l_imageData2 := l_originalMutableImage:f_image:getImageData_0()
                l_imageData := l_imageData2:scaledTo_2( l_width, l_height )
                l_image := SwtMutableImage():jinit_SwtMutableImage_1( SwtDeviceComponent_jcls():createImage_1( l_imageData ) )
            ELSE
                l_image := SwtMutableImage():jinit_SwtMutableImage_2( l_originalMutableImage:getName_0(), PostLoadSwtMutableImageProcessor():jinit_PostLoadSwtMutableImageProcessor_1( l_originalMutableImage ) )
            ENDIF
        ELSE
            l_originalImmutableImage := l_originalImage2
            IF ( l_originalImmutableImage:getImage_0() != NIL )
                l_imageData2 := l_originalImmutableImage:f_image:getImageData_0()
                IF ( ( l_width > 0 ) .AND. ( l_height > 0 ) )
                    l_imageData := l_imageData2:scaledTo_2( l_width, l_height )
                    l_image := SwtImmutableImage():jinit_SwtImmutableImage_2( l_originalImage:getName_0(), SwtDeviceComponent_jcls():createImage_1( l_imageData ) )
                ELSE
                    Self:f_logUtil:putF_3( ::f_UNABLE, Self, Self:f_commonStrings:f_CONSTRUCTOR )
                    l_image := SwtImmutableImage():jinit_SwtImmutableImage_2( l_originalImmutableImage:getName_0(), PostLoadSwtImmutableImageProcessor():jinit_PostLoadSwtImmutableImageProcessor_1( l_originalImmutableImage ) )
                ENDIF
            ELSE
                l_image := SwtImmutableImage():jinit_SwtImmutableImage_2( l_originalImmutableImage:getName_0(), PostLoadSwtImmutableImageProcessor():jinit_PostLoadSwtImmutableImageProcessor_1( l_originalImmutableImage ) )
            ENDIF
        ENDIF
        l_image := SwtOpenGLESImageBridge_jcls():addImage_2( Self:f_openGLUtil, l_image )
        RETURN l_image

    
METHOD createImage2_4(l_originalImage, l_width, l_height, l_mutable) CLASS ImageCopyUtil
   LOCAL l_originalImage2, l_image, l_displayInfoSingleton, l_openGLESImage, l_openGLESImageProperties, l_openGLWidth, l_openGLHeight, l_openGLESDeviceImageTranslate, l_originalMutableImage, l_imageData2, l_imageData, l_originalImmutableImage
        l_originalImage2 := l_originalImage
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_originalImage
        ENDIF
        l_image := NIL
        IF Self:f_features:isFeature_1( Self:f_openGLFeatureFactory:f_OPENGL )
            l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
            IF ( l_originalImage:getType_0() >= OpenGLESImage_jcls():f_TYPE )
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( l_originalImage )
                l_openGLESImageProperties := l_openGLESImage:f_openGLESImageProperties
                l_openGLWidth := l_openGLESImage:f_openGLBitmap:getWidth_0()
                l_openGLHeight := l_openGLESImage:f_openGLBitmap:getHeight_0()
                l_openGLESImageProperties:f_scaleX2 := (JR_F32( JR_FDiv( (JR_F32( l_width )), JR_F32( l_openGLWidth ) ) ))
                l_openGLESImageProperties:f_scaleX := l_openGLESImageProperties:f_scaleX2
                l_openGLESImageProperties:f_scaleY2 := (JR_F32( JR_FDiv( (JR_F32( l_height )), JR_F32( l_openGLHeight ) ) ))
                l_openGLESImageProperties:f_scaleY := l_openGLESImageProperties:f_scaleY2
                l_openGLESImageProperties:f_scaleX := JR_F32( l_openGLESImageProperties:f_scaleX * JR_F32( 0.75 ) )
                l_openGLESImageProperties:f_scaleY := JR_F32( l_openGLESImageProperties:f_scaleY * JR_F32( 0.75 ) )
                IF ( JR_IRem( l_originalImage:getHeight_0(), 2 ) != 0 )
                    l_openGLESImageProperties:f_scaleX2 := JR_F32( l_openGLESImageProperties:f_scaleX2 + JR_F32( JR_FDiv( JR_F32( 1.0 ), JR_F32( l_openGLWidth ) ) ) )
                    l_openGLESImageProperties:f_scaleY2 := JR_F32( l_openGLESImageProperties:f_scaleY2 + JR_F32( JR_FDiv( JR_F32( 1.0 ), JR_F32( l_openGLHeight ) ) ) )
                ENDIF
                l_image := SwtOpenGLESImageBridge_jcls():asImage_1( l_openGLESImage )
            ELSE
                l_image := l_originalImage
                l_openGLESImage := SwtOpenGLESImageBridge_jcls():getOpenGLESImage_1( SwtOpenGLESImageBridge_jcls():addImage_2( Self:f_openGLUtil, l_image ) )
                l_openGLESImageProperties := l_openGLESImage:f_openGLESImageProperties
                l_openGLESImageProperties:f_scaleX2 := (JR_F32( JR_FDiv( (JR_F32( l_width )), JR_F32( l_openGLESImage:getWidth_0() ) ) ))
                l_openGLESImageProperties:f_scaleX := l_openGLESImageProperties:f_scaleX2
                l_openGLESImageProperties:f_scaleY2 := (JR_F32( JR_FDiv( (JR_F32( l_height )), JR_F32( l_openGLESImage:getHeight_0() ) ) ))
                l_openGLESImageProperties:f_scaleY := l_openGLESImageProperties:f_scaleY2
                IF l_image:getName_0():startsWith_1( Self:f_INFORMATION )
                    l_openGLESImage:f_openGLESImageTranslate := OpenGLESDeviceImageTranslate():jinit_OpenGLESDeviceImageTranslate_0()
                    l_openGLESDeviceImageTranslate := l_openGLESImage:f_openGLESImageTranslate
                    l_openGLESDeviceImageTranslate:f_translateX := JR_F32( JR_FDiv( JR_F32( JR_FDiv( JR_F32( l_displayInfoSingleton:getLastWidth_0() ), JR_F32( 1.4 ) ) ), l_openGLESImageProperties:f_scaleX ) )
                    l_openGLESDeviceImageTranslate:f_translateY := JR_F32( JR_FDiv( JR_F32( JR_IDiv( l_displayInfoSingleton:getLastHeight_0(), 4 ) ), l_openGLESImageProperties:f_scaleY ) )
                    l_openGLESImageProperties:f_scaleX := JR_F32( l_openGLESImageProperties:f_scaleX * JR_F32( 0.25 ) )
                    l_openGLESImageProperties:f_scaleY := JR_F32( l_openGLESImageProperties:f_scaleY * JR_F32( 0.25 ) )
                ELSE
                    l_openGLESImageProperties:f_scaleX := JR_F32( l_openGLESImageProperties:f_scaleX * JR_F32( 0.75 ) )
                    l_openGLESImageProperties:f_scaleY := JR_F32( l_openGLESImageProperties:f_scaleY * JR_F32( 0.75 ) )
                    IF l_image:getName_0():startsWith_1( Self:f_LEADERBOARD )
                        l_openGLESImage:f_openGLESImageTranslate := OpenGLESDeviceImageTranslate():jinit_OpenGLESDeviceImageTranslate_0()
                        l_openGLESDeviceImageTranslate := l_openGLESImage:f_openGLESImageTranslate
                        l_openGLESDeviceImageTranslate:f_translateX := JR_F32( JR_FDiv( JR_F32( JR_IDiv( JR_I32( - ( l_displayInfoSingleton:getLastWidth_0() ) ), 40 ) ), l_openGLESImageProperties:f_scaleX ) )
                    ENDIF
                    IF l_image:getName_0():startsWith_1( Self:f_LEADERBOARD )
                    ELSE
                        l_openGLESImageProperties:f_scaleX := JR_F32( 1.0 )
                        l_openGLESImageProperties:f_scaleY := JR_F32( 1.0 )
                    ENDIF
                ENDIF
                l_image := SwtOpenGLESImageBridge_jcls():asImage_1( l_openGLESImage )
            ENDIF
        ELSE
            IF ( l_originalImage2:isMutable_0() .AND. l_mutable )
                l_originalMutableImage := l_originalImage2
                IF ( l_originalMutableImage:getImage_0() != NIL )
                    l_imageData2 := l_originalMutableImage:f_image:getImageData_0()
                    l_imageData := l_imageData2:scaledTo_2( l_width, l_height )
                    l_image := SwtMutableImage():jinit_SwtMutableImage_1( SwtDeviceComponent_jcls():createImage_1( l_imageData ) )
                ELSE
                    l_image := SwtMutableImage():jinit_SwtMutableImage_2( l_originalMutableImage:getName_0(), PostLoadSwtMutableImageProcessor():jinit_PostLoadSwtMutableImageProcessor_1( l_originalMutableImage ) )
                ENDIF
            ELSE
                l_originalImmutableImage := l_originalImage2
                IF ( l_originalImmutableImage:getImage_0() != NIL )
                    l_imageData2 := l_originalImmutableImage:f_image:getImageData_0()
                    l_imageData := l_imageData2:scaledTo_2( l_width, l_height )
                    l_image := SwtImmutableImage():jinit_SwtImmutableImage_2( l_originalImage:getName_0(), SwtDeviceComponent_jcls():createImage_1( l_imageData ) )
                ELSE
                    l_image := SwtImmutableImage():jinit_SwtImmutableImage_2( l_originalImmutableImage:getName_0(), PostLoadSwtImmutableImageProcessor():jinit_PostLoadSwtImmutableImageProcessor_1( l_originalImmutableImage ) )
                ENDIF
            ENDIF
            l_image := SwtOpenGLESImageBridge_jcls():addImage_2( Self:f_openGLUtil, l_image )
        ENDIF
        RETURN l_image

    
METHOD createImageScale_3(l_originalImage, l_canvasScale, l_resize) CLASS ImageCopyUtil
   LOCAL l_newWidth, l_newHeight, l_image, l_originalImageData, l_mutableImage2, l_halfWidthDelta, l_halfHeightDelta, l_originalPixelArray, l_newPixelArray, l_width, l_height, l_i, jvforN91558, l_index, jvforN91708, l_index2, jvforN91716, l_originalImmutableImage, jvforN90404, jvforN90554, jvforN90562
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_originalImage
        ENDIF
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
        l_image := ::createImageWH_4( l_originalImage, l_newWidth, l_newHeight, .T. )
        IF l_image:isMutable_0()
            l_originalImageData := (l_originalImage:getImage_0()):getImageData_0()
            l_mutableImage2 := l_image
            l_halfWidthDelta := JR_IDiv( (JR_I32( l_newWidth - l_originalImage:getWidth_0() )), 2 )
            l_halfHeightDelta := JR_IDiv( (JR_I32( l_newHeight - l_originalImage:getHeight_0() )), 2 )
            l_originalPixelArray := JR_NewArray( JR_I32( l_originalImage:getWidth_0() * l_originalImage:getHeight_0() ), 0 )
            l_newPixelArray := JR_NewArray( JR_I32( l_image:getWidth_0() * l_image:getHeight_0() ), 0 )
            l_width := l_originalImage:getWidth_0()
            l_height := l_originalImage:getHeight_0()
            l_i := 0
            jvforN91558 := .T.
            DO WHILE IIF( jvforN91558, ( jvforN91558 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_height ) )
                l_originalImageData:getPixels_5( 0, l_i, l_width, l_originalPixelArray, (JR_I32( l_i * l_width )) )
            ENDDO
            l_index := l_halfWidthDelta
            jvforN91708 := .T.
            DO WHILE IIF( jvforN91708, ( jvforN91708 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
                l_index2 := l_halfHeightDelta
                jvforN91716 := .T.
                DO WHILE IIF( jvforN91716, ( jvforN91716 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                    l_newPixelArray[ JR_I32( l_index + (JR_I32( l_index2 * l_width )) ) + 1 ] := l_originalPixelArray[ JR_I32( (JR_I32( l_index - l_halfWidthDelta )) + (JR_I32( (JR_I32( l_index2 - l_halfHeightDelta )) * l_width )) ) + 1 ]
                ENDDO
            ENDDO
            (l_mutableImage2:getImage_0()):getImageData_0():setPixels_5( 0, 0, l_image:getWidth_0(), l_newPixelArray, 0 )
            RETURN l_image
        ELSE
            l_originalImmutableImage := l_image
            l_originalImageData := (l_originalImage:getImage_0()):getImageData_0()
            l_halfWidthDelta := JR_IDiv( (JR_I32( l_newWidth - l_originalImage:getWidth_0() )), 2 )
            l_halfHeightDelta := JR_IDiv( (JR_I32( l_newHeight - l_originalImage:getHeight_0() )), 2 )
            l_originalPixelArray := JR_NewArray( JR_I32( l_originalImage:getWidth_0() * l_originalImage:getHeight_0() ), 0 )
            l_newPixelArray := JR_NewArray( JR_I32( l_image:getWidth_0() * l_image:getHeight_0() ), 0 )
            l_width := l_originalImage:getWidth_0()
            l_height := l_originalImage:getHeight_0()
            l_i := 0
            jvforN90404 := .T.
            DO WHILE IIF( jvforN90404, ( jvforN90404 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_height ) )
                l_originalImageData:getPixels_5( 0, l_i, l_width, l_originalPixelArray, (JR_I32( l_i * l_width )) )
            ENDDO
            l_index := l_halfWidthDelta
            jvforN90554 := .T.
            DO WHILE IIF( jvforN90554, ( jvforN90554 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_width ) )
                l_index2 := l_halfHeightDelta
                jvforN90562 := .T.
                DO WHILE IIF( jvforN90562, ( jvforN90562 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_height ) )
                    l_newPixelArray[ JR_I32( l_index + (JR_I32( l_index2 * l_width )) ) + 1 ] := l_originalPixelArray[ JR_I32( (JR_I32( l_index - l_halfWidthDelta )) + (JR_I32( (JR_I32( l_index2 - l_halfHeightDelta )) * l_width )) ) + 1 ]
                ENDDO
            ENDDO
            (l_originalImmutableImage:getImage_0()):getImageData_0():setPixels_5( 0, 0, l_image:getWidth_0(), l_newPixelArray, 0 )
            RETURN l_image
        ENDIF
    RETURN NIL



