// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS AbFileSystem INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_AbFileSystem()
   METHOD jinit_AbFileSystem_0()
   METHOD isDirectoryOrFile_1(l_path)
   METHOD isDirectory_1(l_path)
   METHOD getFilesAsStringArrayForPath_1(l_currentDirPath)
   METHOD readAsString_1(l_fileName)
   METHOD readAsString_2(l_fileName, l_bytes)
   METHOD close_1(l_closeable)
ENDCLASS

CREATE CLASS AbFileSystem_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD main_1(l_args)
ENDCLASS

FUNCTION AbFileSystem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbFileSystem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbFileSystem_jstatics
    ::f_instance := AbFileSystem():jinit_AbFileSystem_0()
   RETURN Self

METHOD initFields_AbFileSystem() CLASS AbFileSystem
   AbFileSystem_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_AbFileSystem_0() CLASS AbFileSystem
   ::JObject:jinit_JObject_0()
   ::initFields_AbFileSystem()
   RETURN Self

    
METHOD getInstance_0() CLASS AbFileSystem_jstatics
        RETURN AbFileSystem_jcls():f_instance

    
METHOD isDirectoryOrFile_1(l_path) CLASS AbFileSystem
   LOCAL l_file
        l_file := JFile():jinit_JFile_1( l_path )
        RETURN ( l_file:isDirectory_0() .OR. l_file:isFile_0() )

    
METHOD isDirectory_1(l_path) CLASS AbFileSystem
        RETURN JFile():jinit_JFile_1( l_path ):isDirectory_0()

    
METHOD getFilesAsStringArrayForPath_1(l_currentDirPath) CLASS AbFileSystem
   LOCAL l_file
        l_file := JFile():jinit_JFile_1( l_currentDirPath )
        IF l_file:exists_0()
            RETURN l_file:list_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():getArrayInstance_0()
        ENDIF
    RETURN NIL

    
METHOD readAsString_1(l_fileName) CLASS AbFileSystem
   LOCAL l_bytes
        l_bytes := JR_NewArray( 1000000, 0 )
        RETURN ::readAsString_2( l_fileName, l_bytes )

    
METHOD readAsString_2(l_fileName, l_bytes) CLASS AbFileSystem
   LOCAL l_closeable, l_idFile, l_size, jvrv, jvx := "", jvcN70604, l_e
        l_closeable := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_idFile := FileInputStream():jinit_FileInputStream_1( l_fileName )
            l_closeable := l_idFile
            l_size := l_idFile:read_1( l_bytes )
            IF ( l_size > 0 )
                jvrv := String_jcls():newString_3( l_bytes, 0, l_size )
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70604
            IF ValType( jvcN70604 ) != "C"
                jvcN70604 := JR_Caught( jvcN70604 )
                IF JR_InstanceOf( jvcN70604, "Exception" )
                l_e := jvcN70604
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"readAsString", l_e )
                ELSE
                    Break( jvcN70604 )
                ENDIF
            ENDIF
        ALWAYS
            ::close_1( l_closeable )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD close_1(l_closeable) CLASS AbFileSystem
   LOCAL l_inputStream, jvrv, jvx := "", jvcN71060, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_closeable != NIL )
                l_inputStream := (l_closeable)
                l_inputStream:close_0()
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71060
            IF ValType( jvcN71060 ) != "C"
                jvcN71060 := JR_Caught( jvcN71060 )
                IF JR_InstanceOf( jvcN71060, "Exception" )
                l_e := jvcN71060
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CLOSE, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN71060 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD main_1(l_args) CLASS AbFileSystem_jstatics
   LOCAL l_isDirectory
        l_isDirectory := AbFileSystem_jcls():getInstance_0():isDirectory_1( e"c:" )
        System_jcls():f_out:println_1( ( e"isDirectory: " + JR_BoolString( l_isDirectory ) ) )
    RETURN NIL



