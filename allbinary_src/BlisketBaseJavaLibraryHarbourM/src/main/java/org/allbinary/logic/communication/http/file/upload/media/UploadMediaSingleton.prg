// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload.media
#include "hbclass.ch"

CREATE CLASS UploadMediaSingleton INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_readerFileTypesHashMap
   VAR f_writerFileTypesHashMap
   METHOD initFields_UploadMediaSingleton()
   METHOD jinit_UploadMediaSingleton_0()
   METHOD isReaderSupported_1(l_mediaFileType)
   METHOD isWriterSupported_1(l_mediaFileType)
   METHOD isSupported_1(l_mediaFileType)
   METHOD isMedia_2(l_mediaFileType, l_aMediaType)
   METHOD isReaderMedia_2(l_mediaFileType, l_aMediaType)
   METHOD isWriterMedia_2(l_mediaFileType, l_aMediaType)
   METHOD isMedia_3(l_mediaFileType, l_aMediaType, l_hashMap)
ENDCLASS

CREATE CLASS UploadMediaSingleton_jstatics
   VAR f_uploadMedia
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UploadMediaSingleton_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UploadMediaSingleton_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UploadMediaSingleton_jstatics
   RETURN Self

METHOD initFields_UploadMediaSingleton() CLASS UploadMediaSingleton
   UploadMediaSingleton_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_UploadMediaSingleton_0() CLASS UploadMediaSingleton
   LOCAL l_hashMap, l_set, l_mediaDataNameArray, l_size, l_index, jvforN70021, l_mediaDataName, l_mediaData, l_mediaIOUtil, l_RESIZABLE_MEDIA, l_readerFileTypes, jvforN70427, l_writerFileTypes, jvforN70615, l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_UploadMediaSingleton()
        Self:f_readerFileTypesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_writerFileTypesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap := MediaData_jcls():toHashMap_0()
        l_set := l_hashMap:keySet_0()
        l_mediaDataNameArray := l_set:toArray_0()
        l_size := Len( l_mediaDataNameArray )
        l_index := 0
        jvforN70021 := .T.
        DO WHILE IIF( jvforN70021, ( jvforN70021 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_mediaDataName := l_mediaDataNameArray[ l_index + 1 ]
            l_mediaData := l_hashMap:get_1( l_mediaDataName )
            Self:f_readerFileTypesHashMap:put_2( l_mediaData:getName_0(), l_mediaData:getType_0() )
        ENDDO
        l_mediaIOUtil := MediaIOUtil_jcls():getInstance_0()
        l_RESIZABLE_MEDIA := MediaTypeData_jcls():getInstance_0():f_RESIZABLE_MEDIA
        l_readerFileTypes := l_mediaIOUtil:getReaderFormatNames_0()
        l_index := 0
        jvforN70427 := .T.
        DO WHILE IIF( jvforN70427, ( jvforN70427 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_readerFileTypes ) ) )
            Self:f_readerFileTypesHashMap:put_2( l_readerFileTypes[ l_index + 1 ], l_RESIZABLE_MEDIA )
        ENDDO
        l_writerFileTypes := l_mediaIOUtil:getWriterFormatNames_0()
        l_index := 0
        jvforN70615 := .T.
        DO WHILE IIF( jvforN70615, ( jvforN70615 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_writerFileTypes ) ) )
            Self:f_writerFileTypesHashMap:put_2( l_writerFileTypes[ l_index + 1 ], l_RESIZABLE_MEDIA )
        ENDDO
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Supported Media Readers: " )
            l_stringBuffer:append_1( Self:f_readerFileTypesHashMap:toString_0() )
            l_stringBuffer:append_1( e" Writers: " )
            l_stringBuffer:append_1( Self:f_writerFileTypesHashMap:toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getInstance_0() CLASS UploadMediaSingleton_jstatics
        IF ( UploadMediaSingleton_jcls():f_uploadMedia == NIL )
            UploadMediaSingleton_jcls():f_uploadMedia := UploadMediaSingleton():jinit_UploadMediaSingleton_0()
        ENDIF
        RETURN UploadMediaSingleton_jcls():f_uploadMedia

    
METHOD isReaderSupported_1(l_mediaFileType) CLASS UploadMediaSingleton
        RETURN Self:f_readerFileTypesHashMap:containsKey_1( l_mediaFileType )

    
METHOD isWriterSupported_1(l_mediaFileType) CLASS UploadMediaSingleton
        RETURN Self:f_readerFileTypesHashMap:containsKey_1( l_mediaFileType )

    
METHOD isSupported_1(l_mediaFileType) CLASS UploadMediaSingleton
        RETURN ( ::isReaderSupported_1( l_mediaFileType ) .AND. ::isWriterSupported_1( l_mediaFileType ) )

    
METHOD isMedia_2(l_mediaFileType, l_aMediaType) CLASS UploadMediaSingleton
        RETURN ( ::isReaderMedia_2( l_mediaFileType, l_aMediaType ) .AND. ::isWriterMedia_2( l_mediaFileType, l_aMediaType ) )

    
METHOD isReaderMedia_2(l_mediaFileType, l_aMediaType) CLASS UploadMediaSingleton
        RETURN ::isMedia_3( l_mediaFileType, l_aMediaType, Self:f_readerFileTypesHashMap )

    
METHOD isWriterMedia_2(l_mediaFileType, l_aMediaType) CLASS UploadMediaSingleton
        RETURN ::isMedia_3( l_mediaFileType, l_aMediaType, Self:f_writerFileTypesHashMap )

    
METHOD isMedia_3(l_mediaFileType, l_aMediaType, l_hashMap) CLASS UploadMediaSingleton
   LOCAL l_mediaType
        IF l_hashMap:containsKey_1( l_mediaFileType )
            l_mediaType := l_hashMap:get_1( l_mediaFileType )
            IF ( l_mediaType:compareTo_1( l_aMediaType ) == 0 )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



