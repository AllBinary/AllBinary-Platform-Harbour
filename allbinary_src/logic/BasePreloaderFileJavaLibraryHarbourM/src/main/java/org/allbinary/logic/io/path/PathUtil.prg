// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS PathUtil INHERIT JObject
   VAR f_abPathData
   VAR f_filePathData
   METHOD initFields_PathUtil()
   METHOD jinit_PathUtil_0()
   METHOD getExtensionWithAbFilePath_1(l_abFilePath)
   METHOD getExtensionWithAbPath_1(l_abPath)
   METHOD getWithoutExtensionWithAbFilePath_1(l_abFilePath)
   METHOD getWithoutExtensionWithAbPath_1(l_abPath)
   METHOD getWithoutExtension_1(l_filePath)
   METHOD isValid_1(l_path)
   METHOD isValidStart_1(l_path)
   METHOD isValidEnd_1(l_path)
   METHOD adjustStart_1(l_path)
   METHOD adjustEnd_1(l_path)
   METHOD adjust_1(l_path)
   METHOD removeNameFromPath_1(l_path)
ENDCLASS

CREATE CLASS PathUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathUtil_jstatics
    ::f_instance := PathUtil():jinit_PathUtil_0()
   RETURN Self

METHOD initFields_PathUtil() CLASS PathUtil
   PathUtil_jcls()
    ::f_abPathData := AbPathData_jcls():getInstance_0()
    ::f_filePathData := FilePathData_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS PathUtil_jstatics
        RETURN PathUtil_jcls():f_instance

    
METHOD jinit_PathUtil_0() CLASS PathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_PathUtil()
   RETURN Self

    
METHOD getExtensionWithAbFilePath_1(l_abFilePath) CLASS PathUtil
        RETURN Self:f_abPathData:getExtension_1( l_abFilePath:toString_0() )

    
METHOD getExtensionWithAbPath_1(l_abPath) CLASS PathUtil
        RETURN Self:f_abPathData:getExtension_1( l_abPath:toString_0() )

    
METHOD getWithoutExtensionWithAbFilePath_1(l_abFilePath) CLASS PathUtil
        RETURN ::getWithoutExtension_1( l_abFilePath:toString_0() )

    
METHOD getWithoutExtensionWithAbPath_1(l_abPath) CLASS PathUtil
        RETURN ::getWithoutExtension_1( l_abPath:toString_0() )

    
METHOD getWithoutExtension_1(l_filePath) CLASS PathUtil
   LOCAL l_indexOfFileExtensionDelmiter, l_pathWithoutExtension
        l_indexOfFileExtensionDelmiter := Self:f_abPathData:getExtensionIndex_1( l_filePath )
        l_pathWithoutExtension := l_filePath
        IF ( l_indexOfFileExtensionDelmiter >= 0 )
            l_pathWithoutExtension := l_filePath:substring_2( 0, l_indexOfFileExtensionDelmiter )
        ENDIF
        RETURN l_pathWithoutExtension

    
METHOD isValid_1(l_path) CLASS PathUtil
        IF ::isValidStart_1( l_path )
            IF ::isValidEnd_1( l_path )
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD isValidStart_1(l_path) CLASS PathUtil
        IF ( ( l_path:charAt_1( 0 ) == Self:f_abPathData:f_SEPARATORCHAR ) .OR. ( l_path:charAt_1( 0 ) == 46 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD isValidEnd_1(l_path) CLASS PathUtil
   LOCAL l_stringValidationUtil
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_path )
            RETURN .F.
        ENDIF
        IF ( l_path:charAt_1( JR_I32( l_path:length_0() - 1 ) ) == Self:f_abPathData:f_SEPARATORCHAR )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD adjustStart_1(l_path) CLASS PathUtil
        IF ( ! ::isValidStart_1( l_path ) )
            l_path := ( Self:f_abPathData:f_SEPARATOR + l_path )
        ENDIF
        RETURN l_path

    
METHOD adjustEnd_1(l_path) CLASS PathUtil
        IF ( ! ::isValidEnd_1( l_path ) )
            l_path := ( l_path + Self:f_abPathData:f_SEPARATOR )
        ENDIF
        RETURN l_path

    
METHOD adjust_1(l_path) CLASS PathUtil
   LOCAL l_stringValidationUtil
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        IF l_stringValidationUtil:isEmpty_1( l_path )
            RETURN Self:f_abPathData:f_SEPARATOR
        ENDIF
        IF ( l_path:indexOf_1( e"\\" ) >= 0 )
            l_path := l_path:replace_2( 92, Self:f_abPathData:f_SEPARATORCHAR )
        ENDIF
        RETURN l_path

    
METHOD removeNameFromPath_1(l_path) CLASS PathUtil
   LOCAL l_endIndex, l_pathWithoutName
        l_endIndex := l_path:lastIndexOf_1( Self:f_abPathData:f_SEPARATOR )
        IF ( l_endIndex < 0 )
            l_endIndex := l_path:lastIndexOf_1( JR_CharString( Self:f_filePathData:f_SEPARATORCHAR ) )
        ENDIF
        IF ( l_endIndex < 0 )
            RETURN AbPath_jcls():createAbPath_0()
        ENDIF
        IF ( l_path:length_0() == JR_I32( l_endIndex + 1 ) )
            RETURN ::removeNameFromPath_1( l_path:substring_2( 0, JR_I32( l_endIndex - 1 ) ) )
        ELSE
            l_pathWithoutName := l_path:substring_2( 0, l_endIndex )
            RETURN AbPath():jinit_AbPath_2( l_pathWithoutName, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
    RETURN NIL



