// Generated Code Do Not Modify
// package views.admin.inventory
#include "hbclass.ch"

CREATE CLASS InventoryUploadMediaUtil INHERIT JObject
   VAR f_logUtil
   VAR f_mediaUtil
   VAR f_LARGEWIDTH INIT 0
   VAR f_LARGEHEIGHT INIT 0
   VAR f_MEDIUMWIDTH INIT 0
   VAR f_MEDIUMHEIGHT INIT 0
   VAR f_SMALLWIDTH INIT 0
   VAR f_SMALLHEIGHT INIT 0
   VAR f_SMALL
   VAR f_MEDIUM
   VAR f_LARGE
   VAR f_storeFrontInterface
   VAR f_itemInterface
   METHOD initFields_InventoryUploadMediaUtil()
   METHOD jinit_InventoryUploadMediaUtil_2(l_storeFrontInterface, l_itemInterface)
   METHOD saveFiles_3(l_byteArray, l_fileName, l_mediaData)
   METHOD setFileNames_1(l_fileName)
ENDCLASS

CREATE CLASS InventoryUploadMediaUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryUploadMediaUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryUploadMediaUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryUploadMediaUtil_jstatics
   RETURN Self

METHOD initFields_InventoryUploadMediaUtil() CLASS InventoryUploadMediaUtil
   InventoryUploadMediaUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_mediaUtil := MediaUtil_jcls():getInstance_0()
    ::f_LARGEWIDTH := 1024
    ::f_LARGEHEIGHT := 1024
    ::f_MEDIUMWIDTH := 256
    ::f_MEDIUMHEIGHT := 256
    ::f_SMALLWIDTH := 128
    ::f_SMALLHEIGHT := 128
    ::f_SMALL := e"Small"
    ::f_MEDIUM := e"Medium"
    ::f_LARGE := e"Large"
   RETURN Self

    
METHOD jinit_InventoryUploadMediaUtil_2(l_storeFrontInterface, l_itemInterface) CLASS InventoryUploadMediaUtil
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryUploadMediaUtil()
        Self:f_storeFrontInterface := l_storeFrontInterface
        Self:f_itemInterface := l_itemInterface
   RETURN Self

    
METHOD saveFiles_3(l_byteArray, l_fileName, l_mediaData) CLASS InventoryUploadMediaUtil
   LOCAL l_fileUtil, l_stringBuffer, l_fullPath, l_imageDirectoryFile, l_originalImageFile, l_uploadMedia, l_isMediaSupported, l_defaultMediaData, l_isMediaResizable, l_isConvertable, l_smallImageFile, l_mediumImageFile, l_largeImageFile, l_commonStrings
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( ( e"Start FileName: " + l_fileName ), Self, e"saveFiles()" )
        ENDIF
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_fileName )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Image File Name Was Null" ) ) )
        ENDIF
        l_fileUtil := FileUtil_jcls():getInstance_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getWebappPath_0() )
        l_stringBuffer:append_1( Self:f_storeFrontInterface:getCurrentHostNamePath_0() )
        l_stringBuffer:append_1( Self:f_itemInterface:getCategory_0() )
        l_fullPath := l_stringBuffer:toString_0()
        l_imageDirectoryFile := AbFile_jcls():createAbFile_1( l_fullPath )
        IF ( ! l_imageDirectoryFile:isDirectory_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to save file to non existant directory" ) ) )
        ENDIF
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_fullPath )
        l_stringBuffer:append_1( l_fileName )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
        l_stringBuffer:append_1( l_mediaData:getName_0() )
        l_originalImageFile := AbFile_jcls():createAbFile_1( l_stringBuffer:toString_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( ( e"Saving Original Image: " + JR_Str( l_originalImageFile ) ), Self, e"saveFiles()" )
        ENDIF
        l_originalImageFile:createNewFile_0()
        l_fileUtil:write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray ), l_originalImageFile )
        l_uploadMedia := UploadMediaSingleton_jcls():getInstance_0()
        l_isMediaSupported := ( l_uploadMedia:isWriterSupported_1( l_mediaData:getName_0() ) .OR. l_uploadMedia:isReaderSupported_1( l_mediaData:getName_0() ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            l_stringBuffer:append_1( e"Is Image Type: " )
            l_stringBuffer:append_1( l_mediaData:getName_0() )
            l_stringBuffer:append_1( e" supported: " )
            l_stringBuffer:appendboolean_1( l_isMediaSupported )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"saveFiles()" )
        ENDIF
        l_defaultMediaData := MediaData_jcls():getDefault_0()
        ::setFileNames_1( l_fileName )
        IF l_isMediaSupported
            l_isMediaResizable := l_uploadMedia:isWriterMedia_2( l_mediaData:getName_0(), MediaTypeData_jcls():getInstance_0():f_RESIZABLE_MEDIA )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                l_stringBuffer:append_1( e"Is " )
                l_stringBuffer:append_1( l_mediaData:toString_0() )
                l_stringBuffer:append_1( e" Image Resize Supported:" )
                l_stringBuffer:appendboolean_1( l_uploadMedia:isSupported_1( l_mediaData:getName_0() ) )
                l_stringBuffer:append_1( e" WriterMedia: " )
                l_stringBuffer:appendboolean_1( l_isMediaResizable )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"saveFiles()" )
            ENDIF
            IF l_isMediaResizable
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                    Self:f_logUtil:putF_3( ( e"Saving Small Image: " + Self:f_itemInterface:getSmallImage_0() ), Self, e"saveFiles()" )
                ENDIF
                Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getSmallImage_0(), l_fullPath, l_mediaData, Self:f_SMALLWIDTH, Self:f_SMALLHEIGHT )
                Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getMediumImage_0(), l_fullPath, l_mediaData, Self:f_MEDIUMWIDTH, Self:f_MEDIUMHEIGHT )
                Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getLargeImage_0(), l_fullPath, l_mediaData, Self:f_LARGEWIDTH, Self:f_LARGEHEIGHT )
            ELSE
                l_isConvertable := l_mediaData:isConvertableTo_1( l_defaultMediaData )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"Converting: " )
                    l_stringBuffer:append_1( l_defaultMediaData:getName_0() )
                    l_stringBuffer:append_1( e" into " )
                    l_stringBuffer:append_1( l_mediaData:getName_0() )
                    l_stringBuffer:append_1( e" if Convertable is it: " )
                    l_stringBuffer:appendboolean_1( l_isConvertable )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"saveFiles()" )
                ENDIF
                IF l_isConvertable
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
                        Self:f_logUtil:putF_3( ( e"Saving Small Image: " + Self:f_itemInterface:getSmallImage_0() ), Self, e"saveFiles()" )
                    ENDIF
                    Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getSmallImage_0(), l_fullPath, l_defaultMediaData, Self:f_SMALLWIDTH, Self:f_SMALLHEIGHT )
                    Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getMediumImage_0(), l_fullPath, l_defaultMediaData, Self:f_MEDIUMWIDTH, Self:f_MEDIUMHEIGHT )
                    Self:f_mediaUtil:saveImageFile_6( l_originalImageFile, Self:f_itemInterface:getLargeImage_0(), l_fullPath, l_defaultMediaData, Self:f_LARGEWIDTH, Self:f_LARGEHEIGHT )
                ELSE
                    l_smallImageFile := AbFile_jcls():createAbFile_1( Self:f_itemInterface:getSmallImage_0() )
                    l_smallImageFile:createNewFile_0()
                    l_fileUtil:write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray ), l_smallImageFile )
                    l_mediumImageFile := AbFile_jcls():createAbFile_1( Self:f_itemInterface:getMediumImage_0() )
                    l_smallImageFile:createNewFile_0()
                    l_fileUtil:write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray ), l_mediumImageFile )
                    l_largeImageFile := AbFile_jcls():createAbFile_1( Self:f_itemInterface:getSmallImage_0() )
                    l_largeImageFile:createNewFile_0()
                    l_fileUtil:write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_byteArray ), l_largeImageFile )
                ENDIF
            ENDIF
        ENDIF
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_END, Self, e"saveFiles()" )
        ENDIF
        RETURN Self:f_itemInterface

    
METHOD setFileNames_1(l_fileName) CLASS InventoryUploadMediaUtil
   LOCAL l_stringBuffer, l_END, l_newImageFileName
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( Self:f_itemInterface:getId_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_EXTENSION_SEP )
        l_stringBuffer:append_1( MediaData_jcls():getDefault_0():getName_0() )
        l_END := l_stringBuffer:toString_0()
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_fileName )
        l_stringBuffer:append_1( Self:f_SMALL )
        l_stringBuffer:append_1( l_END )
        l_newImageFileName := l_stringBuffer:toString_0()
        Self:f_itemInterface:setSmallImage_1( l_newImageFileName )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_fileName )
        l_stringBuffer:append_1( Self:f_MEDIUM )
        l_stringBuffer:append_1( l_END )
        l_newImageFileName := l_stringBuffer:toString_0()
        Self:f_itemInterface:setMediumImage_1( l_newImageFileName )
        l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
        l_stringBuffer:append_1( l_fileName )
        l_stringBuffer:append_1( Self:f_LARGE )
        l_stringBuffer:append_1( l_END )
        l_newImageFileName := l_stringBuffer:toString_0()
        Self:f_itemInterface:setLargeImage_1( l_newImageFileName )
    RETURN NIL



