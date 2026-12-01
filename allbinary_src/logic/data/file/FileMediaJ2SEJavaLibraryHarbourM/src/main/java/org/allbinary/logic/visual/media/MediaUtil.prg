// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS MediaUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_MediaUtil()
   METHOD jinit_MediaUtil_0()
   METHOD saveImageFile_6(l_originalImageFile, l_newImageFileName, l_category, l_mediaData, l_newWidth, l_newHeight)
ENDCLASS

CREATE CLASS MediaUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getImageBufferPropertyHashMap_1(l_bufferedImage)
ENDCLASS

FUNCTION MediaUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaUtil_jstatics
    ::f_instance := MediaUtil():jinit_MediaUtil_0()
   RETURN Self

METHOD initFields_MediaUtil() CLASS MediaUtil
   MediaUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS MediaUtil_jstatics
        RETURN MediaUtil_jcls():f_instance

    
METHOD jinit_MediaUtil_0() CLASS MediaUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MediaUtil()
   RETURN Self

    
METHOD saveImageFile_6(l_originalImageFile, l_newImageFileName, l_category, l_mediaData, l_newWidth, l_newHeight) CLASS MediaUtil
   LOCAL l_bufferedImage, l_hashMap, l_imageFile, l_imageUtil, l_newBufferedImage, l_isWritten, l_commonLabels, l_stringBuffer
        IF ( ( l_originalImageFile == NIL ) .OR. ( ! l_originalImageFile:isFile_0() ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Original Image File Does Not Exist." ) ) )
        ENDIF
        l_bufferedImage := ImageIOUtil_jcls():read_1( l_originalImageFile )
        IF ( l_bufferedImage == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to find ImageReader for this file." ) ) )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_hashMap := ::getImageBufferPropertyHashMap_1( l_bufferedImage )
            Self:f_logUtil:putF_3( ( e"Image Properties: " + l_hashMap:toString_0() ), Self, e"saveImageFile()" )
        ENDIF
        l_imageFile := AbFile_jcls():createAbFile_1( ( l_category + l_newImageFileName ) )
        l_imageFile:createNewFile_0()
        l_imageUtil := ImageUtil_jcls():getInstance_0()
        l_newBufferedImage := l_imageUtil:createBufferedImageForSave_3( l_bufferedImage, l_newWidth, l_newHeight )
        l_isWritten := ImageIOUtil_jcls():write_3( l_newBufferedImage, l_mediaData:getName_0(), l_imageFile )
        IF ( ! l_isWritten )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to write." ) ) )
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_commonLabels := CommonLabels_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Get Path: " )
            l_stringBuffer:append_1( l_originalImageFile:getPath_0() )
            l_stringBuffer:append_1( e"\nNewImageFileName: " )
            l_stringBuffer:append_1( l_newImageFileName )
            l_stringBuffer:append_1( e"\nCategory: " )
            l_stringBuffer:append_1( l_category )
            l_stringBuffer:append_1( e"\nSave File Type: " )
            l_stringBuffer:append_1( l_mediaData:getName_0() )
            l_stringBuffer:append_1( e"\nNew" ):append_1( l_commonLabels:f_WIDTH_LABEL )
            l_stringBuffer:appendint_1( l_newWidth )
            l_stringBuffer:append_1( e"\nNew" ):append_1( l_commonLabels:f_HEIGHT_LABEL )
            l_stringBuffer:appendint_1( l_newHeight )
            l_stringBuffer:append_1( e"\nFile Length: " )
            l_stringBuffer:appendlong_1( l_originalImageFile:length_0() )
            l_stringBuffer:append_1( e"\nNew File Length: " )
            l_stringBuffer:appendlong_1( l_imageFile:length_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"saveImageFile()" )
        ENDIF
    RETURN NIL

    
METHOD getImageBufferPropertyHashMap_1(l_bufferedImage) CLASS MediaUtil_jstatics
   LOCAL l_hashMap, l_propertyStringArray, l_index, jvforN73772, l_propertyObject
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_propertyStringArray := l_bufferedImage:getPropertyNames_0()
        IF ( l_propertyStringArray != NIL )
            l_index := 0
            jvforN73772 := .T.
            DO WHILE IIF( jvforN73772, ( jvforN73772 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_propertyStringArray ) ) )
                l_propertyObject := l_bufferedImage:getProperty_1( l_propertyStringArray[ l_index + 1 ] )
                l_hashMap:put_2( l_propertyStringArray[ l_index + 1 ], l_propertyObject:toString_0() )
            ENDDO
        ENDIF
        RETURN l_hashMap



