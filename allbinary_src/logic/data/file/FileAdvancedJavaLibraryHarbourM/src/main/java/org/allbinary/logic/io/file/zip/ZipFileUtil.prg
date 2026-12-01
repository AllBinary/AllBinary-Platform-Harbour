// Generated Code Do Not Modify
// package org.allbinary.logic.io.file.zip
#include "hbclass.ch"

CREATE CLASS ZipFileUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_ZipFileUtil()
   METHOD jinit_ZipFileUtil_0()
   METHOD create_2(l_outFilename, l_fileBasicArrayList)
   METHOD unzip_3(l_path, l_zipFile, l_fileName)
ENDCLASS

CREATE CLASS ZipFileUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ZipFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ZipFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ZipFileUtil_jstatics
    ::f_instance := ZipFileUtil():jinit_ZipFileUtil_0()
   RETURN Self

METHOD initFields_ZipFileUtil() CLASS ZipFileUtil
   ZipFileUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ZipFileUtil_0() CLASS ZipFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ZipFileUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ZipFileUtil_jstatics
        RETURN ZipFileUtil_jcls():f_instance

    
METHOD create_2(l_outFilename, l_fileBasicArrayList) CLASS ZipFileUtil
   LOCAL l_zipFile, l_outputStream, l_streamUtil, l_stringBuffer, l_byteArray, l_fileInputStream, l_size, l_current, l_i, jvforN72473, l_file, jvcN72779, l_e, jvcN72011
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_zipFile := AbFile_jcls():createAbFile_1( l_outFilename )
            IF l_zipFile:exists_0()
                l_zipFile:delete_0()
            ENDIF
            l_zipFile:createNewFile_0()
            l_outputStream := ZipOutputStream():jinit_ZipOutputStream_1( AbFileOutputStream_jcls():createFromAbFile_1( l_zipFile ) )
            l_streamUtil := StreamUtil_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_byteArray := JR_NewArray( 16384, 0 )
            l_fileInputStream := NIL
            l_size := l_fileBasicArrayList:size_0()
            l_current := 0
            l_i := 0
            jvforN72473 := .T.
            DO WHILE IIF( jvforN72473, ( jvforN72473 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
                l_file := l_fileBasicArrayList:get_1( l_i )
                IF l_file:isDirectory_0()
                ELSEIF l_file:isFile_0()
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:appendint_1( l_current )
                    l_stringBuffer:append_1( e" Creating Zip File Entry: " )
                    l_stringBuffer:append_1( l_file:getPath_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"create()" )
                    BEGIN SEQUENCE WITH {| e | Break( e ) }
                        l_fileInputStream := AbFileInputStream_jcls():createFromAbFile_1( l_file )
                        l_outputStream:putNextEntry_1( ZipEntry():jinit_ZipEntry_1( l_file:getPath_0() ) )
                        l_streamUtil:get_3( l_fileInputStream, l_outputStream, l_byteArray )
                        l_outputStream:closeEntry_0()
                        l_streamUtil:close_1( l_fileInputStream )
                    RECOVER USING jvcN72779
                        IF ValType( jvcN72779 ) != "C"
                            jvcN72779 := JR_Caught( jvcN72779 )
                            IF JR_InstanceOf( jvcN72779, "Exception" )
                            l_e := jvcN72779
                        Self:f_logUtil:putF_3( ( e"Skipping File (Probably Local): " + l_file:getPath_0() ), Self, e"create()" )
                            ELSE
                                Break( jvcN72779 )
                            ENDIF
                        ENDIF
                    END SEQUENCE
                ENDIF
                l_current++
            ENDDO
            l_streamUtil:close_1( l_outputStream )
        RECOVER USING jvcN72011
            IF ValType( jvcN72011 ) != "C"
                jvcN72011 := JR_Caught( jvcN72011 )
                IF JR_InstanceOf( jvcN72011, "Exception" )
                l_e := jvcN72011
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"create", l_e )
                ELSE
                    Break( jvcN72011 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD unzip_3(l_path, l_zipFile, l_fileName) CLASS ZipFileUtil
   LOCAL l_buffer, l_inputStream, l_zipEntry, l_stringBuffer, l_fileUtil, l_entryName, l_entryFile, l_dataOutputStream, jvcN73430
        l_buffer := JR_NewArray( 16384, 0 )
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_inputStream := ZipInputStream():jinit_ZipInputStream_1( AbFileInputStream_jcls():createFromAbFile_1( l_zipFile ) )
            l_zipEntry := NIL
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_fileUtil := FileUtil_jcls():getInstance_0()
            DO WHILE ( (( l_zipEntry := l_inputStream:getNextEntry_0() )) != NIL )
                l_entryName := l_zipEntry:getName_0()
                IF l_zipEntry:isDirectory_0()
                ELSE
                    l_entryFile := AbFile_jcls():createAbFile_1( ( l_path + l_entryName ) )
                    l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
                    l_stringBuffer:append_1( e"ZipEntry Name: " )
                    l_stringBuffer:append_1( l_entryName )
                    l_stringBuffer:append_1( e" isFile: " )
                    l_stringBuffer:appendboolean_1( l_entryFile:isFile_0() )
                    l_stringBuffer:append_1( e" isDirectory: " )
                    l_stringBuffer:appendboolean_1( l_entryFile:isDirectory_0() )
                    l_stringBuffer:append_1( e" getParent: " )
                    l_stringBuffer:append_1( l_entryFile:getParent_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"unzip" )
                    l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_entryFile )
                    l_fileUtil:write_3( l_inputStream, l_dataOutputStream, l_buffer )
                ENDIF
                l_inputStream:closeEntry_0()
            ENDDO
        RECOVER USING jvcN73430
            IF ValType( jvcN73430 ) != "C"
                Break( jvcN73430 )
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_inputStream )
        END SEQUENCE
    RETURN NIL



