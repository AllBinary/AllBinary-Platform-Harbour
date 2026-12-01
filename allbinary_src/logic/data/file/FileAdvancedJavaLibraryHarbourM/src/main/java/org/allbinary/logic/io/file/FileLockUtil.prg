// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS FileLockUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_FileLockUtil()
   METHOD jinit_FileLockUtil_0()
   METHOD getAll_2(l_vector, l_isReturnOnFailure)
   METHOD getAllPossible_1(l_vector)
   METHOD getAllOrNone_1(l_vector)
   METHOD getLock_1_AbFile(l_file)
   METHOD getLock_1_AbFileOutputStream(l_fileOutputStream)
   METHOD getLock_1_FileChannel(l_fileChannel)
   METHOD getLock_1(a1)
ENDCLASS

CREATE CLASS FileLockUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileLockUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileLockUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileLockUtil_jstatics
    ::f_instance := FileLockUtil():jinit_FileLockUtil_0()
   RETURN Self

METHOD initFields_FileLockUtil() CLASS FileLockUtil
   FileLockUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS FileLockUtil_jstatics
        RETURN FileLockUtil_jcls():f_instance

    
METHOD jinit_FileLockUtil_0() CLASS FileLockUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FileLockUtil()
   RETURN Self

    
METHOD getAll_2(l_vector, l_isReturnOnFailure) CLASS FileLockUtil
   LOCAL l_fileLockVector, l_size, l_index, jvforN69538, l_file, l_fileLock
        l_fileLockVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN69538 := .T.
        DO WHILE IIF( jvforN69538, ( jvforN69538 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_file := l_vector:get_1( l_index )
            l_fileLock := ::getLock_1( l_file )
            IF ( l_fileLock != NIL )
                Self:f_logUtil:putF_3( ( e"File Lock Obtained: " + l_file:getAbsolutePath_0() ), Self, e"getAll" )
                l_fileLockVector:add_1( l_fileLock )
            ELSEIF l_isReturnOnFailure
                Self:f_logUtil:putF_3( ( e"Total Locks Obtained: " + JR_Str( l_fileLockVector:size_0() ) ), Self, e"getAll" )
                RETURN l_fileLockVector
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( ( e"Total Locks Obtained: " + JR_Str( l_fileLockVector:size_0() ) ), Self, e"getAll" )
        RETURN l_fileLockVector

    
METHOD getAllPossible_1(l_vector) CLASS FileLockUtil
        RETURN ::getAll_2( l_vector, .F. )

    
METHOD getAllOrNone_1(l_vector) CLASS FileLockUtil
   LOCAL l_fileLockVector
        l_fileLockVector := ::getAll_2( l_vector, .T. )
        IF ( l_vector:size_0() != l_fileLockVector:size_0() )
            RETURN BasicArrayListD():jinit_BasicArrayListD_0()
        ELSE
            RETURN l_fileLockVector
        ENDIF
    RETURN NIL

    
METHOD getLock_1_AbFile(l_file) CLASS FileLockUtil
   LOCAL jvrv, jvx := "", jvcN70367, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := ::getLock_1( AbFileOutputStream_jcls():createFromAbFileAppend_2( l_file, .T. ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70367
            IF ValType( jvcN70367 ) != "C"
                jvcN70367 := JR_Caught( jvcN70367 )
                IF JR_InstanceOf( jvcN70367, "Exception" )
                l_e := jvcN70367
            Self:f_logUtil:put_4( e"Exception returns null", Self, e"getLock", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN70367 )
                ENDIF
            ENDIF
        ALWAYS
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getLock_1_AbFileOutputStream(l_fileOutputStream) CLASS FileLockUtil
   LOCAL l_fileLock, jvrv, jvx := "", jvcN70575, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileLock := ::getLock_1( l_fileOutputStream:getChannel_0() )
            jvrv := l_fileLock
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70575
            IF ValType( jvcN70575 ) != "C"
                jvcN70575 := JR_Caught( jvcN70575 )
                IF JR_InstanceOf( jvcN70575, "Exception" )
                l_e := jvcN70575
            Self:f_logUtil:put_4( e"Exception returns null", Self, e"getLock", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN70575 )
                ENDIF
            ENDIF
        ALWAYS
            Self:f_logUtil:putF_3( e"Finally - Closing FileOutputStream", Self, e"getLock" )
            StreamUtil_jcls():getInstance_0():close_1( l_fileOutputStream )
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getLock_1_FileChannel(l_fileChannel) CLASS FileLockUtil
   LOCAL l_fileLock, jvrv, jvx := "", jvcN70883, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileLock := l_fileChannel:tryLock_0()
            jvrv := l_fileLock
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70883
            IF ValType( jvcN70883 ) != "C"
                jvcN70883 := JR_Caught( jvcN70883 )
                IF JR_InstanceOf( jvcN70883, "Exception" )
                l_e := jvcN70883
            Self:f_logUtil:put_4( e"Exception returns null", Self, e"getLock", l_e )
            RETURN NIL
                ELSE
                    Break( jvcN70883 )
                ENDIF
            ENDIF
        ALWAYS
            Self:f_logUtil:putF_3( e"Finally - Closing FileChannel", Self, e"getLock" )
            l_fileChannel:close_0()
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getLock_1(a1) CLASS FileLockUtil
    IF JR_IsA(a1, "AbFile")
        RETURN ::getLock_1_AbFile(a1)
    ENDIF
    IF JR_IsA(a1, "AbFileOutputStream")
        RETURN ::getLock_1_AbFileOutputStream(a1)
    ENDIF
    IF JR_IsA(a1, "FileChannel")
        RETURN ::getLock_1_FileChannel(a1)
    ENDIF
    RETURN ::getLock_1_AbFile(a1)


