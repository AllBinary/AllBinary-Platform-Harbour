// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileFactory INHERIT JObject
   VAR f_context
   METHOD initFields_FileFactory()
   METHOD jinit_FileFactory_1(l_context)
   METHOD isFile_1(l_path)
   METHOD getContext_0()
   METHOD getFile_1(l_filePath)
   METHOD getInstance_2(l_file, l_childFilePath)
ENDCLASS

CREATE CLASS FileFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileFactory_jstatics
    ::f_SINGLETON := FileFactory():jinit_FileFactory_1( ResourceUtil_jcls():getInstance_0():getContext_0() )
   RETURN Self

METHOD initFields_FileFactory() CLASS FileFactory
   FileFactory_jcls()
   RETURN Self

    
METHOD jinit_FileFactory_1(l_context) CLASS FileFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FileFactory()
        Self:f_context := l_context
   RETURN Self

    
METHOD getInstance_0() CLASS FileFactory_jstatics
        RETURN FileFactory_jcls():f_SINGLETON

    
METHOD isFile_1(l_path) CLASS FileFactory
   LOCAL jvrv, jvx := "", jvcN68152, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_context:openFileInput_1( l_path )
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68152
            IF ValType( jvcN68152 ) != "C"
                jvcN68152 := JR_Caught( jvcN68152 )
                IF JR_InstanceOf( jvcN68152, "FileNotFoundException" )
                l_e := jvcN68152
            RETURN .F.
                ELSE
                    Break( jvcN68152 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getContext_0() CLASS FileFactory
        RETURN Self:f_context

    
METHOD getFile_1(l_filePath) CLASS FileFactory
        RETURN AbFile_jcls():createAbFileFromRawPath_1( l_filePath )

    
METHOD getInstance_2(l_file, l_childFilePath) CLASS FileFactory
        RETURN AbFile_jcls():createAbFileWithChild_2( l_file, l_childFilePath )



