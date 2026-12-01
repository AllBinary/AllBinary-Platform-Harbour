// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
#include "hbclass.ch"

CREATE CLASS LicenseServerInitFileUtil INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_NULL_OUTPUT_STREAM
   METHOD initFields_LicenseServerInitFileUtil()
   METHOD jinit_LicenseServerInitFileUtil_0()
   METHOD init_0()
   METHOD write_0()
ENDCLASS

CREATE CLASS LicenseServerInitFileUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LicenseServerInitFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LicenseServerInitFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LicenseServerInitFileUtil_jstatics
   RETURN Self

METHOD initFields_LicenseServerInitFileUtil() CLASS LicenseServerInitFileUtil
   LicenseServerInitFileUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_NULL_OUTPUT_STREAM := SimpleFileUtil_jcls():nullOutputStream_0()
   RETURN Self

METHOD jinit_LicenseServerInitFileUtil_0() CLASS LicenseServerInitFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LicenseServerInitFileUtil()
   RETURN Self

    
METHOD init_0() CLASS LicenseServerInitFileUtil
   LOCAL l_filePath, jvcN71249, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_filePath := LicenseInitInfoUtil_jcls():getInstance_0():f_INITFILENAME
            LicenseInitInfoUtil_jcls():getInstance_0():setFilePath_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
            IF FileFactory_jcls():getInstance_0():isFile_1( l_filePath )
                Self:f_logUtil:putF_3( e"Using Existing License File", Self, Self:f_commonStrings:f_INIT )
            ELSE
                ::write_0()
            ENDIF
        RECOVER USING jvcN71249
            IF ValType( jvcN71249 ) != "C"
                jvcN71249 := JR_Caught( jvcN71249 )
                IF JR_InstanceOf( jvcN71249, "Exception" )
                l_e := jvcN71249
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN71249 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD write_0() CLASS LicenseServerInitFileUtil
   LOCAL l_fileOutputStream, l_resourceUtil, l_filePath, l_inputStream, l_fileStreamFactory, l_b, l_index, jvcN71675, l_e
        l_fileOutputStream := Self:f_NULL_OUTPUT_STREAM
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_resourceUtil := ResourceUtil_jcls():getInstance_0()
            l_filePath := LicenseInitInfoUtil_jcls():getInstance_0():f_INITFILENAME
            l_inputStream := l_resourceUtil:getResourceAsStream_1( l_filePath )
            Self:f_logUtil:putF_3( e"Writing Default License File", Self, Self:f_commonStrings:f_INIT )
            l_fileStreamFactory := FileStreamFactory_jcls():getInstance_0()
            l_fileOutputStream := l_fileStreamFactory:getFileOutputStreamInstance_2( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_filePath )
            l_b := 0
            l_index := 0
            DO WHILE .T.
                l_b := l_inputStream:read_0()
                IF ( l_b == JR_I32( - ( 1 ) ) )
                    EXIT
                ENDIF
                l_fileOutputStream:write_1( l_b )
                l_index++
            ENDDO
            Self:f_logUtil:putF_3( ( e"Wrote Bytes: " + JR_Str( l_index ) ), Self, Self:f_commonStrings:f_INIT )
            l_fileOutputStream:flush_0()
        RECOVER USING jvcN71675
            IF ValType( jvcN71675 ) != "C"
                jvcN71675 := JR_Caught( jvcN71675 )
                IF JR_InstanceOf( jvcN71675, "Exception" )
                l_e := jvcN71675
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
                ELSE
                    Break( jvcN71675 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_fileOutputStream )
        END SEQUENCE
    RETURN NIL



