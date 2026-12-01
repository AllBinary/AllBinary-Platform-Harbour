// Generated Code Do Not Modify
// package org.allbinary.media.image
#include "hbclass.ch"

CREATE CLASS ImageSwtRotationUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageUtil
   VAR f_gameFeatureFactory
   VAR f_features
   VAR f_NO_COPY
   METHOD initFields_ImageSwtRotationUtil()
   METHOD jinit_ImageSwtRotationUtil_0()
   METHOD getRotatedImage_2(l_bufferedImage, l_totalAngle)
   METHOD getRotatedImage2_4(l_bufferedImage, l_newBufferedImage, l_gc, l_angle)
   METHOD rotateImage_4(l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle)
   METHOD getRotatedImageSWT_4(l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle)
   METHOD getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle)
   METHOD createSpriteImage_1(l_bufferedImageArray)
ENDCLASS

CREATE CLASS ImageSwtRotationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ImageSwtRotationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageSwtRotationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageSwtRotationUtil_jstatics
    ::f_instance := ImageSwtRotationUtil():jinit_ImageSwtRotationUtil_0()
   RETURN Self

METHOD initFields_ImageSwtRotationUtil() CLASS ImageSwtRotationUtil
   ImageSwtRotationUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageUtil := ImageUtil_jcls():getInstance_0()
    ::f_gameFeatureFactory := GameFeatureFactory_jcls():getInstance_0()
    ::f_features := Features_jcls():getInstance_0()
    ::f_NO_COPY := e"SWT should not copy images after initial loading as the alpha is not honored"
   RETURN Self

    
METHOD getInstance_0() CLASS ImageSwtRotationUtil_jstatics
        RETURN ImageSwtRotationUtil_jcls():f_instance

    
METHOD jinit_ImageSwtRotationUtil_0() CLASS ImageSwtRotationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ImageSwtRotationUtil()
   RETURN Self

    
METHOD getRotatedImage_2(l_bufferedImage, l_totalAngle) CLASS ImageSwtRotationUtil
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_bufferedImage
        ENDIF
        RETURN l_bufferedImage

    
METHOD getRotatedImage2_4(l_bufferedImage, l_newBufferedImage, l_gc, l_angle) CLASS ImageSwtRotationUtil
        IF ( ! Self:f_features:isFeature_1( Self:f_gameFeatureFactory:f_POST_IMAGE_LOADING_MODIFICATION ) )
            Self:f_logUtil:putF_3( Self:f_NO_COPY, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            RETURN l_bufferedImage
        ENDIF
        RETURN l_bufferedImage

    
METHOD rotateImage_4(l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle) CLASS ImageSwtRotationUtil
        RETURN ::getRotatedImage2_4( l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle )

    
METHOD getRotatedImageSWT_4(l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle) CLASS ImageSwtRotationUtil
        RETURN ::getRotatedImage2_4( l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle )

    
METHOD getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle) CLASS ImageSwtRotationUtil
   LOCAL l_bufferedImageArray, l_angle, l_size, l_index, jvforN76495
        l_bufferedImageArray := JR_NewArray( l_numberOfFrames, NIL )
        l_angle := 0
        l_size := Len( l_bufferedImageArray )
        l_index := 0
        jvforN76495 := .T.
        DO WHILE IIF( jvforN76495, ( jvforN76495 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_angle := JR_I32( (JR_IDiv( l_totalAngle, l_size )) * l_index )
            l_bufferedImageArray[ l_index + 1 ] := ::getRotatedImage_2( l_bufferedImage, l_angle )
        ENDDO
        RETURN l_bufferedImageArray

    
METHOD createSpriteImage_1(l_bufferedImageArray) CLASS ImageSwtRotationUtil
   LOCAL l_columns, l_rows, l_size, l_firstBufferedImage, l_imageData, l_bufferedImage, l_gc, l_columnIndex, l_rowIndex, l_nextBufferedImage, l_index, jvforN77486
        l_columns := 9
        l_rows := 0
        l_size := Len( l_bufferedImageArray )
        IF ( l_size < l_columns )
            l_columns := l_size
        ENDIF
        l_rows := (JR_IDiv( l_size, l_columns ))
        IF ( JR_IRem( l_size, l_columns ) != 0 )
            l_rows++
        ENDIF
        l_firstBufferedImage := l_bufferedImageArray[ 1 ]
        l_imageData := l_firstBufferedImage:getImageData_0()
        l_bufferedImage := Self:f_imageUtil:create_2( JR_I32( l_imageData:f_width * l_columns ), JR_I32( l_imageData:f_height * l_rows ) )
        l_gc := GC():jinit_GC_1( l_bufferedImage )
        l_gc:setAntialias_1( SWT_jcls():f_ON )
        l_gc:setInterpolation_1( SWT_jcls():f_HIGH )
        l_columnIndex := 0
        l_rowIndex := 0
        l_nextBufferedImage := NIL
        l_index := 0
        jvforN77486 := .T.
        DO WHILE IIF( jvforN77486, ( jvforN77486 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( ( JR_IDiv( l_index, 9 ) != 0 ) .AND. ( JR_IRem( l_index, 9 ) == 0 ) )
                l_rowIndex++
                l_columnIndex := 0
            ENDIF
            l_nextBufferedImage := l_bufferedImageArray[ l_index + 1 ]
            l_imageData := l_nextBufferedImage:getImageData_0()
            l_gc:drawImage_9( l_bufferedImage, 0, 0, l_bufferedImage:getBounds_0():f_width, l_bufferedImage:getBounds_0():f_height, JR_I32( l_imageData:f_width * l_columnIndex ), JR_I32( l_imageData:f_height * l_rowIndex ), l_imageData:f_width, l_imageData:f_height )
            l_columnIndex++
        ENDDO
        l_gc:dispose_0()
        RETURN l_bufferedImage



