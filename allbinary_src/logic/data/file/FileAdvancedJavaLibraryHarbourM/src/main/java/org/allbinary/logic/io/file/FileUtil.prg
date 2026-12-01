// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileUtil INHERIT JObject
   VAR f_logUtil
   VAR f_directory
   VAR f_logConfigTypeFactory
   VAR f_commonStrings
   VAR f_streamUtil
   VAR f_WRITE_LABEL
   VAR f_DATA_LABEL
   VAR f_WRITE_METHOD
   METHOD initFields_FileUtil()
   METHOD jinit_FileUtil_0()
   METHOD write_2_InputStream_AbFile(l_inputStream, l_file)
   METHOD write_2_InputStream_AbDataOutputStream(l_inputStream, l_dataOutputStream)
   METHOD write_3(l_inputStream, l_dataOutputStream, l_buffer)
   METHOD copy_2_AbFileInputStream_AbDataOutputStream(l_dataInputStream, l_dataOutputStream)
   METHOD fixPath_4(l_file, l_path, l_realPath, l_cloud)
   METHOD copyToCloud_4_AbFile_AbPath_AbPath_String(l_file, l_path, l_realPath, l_cloud)
   METHOD copyToCloud_6(l_file, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll)
   METHOD copyToCloud_2(l_file, l_outFile)
   METHOD copyToCloud_4_AbFile_AbFile_boolean_boolean(l_file, l_outFile, l_overwriteNewer, l_overwriteAll)
   METHOD copyPrepare_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll)
   METHOD copyFile_2(l_fromFile, l_toFile)
   METHOD copyFile_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll)
   METHOD copyDirectoryPortion_6(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_overwriteNewer, l_overwriteAll, l_current, l_total)
   METHOD copyDirectory_2(l_fromFile, l_to)
   METHOD copy_2_AbPath_AbPath(l_fromAbPath, l_to)
   METHOD shouldSkip_2(l_file, l_skipFiles)
   METHOD write_2_String_String(l_filePath, l_string)
   METHOD loadFileAsList_3(l_file, l_max, l_byteArray1)
   METHOD write_2(a1, a2)
   METHOD copy_2(a1, a2)
   METHOD copyToCloud_4(a1, a2, a3, a4)
ENDCLASS

CREATE CLASS FileUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD getNewDirectory_1(l_fromFile)
ENDCLASS

FUNCTION FileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileUtil_jstatics
    ::f_instance := FileUtil():jinit_FileUtil_0()
   RETURN Self

METHOD initFields_FileUtil() CLASS FileUtil
   FileUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_directory := JDirectory_jcls():getInstance_0()
    ::f_logConfigTypeFactory := LogConfigTypeFactory_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_streamUtil := StreamUtil_jcls():getInstance_0()
    ::f_WRITE_LABEL := e"Write file: "
    ::f_DATA_LABEL := e" data: "
    ::f_WRITE_METHOD := e"write"
   RETURN Self

    
METHOD getInstance_0() CLASS FileUtil_jstatics
        RETURN FileUtil_jcls():f_instance

    
METHOD jinit_FileUtil_0() CLASS FileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FileUtil()
   RETURN Self

    
METHOD write_2_InputStream_AbFile(l_inputStream, l_file) CLASS FileUtil
   LOCAL l_dataOutputStream
        l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_file )
        ::write_2( l_inputStream, l_dataOutputStream )
    RETURN NIL

    
METHOD write_2_InputStream_AbDataOutputStream(l_inputStream, l_dataOutputStream) CLASS FileUtil
   LOCAL jvcN73299
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dataOutputStream := StreamUtil_jcls():getInstance_0():get_3( l_inputStream, l_dataOutputStream, JR_NewArray( 16384, 0 ) )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN73299
            IF ValType( jvcN73299 ) != "C"
                Break( jvcN73299 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD write_3(l_inputStream, l_dataOutputStream, l_buffer) CLASS FileUtil
   LOCAL jvcN73541
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dataOutputStream := StreamUtil_jcls():getInstance_0():get_3( l_inputStream, l_dataOutputStream, l_buffer )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN73541
            IF ValType( jvcN73541 ) != "C"
                Break( jvcN73541 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD copy_2_AbFileInputStream_AbDataOutputStream(l_dataInputStream, l_dataOutputStream) CLASS FileUtil
   LOCAL jvcN73790
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_dataOutputStream := StreamUtil_jcls():getInstance_0():get_3( l_dataInputStream, l_dataOutputStream, JR_NewArray( 16384, 0 ) )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN73790
            IF ValType( jvcN73790 ) != "C"
                Break( jvcN73790 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
            StreamUtil_jcls():getInstance_0():close_1( l_dataInputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD fixPath_4(l_file, l_path, l_realPath, l_cloud) CLASS FileUtil
   LOCAL l_beginIndex, l_endIndex, l_fixedPathString, l_fixedPath, l_string, l_outPath
        l_beginIndex := JR_I32( l_file:getPath_0():indexOf_1( l_cloud ) + l_cloud:length_0() )
        l_endIndex := l_file:getPath_0():indexOf_1( l_file:getName_0() )
        l_fixedPathString := ( l_realPath:toFileSystemString_0() + l_file:getPath_0():substring_2( l_beginIndex, l_endIndex ) )
        l_fixedPath := AbPath():jinit_AbPath_2( l_fixedPathString, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_directory:create_1( l_fixedPath )
        l_string := l_fixedPath:toFileSystemString_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
            Self:f_logUtil:putF_3( l_string, Self, e"fixPath" )
        ENDIF
        l_outPath := AbPath():jinit_AbPath_2( l_string, l_file:getName_0() )
        RETURN l_outPath

    
METHOD copyToCloud_4_AbFile_AbPath_AbPath_String(l_file, l_path, l_realPath, l_cloud) CLASS FileUtil
        ::copyToCloud_6( l_file, l_path, l_realPath, l_cloud, .F., .F. )
    RETURN NIL

    
METHOD copyToCloud_6(l_file, l_path, l_realPath, l_cloud, l_overwriteNewer, l_overwriteAll) CLASS FileUtil
   LOCAL l_outPath, l_outFile, jvrv, jvx := "", l_stringBuffer, l_dataOutputStream, l_fileInputStream, jvcN74928, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outPath := ::fixPath_4( l_file, l_path, l_realPath, l_cloud )
            l_outFile := AbFile_jcls():createAbFileFromAbPath_1( l_outPath )
            IF ( ! ::copyPrepare_4( l_file, l_outFile, l_overwriteNewer, l_overwriteAll ) )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Out File: " )
                    l_stringBuffer:append_1( l_outFile:getPath_0() )
                    l_stringBuffer:append_1( e" In File: " )
                    l_stringBuffer:append_1( l_file:getPath_0() )
                    l_stringBuffer:append_1( e" to cloud." )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyToCloud" )
                ENDIF
            ENDIF
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_outFile )
            l_fileInputStream := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file )
            ::copy_2( l_fileInputStream, l_dataOutputStream )
        RECOVER USING jvcN74928
            IF ValType( jvcN74928 ) != "C"
                jvcN74928 := JR_Caught( jvcN74928 )
                IF JR_InstanceOf( jvcN74928, "Exception" )
                l_e := jvcN74928
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILEERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Copying File File: " )
                l_stringBuffer:append_1( l_file:toString_0() )
                l_stringBuffer:append_1( e" to cloud." )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyToCloud", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74928 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD copyToCloud_2(l_file, l_outFile) CLASS FileUtil
        ::copyToCloud_4( l_file, l_outFile, .F., .F. )
    RETURN NIL

    
METHOD copyToCloud_4_AbFile_AbFile_boolean_boolean(l_file, l_outFile, l_overwriteNewer, l_overwriteAll) CLASS FileUtil
   LOCAL l_stringBuffer, jvrv, jvx := "", l_dataOutputStream, l_fileInputStream, jvcN76145, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( ! ::copyPrepare_4( l_file, l_outFile, l_overwriteNewer, l_overwriteAll ) )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"Out File: " )
                    l_stringBuffer:append_1( l_outFile:getPath_0() )
                    l_stringBuffer:append_1( e" In File: " )
                    l_stringBuffer:append_1( l_file:getPath_0() )
                    l_stringBuffer:append_1( e" to cloud." )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyToCloud" )
                ENDIF
            ENDIF
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_outFile )
            l_fileInputStream := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( l_file )
            ::copy_2( l_fileInputStream, l_dataOutputStream )
        RECOVER USING jvcN76145
            IF ValType( jvcN76145 ) != "C"
                jvcN76145 := JR_Caught( jvcN76145 )
                IF JR_InstanceOf( jvcN76145, "Exception" )
                l_e := jvcN76145
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILEERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Copying File File: " )
                l_stringBuffer:append_1( l_file:toString_0() )
                l_stringBuffer:append_1( e" to cloud." )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyToCloud", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN76145 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD copyPrepare_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll) CLASS FileUtil
   LOCAL l_stringBuffer
        IF l_toFile:exists_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF l_overwriteAll
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"Overwriting File: " )
                    l_stringBuffer:append_1( l_toFile:getPath_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyFile" )
                ENDIF
                l_toFile:delete_0()
                l_toFile:createNewFile_0()
            ELSEIF ( ( l_toFile:lastModified_0() < l_fromFile:lastModified_0() ) .AND. l_overwriteNewer )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"Newer by: " )
                    l_stringBuffer:appendlong_1( JR_I64( l_fromFile:lastModified_0() - l_toFile:lastModified_0() ) )
                    l_stringBuffer:append_1( e"ms " )
                    l_stringBuffer:append_1( e"Copying File: " )
                    l_stringBuffer:append_1( l_toFile:getPath_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyFile" )
                ENDIF
                l_toFile:delete_0()
                l_toFile:createNewFile_0()
            ELSE
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"File Already Exists" )
                    IF l_overwriteNewer
                        l_stringBuffer:append_1( e" And Is Not Older" )
                    ELSE
                        l_stringBuffer:append_1( e" And Not A In Overwrite Mode" )
                    ENDIF
                    l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP )
                    l_stringBuffer:append_1( l_toFile:getPath_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyFile" )
                ENDIF
                RETURN .F.
            ENDIF
        ELSE
            l_toFile:createNewFile_0()
        ENDIF
        RETURN .T.

    
METHOD copyFile_2(l_fromFile, l_toFile) CLASS FileUtil
        ::copyFile_4( l_fromFile, l_toFile, .F., .F. )
    RETURN NIL

    
METHOD copyFile_4(l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll) CLASS FileUtil
   LOCAL l_stringBuffer, jvrv, jvx := "", l_dataOutputStream, l_fileInputStream, jvcN78534, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Copying " )
                l_stringBuffer:appendlong_1( l_fromFile:length_0() )
                l_stringBuffer:append_1( e" bytes from File: " )
                l_stringBuffer:append_1( l_fromFile:getPath_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_toFile:getPath_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyFile" )
            ENDIF
            IF ( ! ::copyPrepare_4( l_fromFile, l_toFile, l_overwriteNewer, l_overwriteAll ) )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_toFile )
            l_fileInputStream := AbFileInputStream_jcls():createFromAbFile_1( l_fromFile )
            ::copy_2( l_fileInputStream, l_dataOutputStream )
        RECOVER USING jvcN78534
            IF ValType( jvcN78534 ) != "C"
                jvcN78534 := JR_Caught( jvcN78534 )
                IF JR_InstanceOf( jvcN78534, "Exception" )
                l_e := jvcN78534
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILEERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Copying File fromFile: " )
                l_stringBuffer:append_1( l_fromFile:toString_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_toFile:toString_0() )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyFile", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN78534 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getNewDirectory_1(l_fromFile) CLASS FileUtil_jstatics
   LOCAL l_newDirectory, l_separatorChar, l_lastIndex
        l_newDirectory := l_fromFile:getPath_0()
        l_separatorChar := FilePathData_jcls():getInstance_0():f_PATH_START
        IF AbIOSystem_jcls():getInstance_0():isType_1( e"com.vobject.appengine.java.io" )
            l_separatorChar := AbPathData_jcls():getInstance_0():f_SEPARATOR
        ENDIF
        l_lastIndex := l_newDirectory:lastIndexOf_1( l_separatorChar )
        IF ( l_lastIndex >= l_newDirectory:length_0() )
            l_newDirectory := l_newDirectory:substring_2( 0, JR_I32( l_newDirectory:length_0() - 1 ) )
            l_lastIndex := l_newDirectory:lastIndexOf_1( l_separatorChar )
        ENDIF
        RETURN l_newDirectory:substring_2( l_lastIndex, l_newDirectory:length_0() )

    
METHOD copyDirectoryPortion_6(l_fromDirectoryAbPath, l_toDirectoryAbPath, l_overwriteNewer, l_overwriteAll, l_current, l_total) CLASS FileUtil
   LOCAL l_file, l_fileList, l_size, l_stringBuffer, l_portion, l_start, l_end, l_nextFile, l_index, jvforN80925, l_path, l_beginIndex, l_newPath, l_toFile
        l_file := AbFile_jcls():createAbFileFromAbPath_1( l_fromDirectoryAbPath )
        IF ( ! l_file:isDirectory_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Not a directory: " + l_file:getPath_0() ) ) ) )
        ENDIF
        l_fileList := Self:f_directory:search_2( l_file, .T. )
        l_size := l_fileList:size_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Searched: " )
        l_stringBuffer:append_1( l_file:getPath_0() )
        l_stringBuffer:append_1( e" Total: " )
        l_stringBuffer:appendint_1( l_size )
        l_portion := JR_I32( JR_IDiv( l_size, l_total ) + 1 )
        l_start := JR_I32( l_portion * l_current )
        l_end := JR_I32( l_start + l_portion )
        IF ( l_end > l_size )
            l_end := l_size
        ENDIF
        l_stringBuffer:append_1( e" Section: " )
        l_stringBuffer:appendint_1( l_start )
        l_stringBuffer:append_1( e" - " )
        l_stringBuffer:appendint_1( l_end )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copySomeFilesToDirectory()" )
        ENDIF
        l_nextFile := NIL
        l_index := l_start
        jvforN80925 := .T.
        DO WHILE IIF( jvforN80925, ( jvforN80925 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_end ) )
            l_nextFile := l_fileList:get_1( l_index )
            IF l_nextFile:isDirectory_0()
            ELSE
                l_path := AbPath():jinit_AbPath_2( l_nextFile:getPath_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ):getPath_0()
                l_beginIndex := l_fromDirectoryAbPath:getPath_0():length_0()
                IF ( l_path:indexOf_1( URLGLOBALS_jcls():getWebappPath_0() ) < 0 )
                    l_beginIndex := JR_I32( l_beginIndex - AbPath():jinit_AbPath_2( URLGLOBALS_jcls():getWebappPath_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ):getPath_0():length_0() )
                ENDIF
                l_newPath := ( l_toDirectoryAbPath:toFileSystemString_0() + l_path:substring_1( l_beginIndex ) )
                l_toFile := AbFile_jcls():createAbFileFromAbPath_1( AbPath():jinit_AbPath_2( l_newPath, StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
                ::copyFile_4( l_nextFile, l_toFile, l_overwriteNewer, l_overwriteAll )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD copyDirectory_2(l_fromFile, l_to) CLASS FileUtil
   LOCAL l_stringBuffer, l_newDirectory, l_newDirectoryAbPath, l_fileArray, l_size, l_file, l_index, jvforN82844, jvcN81771, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Copying Directory from: " )
                l_stringBuffer:append_1( l_fromFile:getPath_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_to:getPath_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyDirectory" )
            ENDIF
            l_newDirectory := FileUtil_jcls():getNewDirectory_1( l_fromFile )
            l_newDirectoryAbPath := AbPath():jinit_AbPath_2( ( ( l_to:getPath_0() + AbPathData_jcls():getInstance_0():f_SEPARATOR ) + l_newDirectory ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            IF ( ! Self:f_directory:create_1( l_newDirectoryAbPath ) )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Failed to create directory: " + JR_Str( l_newDirectoryAbPath ) ) ) ) )
            ENDIF
            l_fileArray := FileWrapperUtil_jcls():wrapFiles_1( l_fromFile:listFiles_0() )
            l_size := Len( l_fileArray )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Copying " )
                l_stringBuffer:appendint_1( l_size )
                l_stringBuffer:append_1( e" files from: " )
                l_stringBuffer:append_1( l_fromFile:getPath_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_to:getPath_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyDirectory" )
            ENDIF
            l_file := NIL
            l_index := 0
            jvforN82844 := .T.
            DO WHILE IIF( jvforN82844, ( jvforN82844 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_file := l_fileArray[ l_index + 1 ]
                IF l_file:isFile_0()
                    ::copyFile_2( l_file, AbFile_jcls():createAbFilePathAndName_2( l_newDirectoryAbPath:toString_0(), l_file:getName_0() ) )
                ELSEIF l_file:isDirectory_0()
                    ::copyDirectory_2( l_file, AbFile_jcls():createAbFileFromAbPath_1( l_newDirectoryAbPath ) )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"File Copy Error" ) ) )
                ENDIF
            ENDDO
        RECOVER USING jvcN81771
            IF ValType( jvcN81771 ) != "C"
                jvcN81771 := JR_Caught( jvcN81771 )
                IF JR_InstanceOf( jvcN81771, "Exception" )
                l_e := jvcN81771
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILEERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Copying Directory fromFile: " )
                l_stringBuffer:append_1( l_fromFile:toString_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_to:toString_0() )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), e"copyDirectory", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN81771 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD copy_2_AbPath_AbPath(l_fromAbPath, l_to) CLASS FileUtil
   LOCAL l_COPY, l_stringBuffer, l_fromLocationFile, l_toLocationFile, l_file, l_fileArray, l_index, jvforN84735, l_aFile, jvrv, jvx := "", jvcN83642, l_e
        l_COPY := e"copy"
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Copying AbPaths from: " )
                l_stringBuffer:append_1( l_fromAbPath:toString_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_to:toString_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), l_COPY )
            ENDIF
            IF ( l_fromAbPath == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Cannot Copy From A Null Location" ) ) )
            ENDIF
            IF ( l_to == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Cannot Copy To A Null Location" ) ) )
            ENDIF
            l_fromLocationFile := AbFile_jcls():createAbFileFromAbPath_1( l_fromAbPath )
            l_toLocationFile := AbFile_jcls():createAbFileFromAbPath_1( l_to )
            IF l_fromLocationFile:isFile_0()
                IF l_toLocationFile:isDirectory_0()
                    l_file := AbFile_jcls():createAbFileWithChild_2( l_toLocationFile, l_fromLocationFile:getName_0() )
                    ::copyFile_2( l_fromLocationFile, l_file )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Copied file=" )
                        l_stringBuffer:append_1( l_fromLocationFile:getName_0() )
                        l_stringBuffer:append_1( e" from: " )
                        l_stringBuffer:append_1( l_fromLocationFile:getPath_0() )
                        l_stringBuffer:append_1( e" to: " )
                        l_stringBuffer:append_1( l_toLocationFile:getPath_0() )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                ELSE
                    ::copyFile_2( l_fromLocationFile, l_toLocationFile )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        l_stringBuffer := StringMaker():jinit_StringMaker_0()
                        l_stringBuffer:append_1( e"Copied file with new name " )
                        l_stringBuffer:append_1( e" from: " )
                        l_stringBuffer:append_1( l_fromLocationFile:getPath_0() )
                        l_stringBuffer:append_1( e" to: " )
                        l_stringBuffer:append_1( l_toLocationFile:getPath_0() )
                        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                ENDIF
            ELSEIF ( l_fromLocationFile:isDirectory_0() .AND. l_toLocationFile:isDirectory_0() )
                IF ( JR_Eq( l_fromAbPath:toFileSystemString_0():charAt_1( JR_I32( l_fromAbPath:toFileSystemString_0():length_0() - 1 ) ), JFile_jcls():f_separatorChar ) )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        Self:f_logUtil:putF_3( e"Copying subdirectories", FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                    l_fileArray := FileWrapperUtil_jcls():wrapFiles_1( l_fromLocationFile:listFiles_0() )
                    l_index := 0
                    jvforN84735 := .T.
                    DO WHILE IIF( jvforN84735, ( jvforN84735 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_fileArray ) ) )
                        l_file := l_fileArray[ l_index + 1 ]
                        IF l_file:isFile_0()
                            l_aFile := AbFile_jcls():createAbFileWithChild_2( l_toLocationFile, l_file:getName_0() )
                            ::copyFile_2( l_file, l_aFile )
                        ELSEIF l_file:isDirectory_0()
                            ::copyDirectory_2( l_file, l_toLocationFile )
                        ELSE
                            Break( JR_Throwable( Exception():jinit_Exception_1( e"File Copy Error" ) ) )
                        ENDIF
                    ENDDO
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        Self:f_logUtil:putF_3( e"Copied subdirectories", FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                ELSE
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        Self:f_logUtil:putF_3( e"Copyinhg directory", FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                    ::copyDirectory_2( l_fromLocationFile, l_toLocationFile )
                    IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILE )
                        Self:f_logUtil:putF_3( e"Copied directory", FileUtil_jcls():getInstance_0(), l_COPY )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN83642
            IF ValType( jvcN83642 ) != "C"
                jvcN83642 := JR_Caught( jvcN83642 )
                IF JR_InstanceOf( jvcN83642, "Exception" )
                l_e := jvcN83642
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( Self:f_logConfigTypeFactory:f_FILEERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Copying fromAbPath: " )
                l_stringBuffer:append_1( l_fromAbPath:toString_0() )
                l_stringBuffer:append_1( e" to: " )
                l_stringBuffer:append_1( l_to:toString_0() )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), FileUtil_jcls():getInstance_0(), l_COPY, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN83642 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD shouldSkip_2(l_file, l_skipFiles) CLASS FileUtil
   LOCAL l_size, l_skipFile, l_index, jvforN86585
        l_size := Len( l_skipFiles )
        l_skipFile := NIL
        l_index := 0
        jvforN86585 := .T.
        DO WHILE IIF( jvforN86585, ( jvforN86585 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_skipFile := l_skipFiles[ l_index + 1 ]
            IF ( l_file:getPath_0():compareTo_1( l_skipFile ) == 0 )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD write_2_String_String(l_filePath, l_string) CLASS FileUtil
   LOCAL l_dataOutputStream, l_fileInputStreamFactory, l_fileOutputStream, jvcN86998
        l_dataOutputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_WRITE_LABEL ):append_1( l_filePath ):append_1( Self:f_DATA_LABEL ):append_1( l_string ):toString_0(), Self, Self:f_WRITE_METHOD )
            l_fileInputStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_fileOutputStream := l_fileInputStreamFactory:getFileOutputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_filePath )
            l_dataOutputStream := AbDataOutputStream():jinit_AbDataOutputStream_1( l_fileOutputStream )
            l_dataOutputStream:write_3( l_string:getBytes_0(), 0, l_string:length_0() )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN86998
            IF ValType( jvcN86998 ) != "C"
                Break( jvcN86998 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
        END SEQUENCE
    RETURN NIL

    
METHOD loadFileAsList_3(l_file, l_max, l_byteArray1) CLASS FileUtil
        RETURN FileUtil2_jcls():getInstance_0():loadFileAsList_3( l_file, l_max, l_byteArray1 )


METHOD write_2(a1, a2) CLASS FileUtil
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::write_2_String_String(a1, a2)
    ENDIF
    IF JR_IsA(a1, "InputStream") .AND. JR_IsA(a2, "AbFile")
        RETURN ::write_2_InputStream_AbFile(a1, a2)
    ENDIF
    IF JR_IsA(a1, "InputStream") .AND. JR_IsA(a2, "AbDataOutputStream")
        RETURN ::write_2_InputStream_AbDataOutputStream(a1, a2)
    ENDIF
    RETURN ::write_2_String_String(a1, a2)

METHOD copy_2(a1, a2) CLASS FileUtil
    IF JR_IsA(a1, "AbFileInputStream") .AND. JR_IsA(a2, "AbDataOutputStream")
        RETURN ::copy_2_AbFileInputStream_AbDataOutputStream(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbPath") .AND. JR_IsA(a2, "AbPath")
        RETURN ::copy_2_AbPath_AbPath(a1, a2)
    ENDIF
    RETURN ::copy_2_AbFileInputStream_AbDataOutputStream(a1, a2)

METHOD copyToCloud_4(a1, a2, a3, a4) CLASS FileUtil
    IF JR_IsA(a1, "AbFile") .AND. JR_IsA(a2, "AbFile") .AND. JR_IsBool(a3) .AND. JR_IsBool(a4)
        RETURN ::copyToCloud_4_AbFile_AbFile_boolean_boolean(a1, a2, a3, a4)
    ENDIF
    IF JR_IsA(a1, "AbFile") .AND. JR_IsA(a2, "AbPath") .AND. JR_IsA(a3, "AbPath") .AND. JR_IsStr(a4)
        RETURN ::copyToCloud_4_AbFile_AbPath_AbPath_String(a1, a2, a3, a4)
    ENDIF
    RETURN ::copyToCloud_4_AbFile_AbFile_boolean_boolean(a1, a2, a3, a4)


