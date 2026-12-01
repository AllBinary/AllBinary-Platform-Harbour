// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS AbPath INHERIT JObject
   VAR f_commonSeps
   VAR f_abPathData
   VAR f_abPathUtil
   VAR f_EMPTY_STRING
   VAR f_schema
   VAR f_path
   VAR f_nameP
   VAR f_hasSchemaP INIT .F.
   VAR f_numberOfSeps INIT 0
   METHOD initFields_AbPath()
   METHOD jinit_AbPath_2(l_aPath, l_name)
   METHOD init_0()
   METHOD getSchema_1(l_aPath)
   METHOD hasSchema_0()
   METHOD getPathFromPath_1(l_aPath)
   METHOD setName_1(l_name)
   METHOD getName_0()
   METHOD toString_0()
   METHOD toFileSystemString_0()
   METHOD getPath_0()
   METHOD setPath_1(l_path)
ENDCLASS

CREATE CLASS AbPath_jstatics
   VAR f_NETWORK_SEP INIT e":/"
   METHOD jclinit()
   METHOD createAbPath_0()
ENDCLASS

FUNCTION AbPath_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbPath_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbPath_jstatics
   RETURN Self

METHOD initFields_AbPath() CLASS AbPath
   AbPath_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_abPathData := AbPathData_jcls():getInstance_0()
    ::f_abPathUtil := PathUtil_jcls():getInstance_0()
    ::f_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_schema := Self:f_EMPTY_STRING
    ::f_path := Self:f_EMPTY_STRING
    ::f_nameP := Self:f_EMPTY_STRING
    ::f_hasSchemaP := .F.
    ::f_numberOfSeps := 0
   RETURN Self

    
METHOD createAbPath_0() CLASS AbPath_jstatics
   LOCAL l_EMPTY_STRING, jvrv, jvx := "", jvcN67005, l_ex
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_EMPTY_STRING := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            jvrv := AbPath():jinit_AbPath_2( l_EMPTY_STRING, l_EMPTY_STRING )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67005
            IF ValType( jvcN67005 ) != "C"
                jvcN67005 := JR_Caught( jvcN67005 )
                IF JR_InstanceOf( jvcN67005, "Exception" )
                l_ex := jvcN67005
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN67005 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD jinit_AbPath_2(l_aPath, l_name) CLASS AbPath
   LOCAL l_stringValidationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AbPath()
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF ( ! l_stringValidationUtil:isEmpty_1( l_aPath ) )
            Self:f_schema := ::getSchema_1( l_aPath )
            Self:f_nameP := l_name
            Self:f_path := Self:f_abPathUtil:adjustEnd_1( Self:f_abPathUtil:adjust_1( ::getPathFromPath_1( l_aPath ) ) )
        ELSE
            ::init_0()
            IF ( ! l_stringValidationUtil:isEmpty_1( l_name ) )
                Self:f_nameP := l_name
            ENDIF
        ENDIF
   RETURN Self

    
METHOD init_0() CLASS AbPath
        Self:f_schema := Self:f_EMPTY_STRING
        ::setPath_1( Self:f_abPathData:f_SEPARATOR )
        Self:f_nameP := Self:f_EMPTY_STRING
    RETURN NIL

    
METHOD getSchema_1(l_aPath) CLASS AbPath
   LOCAL l_beginIndex
        l_beginIndex := l_aPath:indexOf_1( Self:f_commonSeps:f_COLON )
        IF ( l_beginIndex >= 0 )
            Self:f_hasSchemaP := .T.
            RETURN l_aPath:substring_2( 0, l_beginIndex )
        ENDIF
        Self:f_hasSchemaP := .F.
        RETURN Self:f_EMPTY_STRING

    
METHOD hasSchema_0() CLASS AbPath
        RETURN Self:f_hasSchemaP

    
METHOD getPathFromPath_1(l_aPath) CLASS AbPath
   LOCAL l_filePathData, l_tempPath, l_beginIndex
        l_filePathData := FilePathData_jcls():getInstance_0()
        l_tempPath := l_aPath
        IF ( ! ::hasSchema_0() )
            l_tempPath := Self:f_abPathUtil:adjustStart_1( l_tempPath )
        ELSE
            l_beginIndex := l_tempPath:indexOf_1( Self:f_commonSeps:f_COLON )
            IF ( l_beginIndex >= 0 )
                l_beginIndex++
                DO WHILE ( ( l_tempPath:charAt_1( l_beginIndex ) == Self:f_abPathData:f_SEPARATORCHAR ) .OR. ( l_tempPath:charAt_1( l_beginIndex ) == l_filePathData:f_SEPARATORCHAR ) )
                    l_beginIndex++
                    Self:f_numberOfSeps++
                    IF ( Self:f_numberOfSeps > 2 )
                        Break( JR_Throwable( Exception():jinit_Exception_1( e"Should Not Have More Than Two Seps" ) ) )
                    ENDIF
                ENDDO
                l_tempPath := l_tempPath:substring_2( l_beginIndex, l_tempPath:length_0() )
            ENDIF
        ENDIF
        RETURN l_tempPath

    
METHOD setName_1(l_name) CLASS AbPath
        Self:f_nameP := l_name
    RETURN NIL

    
METHOD getName_0() CLASS AbPath
        RETURN Self:f_nameP

    
METHOD toString_0() CLASS AbPath
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ::hasSchema_0()
            l_stringBuffer:append_1( Self:f_schema )
            l_stringBuffer:append_1( AbPath_jcls():f_NETWORK_SEP )
        ENDIF
        l_stringBuffer:append_1( ::getPath_0() )
        l_stringBuffer:append_1( Self:f_nameP )
        RETURN l_stringBuffer:toString_0()

    
METHOD toFileSystemString_0() CLASS AbPath
   LOCAL l_filePathData, l_stringBuffer
        IF ::hasSchema_0()
            l_filePathData := FilePathData_jcls():getInstance_0()
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_schema )
            l_stringBuffer:append_1( Self:f_commonSeps:f_COLON )
            l_stringBuffer:append_1( l_filePathData:f_PATH_START )
            l_stringBuffer:append_1( FilePathUtil_jcls():adjust_1( ::getPath_0() ) )
            l_stringBuffer:append_1( Self:f_nameP )
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN ( FilePathUtil_jcls():adjust_1( ::getPath_0() ) + Self:f_nameP )
        ENDIF
    RETURN NIL

    
METHOD getPath_0() CLASS AbPath
        RETURN Self:f_path

    
METHOD setPath_1(l_path) CLASS AbPath
        Self:f_path := l_path
    RETURN NIL



