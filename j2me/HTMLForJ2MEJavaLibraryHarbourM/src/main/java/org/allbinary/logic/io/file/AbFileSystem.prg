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
        RETURN .F.

    
METHOD isDirectory_1(l_path) CLASS AbFileSystem
        RETURN .F.

    
METHOD getFilesAsStringArrayForPath_1(l_currentDirPath) CLASS AbFileSystem
        RETURN StringUtil_jcls():getInstance_0():getArrayInstance_0()

    
METHOD readAsString_1(l_fileName) CLASS AbFileSystem
   LOCAL l_bytes
        l_bytes := JR_NewArray( 1000000, 0 )
        RETURN ::readAsString_2( l_fileName, l_bytes )

    
METHOD readAsString_2(l_fileName, l_bytes) CLASS AbFileSystem
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD close_1(l_closeable) CLASS AbFileSystem
   LOCAL l_inputStream, jvrv, jvx := "", jvcN69538, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_closeable != NIL )
                l_inputStream := (l_closeable)
                l_inputStream:close_0()
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69538
            IF ValType( jvcN69538 ) != "C"
                jvcN69538 := JR_Caught( jvcN69538 )
                IF JR_InstanceOf( jvcN69538, "Exception" )
                l_e := jvcN69538
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CLOSE, l_e )
            RETURN .F.
                ELSE
                    Break( jvcN69538 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



