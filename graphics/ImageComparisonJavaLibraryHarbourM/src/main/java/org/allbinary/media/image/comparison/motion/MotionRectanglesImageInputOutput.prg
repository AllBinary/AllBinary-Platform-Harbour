// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison.motion
#include "hbclass.ch"

CREATE CLASS MotionRectanglesImageInputOutput INHERIT JObject
   VAR f_logUtil
   VAR f_NUMBER_OF_IMAGES INIT 0
   MESSAGE initFields_MotionRectanglesImageInputOutput METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_MotionRectanglesImageInputOutput_0 METHOD jm2()
   METHOD save_1(l_frame)
   METHOD save_2(l_motionRectangles, l_frame)
ENDCLASS

CREATE CLASS MotionRectanglesImageInputOutput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MotionRectanglesImageInputOutput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MotionRectanglesImageInputOutput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MotionRectanglesImageInputOutput_jstatics
   RETURN Self

METHOD jm1() CLASS MotionRectanglesImageInputOutput
   MotionRectanglesImageInputOutput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_NUMBER_OF_IMAGES := 1
   RETURN Self

METHOD jifaces() CLASS MotionRectanglesImageInputOutput
   RETURN " ImageIOInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS MotionRectanglesImageInputOutput
   ::JObject:jinit_JObject_0()
   ::initFields_MotionRectanglesImageInputOutput()
   RETURN Self

    
METHOD save_1(l_frame) CLASS MotionRectanglesImageInputOutput
   LOCAL l_commonStrings, l_motionRectanglesResultsFrameCacheable, l_motionRectangles
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_motionRectanglesResultsFrameCacheable := (AllMotionRectanglesResultsCacheSingleton_jcls():getInstance_0()):get_1( l_frame )
        IF ( l_motionRectanglesResultsFrameCacheable != NIL )
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable:getMotionRectangles_0()
            ::save_2( l_motionRectangles, l_frame )
            l_motionRectanglesResultsFrameCacheable := (ConsolidatedMotionRectanglesResu_a011731c85_jcls():getInstance_0()):get_1( l_frame )
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable:getMotionRectangles_0()
            ::save_2( l_motionRectangles, l_frame )
            l_motionRectanglesResultsFrameCacheable := (ConstrainedMotionRectanglesResul_ec7672f274_jcls():getInstance_0()):get_1( l_frame )
            l_motionRectangles := l_motionRectanglesResultsFrameCacheable:getMotionRectangles_0()
            ::save_2( l_motionRectangles, l_frame )
        ELSE
            Self:f_logUtil:putF_3( ( e"No Motion Rectangle Results for Frame: " + JR_Str( l_frame ) ), Self, l_commonStrings:f_SAVE )
        ENDIF
    RETURN NIL

    
METHOD save_2(l_motionRectangles, l_frame) CLASS MotionRectanglesImageInputOutput
   LOCAL l_commonStrings, l_filePathStringBuffer, l_filePathStringBuffer1, l_filePathStringBuffer2, l_filePathStringBuffer3, l_bufferedImageCacheables, l_imageComparisonInfo, l_originalBufferedImage, l_bufferedImageInfo, l_poolInterface, l_index, jvforN72821, l_bufferedImageGraphicsArray, jvforN73222, l_rectangelList, l_size, l_index2, jvforN73460, l_motionRectangle, l_rectangle, jvforN73577, l_imagePersistanceUtil
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_filePathStringBuffer := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer:append_1( ImageOutputData_jcls():f_SAVE_PATH )
        l_filePathStringBuffer:append_1( LongUtil_jcls():fillIn_1( l_frame:toString_0() ) )
        l_filePathStringBuffer:append_1( e"_" )
        l_filePathStringBuffer:append_1( l_motionRectangles:getName_0() )
        l_filePathStringBuffer1 := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer1:append_1( l_filePathStringBuffer:toString_0() )
        l_filePathStringBuffer1:append_1( e"_1" )
        l_filePathStringBuffer1:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        l_filePathStringBuffer2 := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer2:append_1( l_filePathStringBuffer:toString_0() )
        l_filePathStringBuffer2:append_1( e"_2" )
        l_filePathStringBuffer2:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        l_filePathStringBuffer3 := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer3:append_1( l_filePathStringBuffer:toString_0() )
        l_filePathStringBuffer3:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        Self:f_logUtil:putF_3( ( e"Motion Image File Path 1: " + l_filePathStringBuffer1:toString_0() ), Self, l_commonStrings:f_SAVE )
        Self:f_logUtil:putF_3( ( e"Motion Image File Path 2: " + l_filePathStringBuffer2:toString_0() ), Self, l_commonStrings:f_SAVE )
        Self:f_logUtil:putF_3( ( e"Motion Image File Path 2: " + l_filePathStringBuffer3:toString_0() ), Self, l_commonStrings:f_SAVE )
        l_bufferedImageCacheables := JR_NewArray( Self:f_NUMBER_OF_IMAGES, NIL )
        l_imageComparisonInfo := l_motionRectangles:getImageComparisonResult_0()
        l_originalBufferedImage := l_imageComparisonInfo:getBufferedImages_0()[ 1 ]
        l_bufferedImageInfo := BufferedImageInfoFactory_jcls():getInstance_3( l_imageComparisonInfo:f_imageWidth, l_imageComparisonInfo:f_imageHeight, l_originalBufferedImage:getType_0() )
        l_poolInterface := BufferedImagePoolSingleton_jcls():getInstance_0()
        l_index := 0
        jvforN72821 := .T.
        DO WHILE IIF( jvforN72821, ( jvforN72821 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_NUMBER_OF_IMAGES ) )
            l_bufferedImageCacheables[ l_index + 1 ] := l_poolInterface:remove_1( l_bufferedImageInfo )
        ENDDO
        l_bufferedImageCacheables[ 1 ]:getBufferedImage_0():setData_1( l_imageComparisonInfo:getBufferedImages_0()[ 2 ]:getData_0() )
        IF ( Self:f_NUMBER_OF_IMAGES > 1 )
            l_bufferedImageCacheables[ 2 ]:getBufferedImage_0():setData_1( l_imageComparisonInfo:getBufferedImages_0()[ 2 ]:getData_0() )
        ENDIF
        l_bufferedImageGraphicsArray := NIL
        l_bufferedImageGraphicsArray := JR_NewArray( Self:f_NUMBER_OF_IMAGES, NIL )
        l_index := 0
        jvforN73222 := .T.
        DO WHILE IIF( jvforN73222, ( jvforN73222 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_NUMBER_OF_IMAGES ) )
            l_bufferedImageGraphicsArray[ l_index + 1 ] := l_bufferedImageCacheables[ l_index + 1 ]:getBufferedImage_0():getGraphics_0()
        ENDDO
        l_rectangelList := l_motionRectangles:getVector_0()
        l_size := l_rectangelList:size_0()
        l_index2 := 0
        jvforN73460 := .T.
        DO WHILE IIF( jvforN73460, ( jvforN73460 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size ) )
            l_motionRectangle := l_rectangelList:get_1( l_index2 )
            l_rectangle := l_motionRectangle:getRectangle_0()
            l_index := 0
            jvforN73577 := .T.
            DO WHILE IIF( jvforN73577, ( jvforN73577 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_NUMBER_OF_IMAGES ) )
                l_bufferedImageGraphicsArray[ l_index + 1 ]:setColor_1( Color_jcls():f_ORANGE )
                l_bufferedImageGraphicsArray[ l_index + 1 ]:drawRect_4( l_rectangle:f_x, l_rectangle:f_y, l_rectangle:f_width, l_rectangle:f_height )
            ENDDO
        ENDDO
        l_imagePersistanceUtil := ImagePersistanceUtil_jcls():getInstance_0()
        IF ( Self:f_NUMBER_OF_IMAGES > 1 )
            l_imagePersistanceUtil:saveWithImageIO_2( l_filePathStringBuffer1:toString_0(), l_bufferedImageCacheables[ 2 ]:getBufferedImage_0() )
        ENDIF
        l_imagePersistanceUtil:saveWithImageIO_2( l_filePathStringBuffer2:toString_0(), l_bufferedImageCacheables[ 1 ]:getBufferedImage_0() )
        IF ( Self:f_NUMBER_OF_IMAGES > 2 )
            l_imagePersistanceUtil:saveWithImageIO_2( l_filePathStringBuffer3:toString_0(), l_bufferedImageCacheables[ 3 ]:getBufferedImage_0() )
        ENDIF
    RETURN NIL



