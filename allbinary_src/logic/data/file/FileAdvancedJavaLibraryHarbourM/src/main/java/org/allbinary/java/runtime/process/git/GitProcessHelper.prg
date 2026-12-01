// Generated Code Do Not Modify
// package org.allbinary.java.runtime.process.git
#include "hbclass.ch"

CREATE CLASS GitProcessHelper INHERIT JObject
   VAR f_trackedStrings
   METHOD initFields_GitProcessHelper()
   METHOD jinit_GitProcessHelper_0()
   METHOD trackedFiles_2(l_rootAsString, l_pathspec)
   METHOD trackedFiles_3(l_rootAsString, l_pathspec, l_suffix)
   METHOD isTracked_1(l_file)
ENDCLASS

CREATE CLASS GitProcessHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GitProcessHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GitProcessHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GitProcessHelper_jstatics
    ::f_instance := GitProcessHelper():jinit_GitProcessHelper_0()
   RETURN Self

METHOD initFields_GitProcessHelper() CLASS GitProcessHelper
   GitProcessHelper_jcls()
    ::f_trackedStrings := TrackedStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GitProcessHelper_jstatics
        RETURN GitProcessHelper_jcls():f_instance

    
METHOD jinit_GitProcessHelper_0() CLASS GitProcessHelper
   LOCAL l_logUtil, l_commonStrings, l_THIS_IS_SLOW
   ::JObject:jinit_JObject_0()
   ::initFields_GitProcessHelper()
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_THIS_IS_SLOW := e"This is slow consider path exclusion instead"
        l_logUtil:putF_3( l_THIS_IS_SLOW, Self, l_commonStrings:f_CONSTRUCTOR )
   RETURN Self

    
METHOD trackedFiles_2(l_rootAsString, l_pathspec) CLASS GitProcessHelper
        RETURN ::trackedFiles_3( l_rootAsString, l_pathspec, e".java" )

    
METHOD trackedFiles_3(l_rootAsString, l_pathspec, l_suffix) CLASS GitProcessHelper
   LOCAL l_process, l_output, l_exitCode, l_files, l_start, l_relativePath, l_index, jvforN78435
        l_process := ProcessBuilder():jinit_ProcessBuilder_7( Self:f_trackedStrings:f_GIT_COMMAND, Self:f_trackedStrings:f_CHANGE_DIRECTORY_OPTION, l_rootAsString, Self:f_trackedStrings:f_LIST_FILES_COMMAND, Self:f_trackedStrings:f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, Self:f_trackedStrings:f_PATHSPEC_SEPARATOR, l_pathspec ):redirectError_1( ProcessBuilder_jcls():f_Redirect:f_INHERIT ):start_0()
        l_output := l_process:getInputStream_0():readAllBytes_0()
        l_exitCode := l_process:waitFor_0()
        IF ( l_exitCode != 0 )
            Break( JR_Throwable( IllegalStateException():jinit_IllegalStateException_1( StringMaker():jinit_StringMaker_0():append_1( e"git ls-files failed for " ):append_1( l_rootAsString ):append_1( e" with exit code " ):appendint_1( l_exitCode ):toString_0() ) ) )
        ENDIF
        l_files := ArrayList():jinit_ArrayList_0()
        l_start := 0
        l_relativePath := NIL
        l_index := 0
        jvforN78435 := .T.
        DO WHILE IIF( jvforN78435, ( jvforN78435 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_output ) ) )
            IF ( l_output[ l_index + 1 ] == 0 )
                l_relativePath := String_jcls():newString_4( l_output, l_start, JR_I32( l_index - l_start ), StandardCharsets_jcls():f_UTF_8 )
                IF l_relativePath:endsWith_1( l_suffix )
                    l_files:add_1( l_relativePath )
                ENDIF
                l_start := JR_I32( l_index + 1 )
            ENDIF
        ENDDO
        RETURN l_files

    
METHOD isTracked_1(l_file) CLASS GitProcessHelper
   LOCAL l_nativeFile, l_parentFile, l_process, jvrv, jvx := "", jvcN78893, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_nativeFile := AbFileNativeUtil_jcls():get_1( l_file )
            l_parentFile := l_nativeFile:getParentFile_0()
            l_process := ProcessBuilder():jinit_ProcessBuilder_7( Self:f_trackedStrings:f_GIT_COMMAND, Self:f_trackedStrings:f_CHANGE_DIRECTORY_OPTION, l_parentFile:getPath_0(), Self:f_trackedStrings:f_LIST_FILES_COMMAND, Self:f_trackedStrings:f_ERROR_UNMATCH_OPTION, Self:f_trackedStrings:f_PATHSPEC_SEPARATOR, l_nativeFile:getName_0() ):redirectErrorStream_1( .T. ):start_0()
            l_process:getInputStream_0():readAllBytes_0()
            jvrv := ( JR_Eq( l_process:waitFor_0(), 0 ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN78893
            IF ValType( jvcN78893 ) != "C"
                jvcN78893 := JR_Caught( jvcN78893 )
                IF JR_InstanceOf( jvcN78893, "Exception" )
                l_e := jvcN78893
            RETURN .F.
                ELSE
                    Break( jvcN78893 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



