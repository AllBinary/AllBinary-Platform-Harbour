// Generated Code Do Not Modify
// package org.allbinary.media.image.comparison
#include "hbclass.ch"

CREATE CLASS ComparisonImageInputOutput INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ComparisonImageInputOutput METHOD jm1()
   METHOD jifaces()
   METHOD jinit_ComparisonImageInputOutput_0()
   METHOD save_1(l_frame)
   METHOD save_2(l_imageComparisonResult, l_frame)
ENDCLASS

CREATE CLASS ComparisonImageInputOutput_jstatics
   VAR f_ROOT_NAME INIT e"_Changed_"
   METHOD jclinit()
ENDCLASS

FUNCTION ComparisonImageInputOutput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ComparisonImageInputOutput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ComparisonImageInputOutput_jstatics
   RETURN Self

METHOD jm1() CLASS ComparisonImageInputOutput
   ComparisonImageInputOutput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ComparisonImageInputOutput
   RETURN " ImageIOInterface " + ::JObject:jifaces()

    
METHOD jinit_ComparisonImageInputOutput_0() CLASS ComparisonImageInputOutput
   ::JObject:jinit_JObject_0()
   ::initFields_ComparisonImageInputOutput()
   RETURN Self

    
METHOD save_1(l_frame) CLASS ComparisonImageInputOutput
   LOCAL l_commonStrings, l_imageComparisonResultFrameCacheable, l_imageComparisonResult
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        IF ( l_frame > 0 )
            l_imageComparisonResultFrameCacheable := (ImageComparisonResultCacheSingleton_jcls():getInstance_0()):get_1( l_frame )
            IF ( l_imageComparisonResultFrameCacheable != NIL )
                l_imageComparisonResult := l_imageComparisonResultFrameCacheable:getImageComparisonResult_0()
                ::save_2( l_imageComparisonResult, l_imageComparisonResultFrameCacheable:getFrame_0() )
            ELSE
                Self:f_logUtil:putF_3( ( e"Comparison Results Not Available for Output: " + JR_Str( l_frame ) ), Self, l_commonStrings:f_SAVE )
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( ( e"No Comparison Results: for first frame: " + JR_Str( l_frame ) ), Self, l_commonStrings:f_SAVE )
        ENDIF
    RETURN NIL

    
METHOD save_2(l_imageComparisonResult, l_frame) CLASS ComparisonImageInputOutput
   LOCAL l_commonStrings, l_filePathStringBuffer, l_filePathStringBuffer1, l_filePath1, l_filePathStringBuffer2, l_filePath2, l_bufferedImageCacheables, l_bufferedImageArray, l_imagePersistanceUtil
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_filePathStringBuffer := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer:append_1( ImageOutputData_jcls():f_SAVE_PATH )
        l_filePathStringBuffer:append_1( LongUtil_jcls():fillIn_1( l_frame:toString_0() ) )
        l_filePathStringBuffer:append_1( ComparisonImageInputOutput_jcls():f_ROOT_NAME )
        l_filePathStringBuffer1 := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer1:append_1( l_filePathStringBuffer:toString_0() )
        l_filePathStringBuffer1:append_1( e"_1" )
        l_filePathStringBuffer1:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        l_filePath1 := l_filePathStringBuffer1:toString_0()
        l_filePathStringBuffer2 := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer2:append_1( l_filePathStringBuffer:toString_0() )
        l_filePathStringBuffer2:append_1( e"_2" )
        l_filePathStringBuffer2:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        l_filePath2 := l_filePathStringBuffer2:toString_0()
        l_bufferedImageCacheables := ChangedPixelsUtil_jcls():generateBufferedImageChacheables_1( l_imageComparisonResult )
        Self:f_logUtil:putF_3( ( e"Comparison Image File Path 1: " + l_filePath1 ), Self, l_commonStrings:f_SAVE )
        Self:f_logUtil:putF_3( ( e"Comparison Image File Path 2: " + l_filePath2 ), Self, l_commonStrings:f_SAVE )
        l_bufferedImageArray := JR_NewArray( 2, NIL )
        l_bufferedImageArray[ 1 ] := l_bufferedImageCacheables[ 1 ]:getBufferedImage_0()
        l_bufferedImageArray[ 2 ] := l_bufferedImageCacheables[ 2 ]:getBufferedImage_0()
        l_imagePersistanceUtil := ImagePersistanceUtil_jcls():getInstance_0()
        l_imagePersistanceUtil:saveWithImageIO_2( l_filePath1, l_bufferedImageArray[ 1 ] )
        l_imagePersistanceUtil:saveWithImageIO_2( l_filePath2, l_bufferedImageArray[ 2 ] )
    RETURN NIL



