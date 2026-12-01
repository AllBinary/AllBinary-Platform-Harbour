// Generated Code Do Not Modify
// package org.allbinary.input.media.image.capture
#include "hbclass.ch"

CREATE CLASS CapturedImageInputOutput INHERIT JObject
   VAR f_logUtil
   METHOD initFields_CapturedImageInputOutput()
   METHOD jifaces()
   METHOD jinit_CapturedImageInputOutput_0()
   METHOD save_1(l_frame)
   METHOD save_2(l_bufferedImage, l_frame)
ENDCLASS

CREATE CLASS CapturedImageInputOutput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CapturedImageInputOutput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapturedImageInputOutput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapturedImageInputOutput_jstatics
   RETURN Self

METHOD initFields_CapturedImageInputOutput() CLASS CapturedImageInputOutput
   CapturedImageInputOutput_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CapturedImageInputOutput
   RETURN " ImageIOInterface " + ::JObject:jifaces()

METHOD jinit_CapturedImageInputOutput_0() CLASS CapturedImageInputOutput
   ::JObject:jinit_JObject_0()
   ::initFields_CapturedImageInputOutput()
   RETURN Self

    
METHOD save_1(l_frame) CLASS CapturedImageInputOutput
   LOCAL l_commonStrings, l_capturedBufferedImageCacheable
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_capturedBufferedImageCacheable := ((CapturedBufferedImagesCacheSingleton_jcls():getInstance_0()):get_1( l_frame ))
        Self:f_logUtil:putF_3( (( e"Saving: " + l_capturedBufferedImageCacheable:toString_0() )), Self, l_commonStrings:f_SAVE )
        ::save_2( l_capturedBufferedImageCacheable:getBufferedImage_0(), l_frame )
    RETURN NIL

    
METHOD save_2(l_bufferedImage, l_frame) CLASS CapturedImageInputOutput
   LOCAL l_commonStrings, l_imageUtil, l_filePathStringBuffer, l_filePath, l_imagePersistanceUtil
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_imageUtil := ImageUtil_jcls():getInstance_0()
        l_filePathStringBuffer := StringMaker():jinit_StringMaker_0()
        l_filePathStringBuffer:append_1( ImageOutputData_jcls():f_SAVE_PATH )
        l_filePathStringBuffer:append_1( LongUtil_jcls():fillIn_1( l_frame:toString_0() ) )
        l_filePathStringBuffer:append_1( MediaDataFactory_jcls():getInstance_0():f_JPG:getExtension_0() )
        l_filePath := l_filePathStringBuffer:toString_0()
        Self:f_logUtil:putF_3( (( ( e"Image File Path: " + l_filePath ) + l_imageUtil:toString_1( l_bufferedImage ) )), Self, l_commonStrings:f_SAVE )
        l_imagePersistanceUtil := ImagePersistanceUtil_jcls():getInstance_0()
        l_imagePersistanceUtil:saveWithImageIO_2( l_filePath, l_bufferedImage )
    RETURN NIL



